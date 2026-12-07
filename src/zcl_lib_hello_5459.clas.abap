CLASS zcl_lib_hello_5459 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.


CLASS zcl_lib_hello_5459 IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    out->write( |Hello Library! Setup OK.| ).
  ENDMETHOD.
ENDCLASS.
