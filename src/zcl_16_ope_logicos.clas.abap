CLASS zcl_16_ope_logicos DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_16_OPE_LOGICOS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA lv_edad TYPE i  VALUE 25.
    DATA lv_tiene_licencia TYPE C LENGTH 1.         " Correcto si lo haces con LENGTH separado
    lv_tiene_licencia = 'X'.

   IF lv_edad BETWEEN 18 AND 25 AND lv_tiene_licencia IS NOT INITIAL.
   out->write( 'ES CONDUCTOR APTO.' ).
   ELSE.
   out->write( 'NO CUMPLES REQUISITOS PARA CONDUCIR.' ).
   ENDIF.

  ENDMETHOD.
ENDCLASS.
