CLASS zcl_lib_fine_calc_5459 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    TYPES ty_amount TYPE p LENGTH 8 DECIMALS 2.

    CONSTANTS c_daily_fine TYPE ty_amount VALUE '2.00'.

    CLASS-DATA today TYPE d READ-ONLY.

    CLASS-METHODS class_constructor.

    METHODS constructor
      IMPORTING due_date    TYPE d
                return_date TYPE d OPTIONAL
      RAISING   zcx_lib_loan_5459.

    METHODS is_overdue
      RETURNING VALUE(result) TYPE abap_bool.

    METHODS get_overdue_days
      RETURNING VALUE(result) TYPE i.

    METHODS get_fine
      RETURNING VALUE(result) TYPE ty_amount.

  PRIVATE SECTION.
    DATA due_date    TYPE d.
    DATA return_date TYPE d.
ENDCLASS.

CLASS zcl_lib_fine_calc_5459 IMPLEMENTATION.

  METHOD class_constructor.
    today = cl_abap_context_info=>get_system_date( ).
  ENDMETHOD.

  METHOD constructor.
    IF due_date IS INITIAL.
      RAISE EXCEPTION TYPE zcx_lib_loan_5459.
    ENDIF.
    me->due_date    = due_date.
    me->return_date = return_date.
  ENDMETHOD.

  METHOD is_overdue.
    result = xsdbool( get_overdue_days( ) > 0 ).
  ENDMETHOD.

  METHOD get_overdue_days.
    DATA reference_date TYPE d.

    IF return_date IS INITIAL.
      reference_date = today.
    ELSE.
      reference_date = return_date.
    ENDIF.

    result = reference_date - due_date.

    IF result < 0.
      result = 0.
    ENDIF.
  ENDMETHOD.

  METHOD get_fine.
    result = get_overdue_days( ) * c_daily_fine.
  ENDMETHOD.

ENDCLASS.
