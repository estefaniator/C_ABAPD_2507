CLASS zcl_16_t_local_class DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_16_T_LOCAL_CLASS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA connection TYPE REF TO lcl_connection. " el objeto connection referencia a la clase local lcl_connection
    DATA connections TYPE TABLE OF REF TO lcl_connection. "connections referencia a la clase local lcl_connection

    TRY.

        connection = new #( "creo el nuevo objeto connection con el construtor definido en la clase local.
         i_carrier_id = 'LH'
        i_connection_id = '0400'
        ).


    "connection->carrier_id = 'LH'.
    "connection->connection_id = '0400'.


*        connection->set_attributes(
*        EXPORTING "EXPORTING es opcional.
*            i_carrier_id = 'LH'
*            i_connection_id = '0400' ).

        APPEND connection TO connections.

        CATCH cx_abap_invalid_value.
         out->write( `Method call failed` ).
     ENDTRY.

     TRY.

        connection = new #(
        i_carrier_id = 'AA'
        i_connection_id = '0017' ).

    "connection->carrier_id = 'AA'.
    "connection->connection_id = '0017'.

     " TRY.
*        connection->set_attributes(
*        EXPORTING
*            i_carrier_id = 'AA'
*            i_connection_id = '0017' ).

        APPEND connection TO connections.

        CATCH cx_abap_invalid_value.
         out->write( `Method call failed` ).
     ENDTRY.


    TRY.
        connection = NEW #(
            i_carrier_id = 'SQ'
            i_connection_id = '0001'  ).

    "connection->carrier_id = 'SQ'.
    "connection->connection_id = '0001'.

       "TRY.
*        connection->set_attributes(
*        EXPORTING
*            i_carrier_id = 'SQ'
*            i_connection_id = '0001' ).

        APPEND connection TO connections.

        CATCH cx_abap_invalid_value.
         out->write( `Method call failed` ).
     ENDTRY.


    LOOP AT connections INTO connection.

        out->write( connection->get_output(  ) ).

    ENDLOOP.




  ENDMETHOD.
ENDCLASS.
