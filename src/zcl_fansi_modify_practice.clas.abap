CLASS zcl_fansi_modify_practice DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_FANSI_MODIFY_PRACTICE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*    DATA: lt_book TYPE TABLE FOR CREATE zi_travel_fansi_m\_Booking.
*
*    MODIFY ENTITY zi_travel_fansi_m
*    CREATE FROM VALUE #( ( %cid = 'cid1'
*    %data-BeginDate = '20240225'
*    %control-BeginDate = if_abap_behv=>mk-on ) )
*     CREATE BY \_Booking
*     FROM VALUE #( ( %cid_ref = 'cid1'
*     %target = VALUE #(
*     (  %cid = 'cid1'
*     BookingDate = '20240216'
*     %control-BookingDate = if_abap_behv=>mk-on )
*
*      ) ) )
*     FAILED FINAL(it_failed)
*     MAPPED FINAL(it_mapped)
*     REPORTED FINAL(it_result).
*
*    IF it_failed IS NOT INITIAL.
*      out->write( it_failed ).
*    ELSE.
*      COMMIT ENTITIES.
*    ENDIF.
*
*    MODIFY ENTITY zi_travel_fansi_m
*    DELETE FROM VALUE #( ( %key-TravelId = '0000004172' ) )
*    FAILED FINAL(it_failed1)
*    MAPPED FINAL(it_mapped1)
*    REPORTED FINAL(it_result1).
*
*    IF it_failed1 IS NOT INITIAL.
*      out->write( it_failed1 ).
*    ELSE.
*      COMMIT ENTITIES.
*    ENDIF.

*    MODIFY ENTITY zi_booking_fansi_m
*    DELETE FROM VALUE #( ( %key-TravelId = '0000004172' %key-BookingId = '0010' ) )
*    FAILED FINAL(it_failed1)
*    MAPPED FINAL(it_mapped1)
*    REPORTED FINAL(it_result1).
*
*    IF it_failed1 IS NOT INITIAL.
*      out->write( it_failed1 ).
*    ELSE.
*      COMMIT ENTITIES.
*    ENDIF.
*2->{ AUTO FILL CID WITH FIELDS_TAB }
    MODIFY ENTITY zi_travel_fansi_m
    CREATE AUTO FILL CID WITH VALUE #( (
    %data-BeginDate = '20240225'
    %control-BeginDate = if_abap_behv=>mk-on ) )
     FAILED FINAL(it_failed)
     MAPPED FINAL(it_mapped)
     REPORTED FINAL(it_result).

    IF it_failed IS NOT INITIAL.
      out->write( it_failed ).
    ELSE.
      COMMIT ENTITIES.
    ENDIF.

*3- AUTO FILL CID FIELDS ( comp1 compp2 ... ) with field tab

    MODIFY ENTITIES OF  zi_travel_fansi_m
    ENTITY zi_travel_fansi_m
    UPDATE FIELDS ( BeginDate )
    WITH VALUE #( ( %key-TravelId = '0000004172'
    BeginDate = '20240324'
     ) )
     ENTITY zi_travel_fansi_m
     DELETE FROM VALUE #( ( TravelId = '0000004172' ) ).
    COMMIT ENTITIES.

*4-> { [AUTO FILL CID] SET FIELDS WITH fields_tab }...0
    MODIFY ENTITY zi_travel_fansi_m
    UPDATE SET FIELDS WITH VALUE #( ( %key-TravelId = '0000004172'
        BeginDate = '20240324' ) ).
        COMMIT ENTITIES.

  ENDMETHOD.
ENDCLASS.
