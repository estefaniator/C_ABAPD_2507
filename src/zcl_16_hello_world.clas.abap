CLASS zcl_16_hello_world DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_16_HELLO_WORLD IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  "out->write( 'Hello World' ).

  out->write( '-----------------Ejercicio 1------------------' ).

  DATA lv_manzanas_ini TYPE i VALUE 25.
  DATA lv_manzanas_compra TYPE i VALUE 10.
  DATA lv_manzanas_vend TYPE i VALUE 5 .
  DATA lv_total_manzanas TYPE i.
  DATA lv_manzanas_cesta TYPE P LENGTH 5 DECIMALS 2.


  lv_total_manzanas = ( lv_manzanas_ini + lv_manzanas_compra - lv_manzanas_vend ).
  lv_manzanas_cesta = lv_total_manzanas / 3.

  out->write( 'Resultado cesta manzanas: ' && lv_manzanas_cesta ).


 out->write( '-----------------Ejercicio 2------------------' ).


  DATA lv_total_caramelos TYPE i VALUE 20.
  DATA lv_ninos TYPE i VALUE 7.
  DATA: lv_resultado TYPE i.

  lv_resultado = lv_total_caramelos DIV lv_ninos.

  out->write( 'Resultado de caramelos por niños: ' && lv_resultado ).


  out->write( '-----------------Ejercicio 3------------------' ).

  DATA lv_total_caramel TYPE i VALUE 20.
  DATA lv_nino TYPE i VALUE 7.
  DATA: lv_resto TYPE i.

  lv_resto = lv_total_caramel MOD lv_nino.
  out->write( 'Resto de operación de caramelos: ' && lv_resto ).

 out->write( '-----------------Ejercicio 4------------------' ).

 DATA lv_num5 TYPE i VALUE 5.
 DATA lv_num3 TYPE i VALUE 3.
 DATA lv_num2 TYPE i VALUE 2 .
 DATA lv_result TYPE i .
 DATA lv_result_correct TYPE i .

 lv_result = ( lv_num5 +  lv_num3 * lv_num2 ).
 lv_result_correct = ( lv_num5 +  lv_num3 ) * lv_num2 .
 out->write( 'Resultado sin paréntesis: ' && lv_result ).
 out->write( 'Resultado con paréntesis: ' && lv_result_correct ).





  ENDMETHOD.
ENDCLASS.
