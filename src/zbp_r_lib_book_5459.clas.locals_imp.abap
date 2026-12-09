CLASS lhc_zr_lib_book_5459 DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      get_global_authorizations FOR GLOBAL AUTHORIZATION
        IMPORTING
        REQUEST requested_authorizations FOR Book
        RESULT result,
      validateIsbn FOR VALIDATE ON SAVE
       keys FOR Book~validateIsbn.
ENDCLASS.

CLASS lhc_zr_lib_book_5459 IMPLEMENTATION.
  METHOD get_global_authorizations.
  ENDMETHOD.
  METHOD validateIsbn.

    READ ENTITIES OF zr_lib_book_5459 IN LOCAL MODE
      ENTITY Book
        FIELDS ( Isbn )
        WITH CORRESPONDING #( keys )
      RESULT DATA(books).

    LOOP AT books INTO DATA(book).

      APPEND VALUE #( %tky        = book-%tky
                      %state_area = 'VALIDATE_ISBN' ) TO reported-book.

      IF book-Isbn IS INITIAL.
        CONTINUE.
      ENDIF.

      IF strlen( book-Isbn ) <> 13 OR book-Isbn CN '0123456789'.
        APPEND VALUE #( %tky = book-%tky ) TO failed-book.
        APPEND VALUE #( %tky          = book-%tky
                        %state_area   = 'VALIDATE_ISBN'
                        %msg          = new_message( id       = 'ZLIB_5459'
                                                     number   = '004'
                                                     severity = if_abap_behv_message=>severity-error )
                        %element-Isbn = if_abap_behv=>mk-on ) TO reported-book.
      ENDIF.

    ENDLOOP.

  ENDMETHOD.

ENDCLASS.
