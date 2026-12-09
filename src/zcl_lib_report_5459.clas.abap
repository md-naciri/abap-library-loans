CLASS zcl_lib_report_5459 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_lib_report_5459 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    TYPES: BEGIN OF ty_count,
             book_uuid  TYPE sysuuid_x16,
             open_loans TYPE i,
           END OF ty_count.

    DATA open_counts TYPE HASHED TABLE OF ty_count WITH UNIQUE KEY book_uuid.
    DATA books       TYPE SORTED TABLE OF zlib_book_5459 WITH NON-UNIQUE KEY title.

    " 1. Number of loans not returned, per book
    SELECT book_uuid, COUNT(*) AS open_loans
      FROM zlib_loan_5459
      WHERE status <> 'RETURNED'
      GROUP BY book_uuid
      INTO TABLE @open_counts.

    " 2. All books (sorted by title automatically)
    SELECT * FROM zlib_book_5459
      INTO TABLE @books.

    " 3. Availability per book
    out->write( |=== Availability report ===| ).

    LOOP AT books INTO DATA(book).
      DATA(open)      = VALUE i( open_counts[ book_uuid = book-book_uuid ]-open_loans OPTIONAL ).
      DATA(available) = book-copies - open.

      out->write( |{ book-title }: { book-copies } copies, { open } out, { available } available| ).
    ENDLOOP.

    " 4. Activity log: borrowings + returns in one list
    SELECT borrower_name, loan_date AS event_date, 'BORROWED' AS event
      FROM zlib_loan_5459
      WHERE loan_date IS NOT INITIAL
    UNION ALL
    SELECT borrower_name, return_date AS event_date, 'RETURNED' AS event
      FROM zlib_loan_5459
      WHERE return_date IS NOT INITIAL
    ORDER BY event_date DESCENDING
    INTO TABLE @DATA(events).

    out->write( |=== Activity log ===| ).

    LOOP AT events INTO DATA(event).
      out->write( |{ event-event_date DATE = ISO }  { event-borrower_name }  { event-event }| ).
    ENDLOOP.

  ENDMETHOD.
ENDCLASS.
