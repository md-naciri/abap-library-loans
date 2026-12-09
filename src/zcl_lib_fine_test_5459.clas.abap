CLASS zcl_lib_fine_test_5459 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_lib_fine_test_5459 IMPLEMENTATION.


    METHOD if_oo_adt_classrun~main.

    " 1. Read all loans with the title of their book
    SELECT l~borrower_name, l~due_date, l~return_date, b~title
      FROM zlib_loan_5459 AS l
      INNER JOIN zlib_book_5459 AS b
        ON b~book_uuid = l~book_uuid
      ORDER BY l~due_date
      INTO TABLE @DATA(loans).

    out->write( |Today: { zcl_lib_fine_calc_5459=>today DATE = ISO }| ).

    " 2. Calculate overdue days and fine for each loan
    LOOP AT loans INTO DATA(loan).
      TRY.
          DATA(calc) = NEW zcl_lib_fine_calc_5459( due_date    = loan-due_date
                                                    return_date = loan-return_date ).

          out->write( |{ loan-title } / { loan-borrower_name }: | &&
                      |{ calc->get_overdue_days( ) } days late, fine { calc->get_fine( ) } MAD| ).

        CATCH zcx_lib_loan_5459.
          out->write( |{ loan-title } / { loan-borrower_name }: no due date, cannot calculate.| ).
      ENDTRY.
    ENDLOOP.

  ENDMETHOD.
ENDCLASS.
