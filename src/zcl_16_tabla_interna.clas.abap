CLASS zcl_16_tabla_interna DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_16_TABLA_INTERNA IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  out->write( '1.CREATE TABLE' ).
   DATA precios_productos TYPE TABLE OF i.

  out->write( '2. ADD INSERT TABLE' ).
    APPEND 150 TO precios_productos.
    APPEND 230 TO precios_productos.
    APPEND 95 TO precios_productos.
    APPEND 400 TO precios_productos.


   out->write( '3. PRECIO ESPECIFICO' ).

    DATA lv_precio_especifico TYPE i VALUE 3.
    DATA lv_contador TYPE i VALUE 0.

    LOOP AT precios_productos INTO DATA(precio).
    lv_contador = lv_contador + 1.
    IF lv_contador = lv_precio_especifico.
    out->write('VALOR DE PRECIO EN FILA 3 ES :' && precio ).
    ENDIF.

    ENDLOOP.
    out->write( '3. OTRA SOLUCIÓN' ).

    DATA lv_precio TYPE i.
    lv_precio = precios_productos[ 3 ].
    out->write( '3. PRECIO PRODUCTO OTRA SOLUCIÓN -> ' && lv_precio ).




    out->write( '4. PRECIO Y EL PROMEDIO' ).
    DATA lv_suma_precio TYPE i VALUE 0.
    DATA lv_promedio TYPE i VALUE 0.

    DATA lv_cont TYPE i VALUE 0.

    LOOP AT precios_productos INTO DATA(precio_actual).
    lv_suma_precio = lv_suma_precio + precio_actual.
    lv_cont = lv_cont + 1.
    lv_promedio = lv_suma_precio / lv_cont.

    ENDLOOP.

    out->write('SUMA DE TODOS LOS PRECIOS: ' && lv_suma_precio ).
    out->write('PROMEDIO DE TODOS LOS PRECIOS: ' && lv_promedio ).


    out->write( 'VER LINEAS DE TABLA' ).
    DATA(lv_num_lineas) = lines( precios_productos ).
     out->write(  lv_num_lineas ).

     out->write( '5. CLEAR' ).
     CLEAR precios_productos.


  ENDMETHOD.
ENDCLASS.
