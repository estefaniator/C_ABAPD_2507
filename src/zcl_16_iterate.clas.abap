CLASS zcl_16_iterate DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_16_ITERATE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    out->write( 'DECLARE CONST' ).
    CONSTANTS max_count TYPE i VALUE 20. "maximo contador"

    out->write( 'DECLARE TABLE' ).
    DATA numbers TYPE TABLE OF i.  "tabla numbers
    DATA(cont) = 0. "contador

    DATA lv_salida TYPE TABLE OF string. "salida/output



    DO max_count TIMES. "for (let i = 1; i <= max_count; i++){}
        CASE sy-index.
            WHEN 1. APPEND 0 TO numbers.
            WHEN 2. APPEND 1 TO numbers.
            WHEN OTHERS.
                APPEND numbers[ sy-index - 2  ] + numbers[ sy-index - 1  ] TO numbers. "las dos posiciones anterior -2 y -1

        ENDCASE.
    ENDDO.

    LOOP AT numbers INTO DATA(numb).
        cont = cont + 1.
        APPEND | { cont WIDTH = 4 }:{ numb WIDTH = 10 ALIGN = RIGHT } | TO lv_salida.  "Se recorre el bucle para mostar el indice y los números que se van sumando

    ENDLOOP.

    out->write( data = lv_salida
    name = |The firts { max_count }Fibonacci numbers| ).
  ENDMETHOD.
ENDCLASS.
