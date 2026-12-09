CLASS zcl_lib_loan_virt_5459 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_sadl_exit_calc_element_read.
ENDCLASS.

CLASS zcl_lib_loan_virt_5459 IMPLEMENTATION.

  METHOD if_sadl_exit_calc_element_read~get_calculation_info.
    " Fields needed for the calculation, even if not shown on the screen
    INSERT `DUEDATE`    INTO TABLE et_requested_orig_elements.
    INSERT `RETURNDATE` INTO TABLE et_requested_orig_elements.
  ENDMETHOD.

  METHOD if_sadl_exit_calc_element_read~calculate.
    DATA loans TYPE STANDARD TABLE OF zc_lib_loan_5459 WITH DEFAULT KEY.

    MOVE-CORRESPONDING it_original_data TO loans.

    LOOP AT loans INTO DATA(loan).
      TRY.
          DATA(calc) = NEW zcl_lib_fine_calc_5459( due_date    = loan-DueDate
                                                    return_date = loan-ReturnDate ).
          loan-DaysLate = calc->get_overdue_days( ).
          loan-Fine     = calc->get_fine( ).

          IF loan-ReturnDate IS NOT INITIAL.
            loan-CurrentStatus = 'RETURNED'.
          ELSEIF calc->is_overdue( ) = abap_true.
            loan-CurrentStatus = 'OVERDUE'.
          ELSE.
            loan-CurrentStatus = 'OPEN'.
          ENDIF.

        CATCH zcx_lib_loan_5459.
          loan-DaysLate      = 0.
          loan-Fine          = 0.
          loan-CurrentStatus = 'OPEN'.
      ENDTRY.
      MODIFY loans FROM loan.
    ENDLOOP.

    MOVE-CORRESPONDING loans TO ct_calculated_data.
  ENDMETHOD.

ENDCLASS.
