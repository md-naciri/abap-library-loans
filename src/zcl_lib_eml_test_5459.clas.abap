CLASS zcl_lib_eml_test_5459 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_lib_eml_test_5459 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    " 1. Find the book "Sapiens" by its ISBN
    SELECT SINGLE book_uuid, title
      FROM zlib_book_5459
      WHERE isbn = '9780062316097'
      INTO @DATA(book).
    IF sy-subrc <> 0.
      out->write( |Book not found.| ).
      RETURN.
    ENDIF.

    " 2. Create a loan through the business object
    MODIFY ENTITIES OF zr_lib_loan_5459
      ENTITY Loan
        CREATE FIELDS ( BookUUID BorrowerName )
        WITH VALUE #( ( %cid         = 'LOAN_1'
                        BookUUID     = book-book_uuid
                        BorrowerName = 'EML Test' ) )
      MAPPED   DATA(mapped)
      FAILED   DATA(failed)
      REPORTED DATA(reported).

    " 3. Save: the validations run here
    COMMIT ENTITIES
      RESPONSE OF zr_lib_loan_5459
      FAILED   DATA(commit_failed)
      REPORTED DATA(commit_reported).

    " 4. Show the result
    IF commit_failed IS INITIAL.
      out->write( |Loan created for "{ book-title }".| ).
    ELSE.
      out->write( |Loan rejected for "{ book-title }":| ).
      LOOP AT commit_reported-loan INTO DATA(message).
        IF message-%msg IS BOUND.
          out->write( message-%msg->if_message~get_text( ) ).
        ENDIF.
      ENDLOOP.
    ENDIF.

  ENDMETHOD.
ENDCLASS.
