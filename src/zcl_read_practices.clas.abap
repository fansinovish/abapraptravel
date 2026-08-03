CLASS zcl_read_practices DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_read_practices IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    READ ENTITY ZI_travel_fansi_u
     BY \_Booking FIELDS (
     AirlineID
     BookingDate
     BookingId
     CustomerId
     CurrencyCode
      )
     WITH VALUE #( ( %key-TravelId = '00004127' ) )
     RESULT DATA(lt_read_bookings_ba)
     LINK DATA(lt_link_table)
     FAILED DATA(ls_failed_rba).



*sort form read

*    READ ENTITY zi_travel_fansi_m
*    FROM VALUE #(
*    (
*    %key-TravelId = '00004127'
*    %control = VALUE #(
*    AgencyId = if_abap_behv=>mk-on
*    CustomerId = if_abap_behv=>mk-on
*    BeginDate = if_abap_behv=>mk-on
*    )
*
*    )
*    )
*    RESULT DATA(lt_result_short)
*    FAILED DATA(lt_failed_sort).
*    IF lt_failed_sort IS NOT INITIAL.
*      out->write( 'Read Failed' ).
*    ELSE.
*      out->write( lt_result_short ).
*    ENDIF.

*    READ ENTITY zi_travel_fansi_m
*    FIELDS ( AgencyId CreatedAt CustomerId )
*    WITH VALUE #(
*    ( %key-TravelId = '00004127' )
*    ( %key-TravelId = '00004128' )
*    )
*    RESULT DATA(lt_result_short)
*    FAILED DATA(lt_failed_sort).
*    IF lt_failed_sort IS NOT INITIAL.
*      out->write( 'Read Failed' ).
*    ELSE.
*      out->write( lt_result_short ).
*    ENDIF.

*    READ ENTITIES OF zi_travel_fansi_m
*    ENTITY zi_travel_fansi_m
*    ALL FIELDS WITH VALUE #(
*    ( %key-TravelId = '00004127' )
*    ( %key-TravelId = '00004128' )
*     )
*    RESULT DATA(lt_result_travel)
*
*     ENTITY zi_booking_fansi_m
*    ALL FIELDS WITH VALUE #(
*    ( %key-TravelId = '00000289' %key-BookingId = '0001' )
*     )
*     RESULT DATA(lt_result_book)
*
*    FAILED DATA(lt_failed_sort).
*
*    IF lt_failed_sort IS NOT INITIAL.
*      out->write( 'Read Failed' ).
*    ELSE.
*      out->write( lt_result_travel ).
*      out->write( lt_result_book ).
*    ENDIF.
*
*    DATA:it_optab          TYPE abp_behv_retrievals_tab,
*         it_travel         TYPE TABLE FOR READ IMPORT zi_travel_fansi_m,
*         it_travel_result  TYPE TABLE FOR READ RESULT zi_travel_fansi_m,
*         it_booking        TYPE TABLE FOR READ IMPORT zi_travel_fansi_m\_Booking,
*         it_booking_result TYPE TABLE FOR READ RESULT zi_travel_fansi_m\_Booking.
*
*    it_travel = VALUE #( (
*%key-TravelId = '00004127'
*%control = VALUE #(
*AgencyId = if_abap_behv=>mk-on
*CustomerId = if_abap_behv=>mk-on
*BeginDate = if_abap_behv=>mk-on ) )
*     ).
*
*    it_booking = VALUE #( (
*%key-TravelId = '00004127'
*%control = VALUE #(
*BookingDate = if_abap_behv=>mk-on
*BookingStatus = if_abap_behv=>mk-on
*BookingId = if_abap_behv=>mk-on ) )
*).
*
*
*    it_optab = VALUE #(
*    ( op = if_abap_behv=>op-r-read
*    entity_name = 'ZI_TRAVEL_FANSI_M'
*    instances = REF #( it_travel )
*    results = REF #( it_travel_result )
*    )
*    ( op = if_abap_behv=>op-r-read_ba
*    entity_name = 'ZI_TRAVEL_FANSI_M'
*    sub_name = '_BOOKING'
*    instances = REF #( it_booking )
*    results = REF #( it_booking_result )
*    )
*    ).
*
*    READ ENTITIES OPERATIONS it_optab FAILED DATA(lt_failed_dy).
*
*    IF lt_failed_dy IS NOT INITIAL.
*      out->write( 'Read Failed' ).
*    ELSE.
*      out->write( it_travel_result ).
*      out->write( it_booking_result ).
*    ENDIF.

  ENDMETHOD.
ENDCLASS.
