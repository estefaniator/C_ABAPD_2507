CLASS zcl_16_ejercicio_if_else DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_16_EJERCICIO_IF_ELSE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA lv_temperatura TYPE i  VALUE 18.

  IF lv_temperatura >= 25.
  out->write( 'HACE CALOR. LA TEMPERATURA ES DE :' && lv_temperatura ).
  ELSE.
  out->write( 'HACE FRESCO. LA TEMPERATURA ES DE :' && lv_temperatura ).
  ENDIF.
  ENDMETHOD.
ENDCLASS.
