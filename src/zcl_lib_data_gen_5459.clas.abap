CLASS zcl_lib_data_gen_5459 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_lib_data_gen_5459 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    " Internal tables with the same structure as the DB tables
    DATA lt_books TYPE STANDARD TABLE OF zlib_book_5459 WITH EMPTY KEY.
    DATA lt_loans TYPE STANDARD TABLE OF zlib_loan_5459 WITH EMPTY KEY.
    DATA lv_now   TYPE timestampl.

    " Context: current user, today's date, current timestamp
    DATA(lv_user)  = cl_abap_context_info=>get_user_technical_name( ).
    DATA(lv_today) = cl_abap_context_info=>get_system_date( ).
    GET TIME STAMP FIELD lv_now.

    " 1. Delete old data (loans first, then books)
    DELETE FROM zlib_loan_5459.
    DELETE FROM zlib_book_5459.

    TRY.
        " 2. Build the books
        lt_books = VALUE #(
          local_created_by      = lv_user
          local_created_at      = lv_now
          local_last_changed_by = lv_user
          local_last_changed_at = lv_now
          last_changed_at       = lv_now
          ( book_uuid = cl_system_uuid=>create_uuid_x16_static( )
            title = 'Clean Code' author = 'Robert C. Martin'
            isbn = '9780132350884' category = 'IT'
            publication_year = '2008' copies = 3 )
          ( book_uuid = cl_system_uuid=>create_uuid_x16_static( )
            title = 'The Pragmatic Programmer' author = 'Hunt & Thomas'
            isbn = '9780135957059' category = 'IT'
            publication_year = '2019' copies = 2 )
          ( book_uuid = cl_system_uuid=>create_uuid_x16_static( )
            title = 'Atomic Habits' author = 'James Clear'
            isbn = '9780735211292' category = 'Self-help'
            publication_year = '2018' copies = 2 )
          ( book_uuid = cl_system_uuid=>create_uuid_x16_static( )
            title = 'Sapiens' author = 'Yuval Noah Harari'
            isbn = '9780062316097' category = 'History'
            publication_year = '2015' copies = 1 )
          ( book_uuid = cl_system_uuid=>create_uuid_x16_static( )
            title = 'The Alchemist' author = 'Paulo Coelho'
            isbn = '9780062315007' category = 'Novel'
            publication_year = '2014' copies = 2 ) ).

        " 3. Build the loans (linked to books by ISBN)
        lt_loans = VALUE #(
          local_created_by      = lv_user
          local_created_at      = lv_now
          local_last_changed_by = lv_user
          local_last_changed_at = lv_now
          last_changed_at       = lv_now
          ( loan_uuid     = cl_system_uuid=>create_uuid_x16_static( )
            book_uuid     = lt_books[ isbn = '9780132350884' ]-book_uuid
            borrower_name = 'Yassine Alaoui'
            loan_date     = lv_today - 20
            due_date      = lv_today - 6
            status        = 'OVERDUE' )
          ( loan_uuid     = cl_system_uuid=>create_uuid_x16_static( )
            book_uuid     = lt_books[ isbn = '9780735211292' ]-book_uuid
            borrower_name = 'Salma Bennani'
            loan_date     = lv_today - 5
            due_date      = lv_today + 9
            status        = 'OPEN' )
          ( loan_uuid     = cl_system_uuid=>create_uuid_x16_static( )
            book_uuid     = lt_books[ isbn = '9780062316097' ]-book_uuid
            borrower_name = 'Omar Tazi'
            loan_date     = lv_today - 30
            due_date      = lv_today - 16
            return_date   = lv_today - 18
            status        = 'RETURNED' )
          ( loan_uuid     = cl_system_uuid=>create_uuid_x16_static( )
            book_uuid     = lt_books[ isbn = '9780132350884' ]-book_uuid
            borrower_name = 'Salma Bennani'
            loan_date     = lv_today - 3
            due_date      = lv_today + 11
            status        = 'OPEN' ) ).

        " 4. Write to the database
        INSERT zlib_book_5459 FROM TABLE @lt_books.
        INSERT zlib_loan_5459 FROM TABLE @lt_loans.

      CATCH cx_uuid_error INTO DATA(lx_uuid).
        out->write( |UUID error: { lx_uuid->get_text( ) }| ).
        RETURN.
      CATCH cx_sy_itab_line_not_found.
        out->write( |A book referenced by a loan was not found.| ).
        RETURN.
    ENDTRY.

    " 5. Show a summary
    out->write( |{ lines( lt_books ) } books and { lines( lt_loans ) } loans created.| ).
    LOOP AT lt_loans INTO DATA(ls_loan).
      out->write( |{ ls_loan-borrower_name } - due { ls_loan-due_date DATE = ISO } - { ls_loan-status }| ).
    ENDLOOP.

  ENDMETHOD.
ENDCLASS.
