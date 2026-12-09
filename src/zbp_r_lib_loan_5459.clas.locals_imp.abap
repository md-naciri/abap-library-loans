CLASS lhc_zr_lib_loan_5459 DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      get_global_authorizations FOR GLOBAL AUTHORIZATION
        IMPORTING
        REQUEST requested_authorizations FOR Loan
        RESULT result,
      setDefaults FOR DETERMINE ON MODIFY
       keys FOR Loan~setDefaults,
      setStatusOnReturn FOR DETERMINE ON MODIFY
       keys FOR Loan~setStatusOnReturn,
      validateDates FOR VALIDATE ON SAVE
       keys FOR Loan~validateDates.
ENDCLASS.

CLASS lhc_zr_lib_loan_5459 IMPLEMENTATION.
  METHOD get_global_authorizations.
  ENDMETHOD.
  METHOD setDefaults.

    " 1. Read the new loans
    READ ENTITIES OF zr_lib_loan_5459 IN LOCAL MODE
      ENTITY Loan
        FIELDS ( LoanDate DueDate Status )
        WITH CORRESPONDING #( keys )
      RESULT DATA(loans).

    DATA(today) = cl_abap_context_info=>get_system_date( ).

    " 2. Fill the default values
    LOOP AT loans INTO DATA(loan).
      IF loan-LoanDate IS INITIAL.
        loan-LoanDate = today.
      ENDIF.
      IF loan-DueDate IS INITIAL.
        loan-DueDate = loan-LoanDate + 14.
      ENDIF.
      loan-Status = 'OPEN'.
      MODIFY loans FROM loan.
    ENDLOOP.

    " 3. Write the values back
    MODIFY ENTITIES OF zr_lib_loan_5459 IN LOCAL MODE
      ENTITY Loan
        UPDATE FIELDS ( LoanDate DueDate Status )
        WITH CORRESPONDING #( loans ).

  ENDMETHOD.

  METHOD setStatusOnReturn.

    READ ENTITIES OF zr_lib_loan_5459 IN LOCAL MODE
      ENTITY Loan
        FIELDS ( ReturnDate Status )
        WITH CORRESPONDING #( keys )
      RESULT DATA(loans).

    LOOP AT loans INTO DATA(loan).
      IF loan-ReturnDate IS INITIAL.
        loan-Status = 'OPEN'.
      ELSE.
        loan-Status = 'RETURNED'.
      ENDIF.
      MODIFY loans FROM loan.
    ENDLOOP.

    MODIFY ENTITIES OF zr_lib_loan_5459 IN LOCAL MODE
      ENTITY Loan
        UPDATE FIELDS ( Status )
        WITH CORRESPONDING #( loans ).

  ENDMETHOD.

  METHOD validateDates.

    READ ENTITIES OF zr_lib_loan_5459 IN LOCAL MODE
      ENTITY Loan
        FIELDS ( LoanDate DueDate ReturnDate )
        WITH CORRESPONDING #( keys )
      RESULT DATA(loans).

    LOOP AT loans INTO DATA(loan).

      " Clear the old messages of this check
      APPEND VALUE #( %tky        = loan-%tky
                      %state_area = 'VALIDATE_DATES' ) TO reported-loan.

      " Rule 1: due date after loan date
      IF loan-DueDate < loan-LoanDate.
        APPEND VALUE #( %tky = loan-%tky ) TO failed-loan.
        APPEND VALUE #( %tky             = loan-%tky
                        %state_area      = 'VALIDATE_DATES'
                        %msg             = new_message( id       = 'ZLIB_5459'
                                                        number   = '001'
                                                        severity = if_abap_behv_message=>severity-error )
                        %element-DueDate = if_abap_behv=>mk-on ) TO reported-loan.
      ENDIF.

      " Rule 2: return date not before loan date
      IF loan-ReturnDate IS NOT INITIAL AND loan-ReturnDate < loan-LoanDate.
        APPEND VALUE #( %tky = loan-%tky ) TO failed-loan.
        APPEND VALUE #( %tky                = loan-%tky
                        %state_area         = 'VALIDATE_DATES'
                        %msg                = new_message( id       = 'ZLIB_5459'
                                                           number   = '002'
                                                           severity = if_abap_behv_message=>severity-error )
                        %element-ReturnDate = if_abap_behv=>mk-on ) TO reported-loan.
      ENDIF.

    ENDLOOP.

  ENDMETHOD.

ENDCLASS.
