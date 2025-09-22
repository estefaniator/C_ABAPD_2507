CLASS zcl_16_compute DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_16_COMPUTE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA lv_number1 TYPE i  VALUE 123.
  DATA lv_number2 TYPE i  VALUE 0.
  DATA lv_result TYPE P  LENGTH 8 DECIMALS 2.
  DATA op TYPE C LENGTH 1  VALUE '%'.
  DATA output TYPE string.


  CASE op.
  WHEN '+'.
    lv_result = lv_number1 + lv_number2.
    out->write( lv_result ).
  WHEN '-'.
     lv_result = lv_number1 - lv_number2.
     out->write( lv_result ).
  WHEN '*'.
     lv_result = lv_number1 * lv_number2.
     out->write( lv_result ).
  WHEN '/'.
     TRY.
     lv_result = lv_number1 / lv_number2.
     CATCH cx_sy_zerodivide.
     output = |División no definida | .
     ENDTRY.
  WHEN OTHERS.
     output = |Este operador no es válido : { op } | .
 ENDCASE.

    IF output IS INITIAL.
        output  = |{ lv_number1 }  { op } { lv_number2 }  = { lv_result }|.
    ENDIF.

    out->write( output ).

  ENDMETHOD.
ENDCLASS.
