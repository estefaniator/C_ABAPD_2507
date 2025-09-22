CLASS zcl_16_case DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_16_CASE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

   DATA lv_dia_semana TYPE i  VALUE 3.

   CASE lv_dia_semana.
  WHEN 1.
    out->write( 'LUNES' ).
  WHEN 7.
    out->write( 'DOMINGO' ).
  WHEN 2.
    out->write( 'MARTES' ).
  WHEN OTHERS.
     out->write( 'ES OTRO DÍA' ).
ENDCASE.


  ENDMETHOD.
ENDCLASS.
