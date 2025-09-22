CLASS zcl_16_ejercicio_if_elseif DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_16_EJERCICIO_IF_ELSEIF IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  DATA lv_puntuacion TYPE i  VALUE 75.

  IF lv_puntuacion >= 90.
  out->write( 'EXCELENTE :' && lv_puntuacion ).

  ELSEIF lv_puntuacion >= 70 OR lv_puntuacion < 90.

  out->write( 'BUEN TRABAJO :' && lv_puntuacion ).

  ELSE.

  out->write( 'NECESITAS MEJORAR :' && lv_puntuacion ).

  ENDIF.

  ENDMETHOD.
ENDCLASS.
