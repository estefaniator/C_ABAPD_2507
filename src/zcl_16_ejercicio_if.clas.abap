CLASS zcl_16_ejercicio_if DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_16_EJERCICIO_IF IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA lv_numero TYPE i  VALUE 10.

  IF lv_numero > 5.
  out->write( 'EL NÚMERO ES MAYOR QUE 5 PORQUE ES :' && lv_numero ).
  ENDIF.

  ENDMETHOD.
ENDCLASS.
