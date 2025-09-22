CLASS zcl_16_casa DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_16_CASA IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


    DATA mi_casa TYPE REF TO lcl_casa.
    DATA registro_casa TYPE TABLE OF REF TO lcl_casa.

    mi_casa = new #( ).

    mi_casa->casa_id ='casa_01'.
    mi_casa->material_casa = 'cemento'.
    mi_casa->direccion = 'calle_01'.
    mi_casa->propietario ='cerdito_01'.
    mi_casa->precio = 100000.

    APPEND mi_casa TO registro_casa.

    mi_casa = new #( ).

    mi_casa->casa_id ='casa_02'.
    mi_casa->material_casa = 'barro'.
    mi_casa->direccion = 'calle_02'.
    mi_casa->propietario ='cerdito_02'.
    mi_casa->precio = 50000.

    APPEND mi_casa TO registro_casa.

    mi_casa = new #( ).

    mi_casa->casa_id ='casa_03'.
    mi_casa->material_casa = 'paja'.
    mi_casa->direccion = 'calle_03'.
    mi_casa->propietario ='cerdito_03'.
    mi_casa->precio = 10000.

    APPEND mi_casa TO registro_casa.

  ENDMETHOD.
ENDCLASS.
