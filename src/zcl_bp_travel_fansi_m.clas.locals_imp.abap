CLASS lsc_zi_travel_fansi_m DEFINITION INHERITING FROM cl_abap_behavior_saver.

  PROTECTED SECTION.

    METHODS save_modified REDEFINITION.

ENDCLASS.

CLASS lsc_zi_travel_fansi_m IMPLEMENTATION.

  METHOD save_modified.

    DATA: lt_travel_log TYPE STANDARD TABLE OF zlog_fansi_m.
    DATA: lt_travel_log_c TYPE STANDARD TABLE OF zlog_fansi_m.
    DATA: lt_travel_log_u TYPE STANDARD TABLE OF zlog_fansi_m.

    IF create-zi_travel_fansi_m IS NOT INITIAL.

      lt_travel_log =  CORRESPONDING #( create-zi_travel_fansi_m ).
      LOOP AT lt_travel_log ASSIGNING FIELD-SYMBOL(<ls_travel_log>).

        <ls_travel_log>-changing_operation = 'CREATE'.
        GET TIME STAMP FIELD <ls_travel_log>-created_at.

        READ TABLE create-zi_travel_fansi_m ASSIGNING FIELD-SYMBOL(<ls_travel>)
        WITH TABLE KEY entity COMPONENTS TravelId = <ls_travel_log>-travelid.
        IF sy-subrc EQ 0.

          IF <ls_travel>-%control-BookingFee = cl_abap_behv=>flag_changed.
            <ls_travel_log>-changed_field_name = 'Booking Fee'.
            <ls_travel_log>-changed_value = <ls_travel>-BookingFee.
            TRY.
                <ls_travel_log>-change_id = cl_system_uuid=>create_uuid_x16_static(  ).
              CATCH cx_uuid_error.
                "handle exception
            ENDTRY.
            APPEND <ls_travel_log> TO lt_travel_log_c.
          ENDIF.

          IF <ls_travel>-%control-OverallStatus = cl_abap_behv=>flag_changed.
            <ls_travel_log>-changed_field_name = 'Overall Status'.
            <ls_travel_log>-changed_value = <ls_travel>-OverallStatus.
            TRY.
                <ls_travel_log>-change_id = cl_system_uuid=>create_uuid_x16_static(  ).
              CATCH cx_uuid_error.
                "handle exception
            ENDTRY.
            APPEND <ls_travel_log> TO lt_travel_log_c.
          ENDIF.

        ENDIF.

      ENDLOOP.
      INSERT zlog_fansi_m FROM TABLE @lt_travel_log_c.
    ENDIF.
    IF update-zi_travel_fansi_m IS NOT INITIAL.

      lt_travel_log = CORRESPONDING #( update-zi_travel_fansi_m ).

      LOOP AT update-zi_travel_fansi_m ASSIGNING FIELD-SYMBOL(<ls_log_update>).
        ASSIGN lt_travel_log[ travelid = <ls_log_update>-TravelId ] TO FIELD-SYMBOL(<ls_log_u>).

        <ls_log_u>-changing_operation = 'UPDATE'.
        GET TIME STAMP FIELD <ls_log_u>-created_at.

        IF <ls_log_update>-%control-CustomerId = if_abap_behv=>mk-on.
          <ls_travel_log>-changed_field_name = 'CustomerId'.
          <ls_travel_log>-changed_value = <ls_travel>-CustomerId.
          TRY.
              <ls_travel_log>-change_id = cl_system_uuid=>create_uuid_x16_static(  ).
            CATCH cx_uuid_error.
              "handle exception
          ENDTRY.
          APPEND <ls_log_u> TO lt_travel_log_u.
        ENDIF.

        IF <ls_log_update>-%control-Description = if_abap_behv=>mk-on.
          <ls_log_u>-changed_field_name = 'Description'.
          <ls_log_u>-changed_value = <ls_log_update>-Description.
          TRY.
              <ls_log_u>-change_id = cl_system_uuid=>create_uuid_x16_static(  ).
            CATCH cx_uuid_error.
              "handle exception
          ENDTRY.
          APPEND <ls_log_u> TO lt_travel_log_u.
        ENDIF.

      ENDLOOP.
      INSERT zlog_fansi_m FROM TABLE @lt_travel_log_u.
    ENDIF.
    IF delete-zi_travel_fansi_m IS NOT INITIAL.
      lt_travel_log = CORRESPONDING #( delete-zi_travel_fansi_m ).
      LOOP AT lt_travel_log ASSIGNING FIELD-SYMBOL(<ls_log_del>).
        <ls_log_del>-changing_operation = 'DELETE'.
        GET TIME STAMP FIELD <ls_log_del>-created_at.
        TRY.
            <ls_log_del>-change_id = cl_system_uuid=>create_uuid_x16_static(  ).
          CATCH cx_uuid_error.
            "handle exception
        ENDTRY.
      ENDLOOP.
      INSERT zlog_fansi_m FROM TABLE @lt_travel_log.
    ENDIF.

**********************************************************************
******************UNMANAGED SAVE**************************************
**********************************************************************
    DATA: lt_book_supp TYPE STANDARD TABLE OF zbooksupp_fans_m.

    IF create-zi_booksuppl_fans_m IS NOT INITIAL.

      lt_book_supp = VALUE #( FOR ls_booksupp IN create-zi_booksuppl_fans_m
      (
      travel_id = ls_booksupp-TravelId
      booking_id = ls_booksupp-BookingId
      booking_supplement_id = ls_booksupp-BookingSupplementId
      supplement_id = ls_booksupp-SupplementId
      price = ls_booksupp-Price
      currency_code = ls_booksupp-CurrencyCode
      last_changed_at = ls_booksupp-LastChangedAt
      ) ).
      INSERT zbooksupp_fans_m FROM TABLE @lt_book_supp.

    ENDIF.
    IF update-zi_booksuppl_fans_m IS NOT INITIAL.

      lt_book_supp = VALUE #( FOR ls_booksupp IN update-zi_booksuppl_fans_m
(
travel_id = ls_booksupp-TravelId
booking_id = ls_booksupp-BookingId
booking_supplement_id = ls_booksupp-BookingSupplementId
supplement_id = ls_booksupp-SupplementId
price = ls_booksupp-Price
currency_code = ls_booksupp-CurrencyCode
last_changed_at = ls_booksupp-LastChangedAt
) ).

      UPDATE zbooksupp_fans_m FROM TABLE @lt_book_supp.

    ENDIF.
    IF delete-zi_booksuppl_fans_m IS NOT INITIAL.

      lt_book_supp = VALUE #( FOR ls_book_supp IN delete-zi_booksuppl_fans_m
       (
       travel_id = ls_book_supp-TravelId
       booking_id = ls_book_supp-BookingId
       booking_supplement_id = ls_book_supp-BookingSupplementId
       ) ).
      DELETE zbooksupp_fans_m FROM TABLE @lt_book_supp.

    ENDIF.

  ENDMETHOD.

ENDCLASS.

CLASS lhc_ZI_TRAVEL_FANSI_M DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_travel_fansi_m RESULT result.

    METHODS accepttravel FOR MODIFY
      IMPORTING keys FOR ACTION zi_travel_fansi_m~accepttravel RESULT result.

    METHODS copytravel FOR MODIFY
      IMPORTING keys FOR ACTION zi_travel_fansi_m~copytravel.

    METHODS recalctotprice FOR MODIFY
      IMPORTING keys FOR ACTION zi_travel_fansi_m~recalctotprice.

    METHODS rejecttravel FOR MODIFY
      IMPORTING keys FOR ACTION zi_travel_fansi_m~rejecttravel RESULT result.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zi_travel_fansi_m RESULT result.
    METHODS validatecustomer FOR VALIDATE ON SAVE
      IMPORTING keys FOR zi_travel_fansi_m~validatecustomer.
    METHODS validatebookingfee FOR VALIDATE ON SAVE
      IMPORTING keys FOR zi_travel_fansi_m~validatebookingfee.

    METHODS validatecurrencycode FOR VALIDATE ON SAVE
      IMPORTING keys FOR zi_travel_fansi_m~validatecurrencycode.

    METHODS validatedates FOR VALIDATE ON SAVE
      IMPORTING keys FOR zi_travel_fansi_m~validatedates.

    METHODS validatestatus FOR VALIDATE ON SAVE
      IMPORTING keys FOR zi_travel_fansi_m~validatestatus.
    METHODS calculatetotalprice FOR DETERMINE ON MODIFY
      IMPORTING keys FOR zi_travel_fansi_m~calculatetotalprice.

    METHODS earlynumbering_cba_booking FOR NUMBERING
      IMPORTING entities FOR CREATE zi_travel_fansi_m\_booking.

    METHODS earlynumbering_create FOR NUMBERING
      IMPORTING entities FOR CREATE zi_travel_fansi_m.

ENDCLASS.

CLASS lhc_ZI_TRAVEL_FANSI_M IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD earlynumbering_create.

    DATA(lt_entities) = entities.
    DELETE lt_entities WHERE TravelId IS NOT INITIAL.
    TRY.
        cl_numberrange_runtime=>number_get(
          EXPORTING
*      ignore_buffer     =
            nr_range_nr       = '01'
            object            = '/DMO/TRV_M'
          quantity          = CONV #( lines( lt_entities ) )
*      subobject         =
*      toyear            =
          IMPORTING
            number            = DATA(lv_latest_num)
            returncode        = DATA(lv_code)
            returned_quantity = DATA(lv_qty)
        ).
      CATCH cx_nr_object_not_found.
      CATCH cx_number_ranges INTO DATA(lo_error).
        LOOP AT lt_entities INTO DATA(ls_error).
          APPEND VALUE #(
          %cid = ls_error-%cid
          %key = ls_error-%key ) TO failed-zi_travel_fansi_m.
          APPEND VALUE #(
          %cid = ls_error-%cid
          %key = ls_error-%key
          %msg = lo_error ) TO reported-zi_travel_fansi_m.
        ENDLOOP.
        EXIT.
    ENDTRY.

    ASSERT lv_qty = lines( lt_entities ).

    DATA:lt_travel_fansi_m TYPE TABLE FOR MAPPED EARLY zi_travel_fansi_m,
         ls_travel_fansi_m LIKE LINE OF lt_travel_fansi_m.

    DATA(lv_curr_num) = lv_latest_num - lv_qty.

    LOOP AT lt_entities INTO DATA(ls_entities).
      lv_curr_num = lv_curr_num + 1.
      ls_travel_fansi_m = VALUE #(
      %cid = ls_entities-%cid
      TravelId = lv_curr_num ).

*APPEND ls_travel_fansi_m TO mapped-zi_travel_fansi_m.

      APPEND VALUE #( %cid = ls_entities-%cid TravelId = lv_curr_num ) TO mapped-zi_travel_fansi_m.

    ENDLOOP.

  ENDMETHOD.

  METHOD earlynumbering_cba_Booking.

    DATA: lv_max_booking TYPE /dmo/booking_id.

    READ ENTITIES OF zi_travel_fansi_m IN LOCAL MODE
    ENTITY zi_travel_fansi_m BY \_Booking
    FROM CORRESPONDING #( entities )
    LINK DATA(lt_link_data).

    LOOP AT entities ASSIGNING FIELD-SYMBOL(<ls_group_entity>) GROUP BY <ls_group_entity>-TravelId.

      lv_max_booking = REDUCE #( INIT lv_max = CONV /dmo/booking_id( '0' )
       FOR ls_link IN lt_link_data USING KEY entity
       WHERE ( source-TravelId = <ls_group_entity>-TravelId )
       NEXT lv_max = COND /dmo/booking_id( WHEN lv_max < ls_link-target-BookingId
                                           THEN ls_link-target-BookingId
                                           ELSE lv_max  )
        ).
      lv_max_booking = REDUCE #( INIT lv_max = lv_max_booking
      FOR ls_entity IN entities USING KEY entity
      WHERE ( TravelId = <ls_group_entity>-TravelId )
      FOR ls_booking IN ls_entity-%target
             NEXT lv_max = COND /dmo/booking_id( WHEN lv_max < ls_booking-BookingId
                                                 THEN ls_booking-BookingId
                                                 ELSE lv_max  )
      ).

      LOOP AT entities ASSIGNING FIELD-SYMBOL(<ls_entities>) USING KEY entity
      WHERE TravelId = <ls_group_entity>-TravelId.
        LOOP AT <ls_entities>-%target ASSIGNING FIELD-SYMBOL(<ls_booking>).
          APPEND CORRESPONDING #( <ls_booking> )  TO  mapped-zi_booking_fansi_m ASSIGNING FIELD-SYMBOL(<ls_new_map_book>).
          IF <ls_booking>-BookingId IS INITIAL.
            lv_max_booking += 10.
            <ls_new_map_book>-BookingId = lv_max_booking.
          ENDIF.
        ENDLOOP.

      ENDLOOP.
    ENDLOOP.

  ENDMETHOD.

  METHOD acceptTravel.

    MODIFY ENTITIES OF zi_travel_fansi_m IN LOCAL MODE
    ENTITY zi_travel_fansi_m
    UPDATE FIELDS ( OverallStatus )
    WITH VALUE #( FOR ls_key IN keys ( %tky = ls_key-%tky OverallStatus = 'A' ) )
    REPORTED DATA(lt_travel).

    READ ENTITIES OF zi_travel_fansi_m IN LOCAL MODE
    ENTITY zi_travel_fansi_m
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_result).

    result = VALUE #( FOR ls_result IN lt_result ( %tky = ls_result-%tky %param = ls_result ) ).

  ENDMETHOD.

  METHOD copyTravel.

    DATA: it_travel       TYPE TABLE FOR CREATE zi_travel_fansi_m,
          it_booking_cba  TYPE TABLE FOR CREATE zi_travel_fansi_m\_Booking,
          it_booksupp_cba TYPE TABLE FOR CREATE zi_booking_fansi_m\_BookingSupp.

*we need to make sure CID is already filled we have to use to create a new entity
    READ TABLE keys ASSIGNING FIELD-SYMBOL(<ls_without_cid>) WITH KEY %cid = ' '.
    ASSERT <ls_without_cid> IS NOT ASSIGNED.

*read all data from instance which we want to copy(Travel Booking Booking Supplement)
    READ ENTITIES OF zi_travel_fansi_m IN LOCAL MODE
    ENTITY zi_travel_fansi_m
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_travel_r)
    FAILED DATA(lt_failed).

    READ ENTITIES OF zi_travel_fansi_m IN LOCAL MODE
    ENTITY zi_travel_fansi_m BY \_Booking
    ALL FIELDS WITH CORRESPONDING #( lt_travel_r )
    RESULT DATA(lt_booking_r).

    READ ENTITIES OF zi_travel_fansi_m IN LOCAL MODE
    ENTITY zi_booking_fansi_m BY \_BookingSupp
    ALL FIELDS WITH CORRESPONDING #( lt_booking_r )
    RESULT DATA(lt_booksupp_r).

*loop travel table create new instance copying %cid and other data
    LOOP AT lt_travel_r ASSIGNING FIELD-SYMBOL(<ls_travel_r>).

*      APPEND INITIAL LINE TO it_travel ASSIGNING FIELD-SYMBOL(<ls_travel>).
*      <ls_travel>-%cid = keys[ KEY entity TravelId = <ls_travel_r>-TravelId ]-%cid.
*      <ls_travel>-%data = CORRESPONDING #( <ls_travel_r> EXCEPT TravelId ).

      APPEND VALUE #( %cid = keys[ KEY entity TravelId = <ls_travel_r>-TravelId ]-%cid
                      %data = CORRESPONDING #( <ls_travel_r> EXCEPT TravelId ) )
      TO it_travel ASSIGNING FIELD-SYMBOL(<ls_travel>).

*fill begin end date and status
      <ls_travel>-BeginDate = cl_abap_context_info=>get_system_date(  ).
      <ls_travel>-EndDate = cl_abap_context_info=>get_system_date(  ) + 30.
      <ls_travel>-OverallStatus = 'O'.

      APPEND VALUE #( %cid_ref = <ls_travel>-%cid )
      TO it_booking_cba ASSIGNING FIELD-SYMBOL(<it_booking>).

      LOOP AT lt_booking_r ASSIGNING FIELD-SYMBOL(<ls_booking_r>)
      USING KEY entity
      WHERE TravelId = <ls_travel_r>-TravelId.

*create new booking_n instance filling cid_ref as cid of travel
*loop through booking and copying other data except travel id and cid = cid&&bookingid(new cid for booking)
        APPEND VALUE #( %cid = <ls_travel>-%cid && <ls_booking_r>-BookingId
                      %data = CORRESPONDING #( <ls_booking_r> EXCEPT TravelId ) )
        TO <it_booking>-%target ASSIGNING FIELD-SYMBOL(<ls_booking_n>).
*set booking status field for booking
        <ls_booking_n>-BookingStatus = 'N'.
*create new bookingsub_n instance filling cid_ref as booking_cid of travel
        APPEND VALUE #( %cid_ref = <ls_booking_n>-%cid )
        TO it_booksupp_cba ASSIGNING FIELD-SYMBOL(<ls_booksupp>).

*loop through booking_supp copying other data except travel id and booking id and cid = CID&&bookingid&&bookingsuppid
        LOOP AT lt_booksupp_r ASSIGNING FIELD-SYMBOL(<ls_booksupp_r>)
        USING KEY entity
        WHERE TravelId = <ls_travel_r>-TravelId
        AND BookingId = <ls_booking_r>-BookingId.

          APPEND VALUE #(
          %cid = <ls_travel>-%cid && <ls_booking_r>-BookingId && <ls_booksupp_r>-BookingSupplementId
          %data = CORRESPONDING #( <ls_booksupp_r> EXCEPT TravelId BookingId )
          ) TO <ls_booksupp>-%target.

*set booking status field for booking

        ENDLOOP.

      ENDLOOP.

    ENDLOOP.
*creat new BO instance using modify statement
*AgencyId CustomerId BeginDate EndDate BookingFee TotalPrice CurrencyCode OverallStatus Description
*BookingId BookingDate CustomerId CarrierId ConnectionId FlightDate FlightPrice CurrencyCode BookingStatus
*BookingSupplementId SupplementId Price CurrencyCode
    MODIFY ENTITIES OF zi_travel_fansi_m IN LOCAL MODE
    ENTITY zi_travel_fansi_m
    CREATE FIELDS ( AgencyId CustomerId BeginDate EndDate BookingFee TotalPrice CurrencyCode OverallStatus Description )
    WITH it_travel
    ENTITY zi_travel_fansi_m
    CREATE BY \_Booking
    FIELDS ( BookingId BookingDate CustomerId CarrierId ConnectionId FlightDate FlightPrice CurrencyCode BookingStatus )
    WITH it_booking_cba
    ENTITY zi_booking_fansi_m
    CREATE BY \_BookingSupp
    FIELDS ( BookingSupplementId SupplementId Price CurrencyCode )
    WITH it_booksupp_cba
    MAPPED DATA(it_mapped).

    mapped-zi_travel_fansi_m = it_mapped-zi_travel_fansi_m.

  ENDMETHOD.

  METHOD recalcTotPrice.

    TYPES: BEGIN OF ty_total,
             price TYPE /dmo/total_price,
             curr  TYPE /dmo/currency_code,
           END OF ty_total.
    DATA:lt_total      TYPE TABLE OF ty_total,
         lv_conv_price TYPE ty_total-price.

    READ ENTITIES OF zi_travel_fansi_m IN LOCAL MODE
    ENTITY zi_travel_fansi_m
    FIELDS ( BookingFee CurrencyCode )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_travel).

    READ ENTITIES OF zi_travel_fansi_m IN LOCAL MODE
    ENTITY zi_travel_fansi_m BY \_Booking
    FIELDS ( FlightPrice CurrencyCode )
    WITH CORRESPONDING #( lt_travel )
    RESULT DATA(lt_ba_booking).

    READ ENTITIES OF zi_travel_fansi_m IN LOCAL MODE
    ENTITY zi_booking_fansi_m BY \_BookingSupp
    FIELDS ( Price CurrencyCode )
    WITH CORRESPONDING #( lt_ba_booking )
    RESULT DATA(lt_ba_booksupp).

    LOOP AT lt_travel ASSIGNING FIELD-SYMBOL(<ls_travel>).
      lt_total = VALUE #( ( price = <ls_travel>-BookingFee curr = <ls_travel>-CurrencyCode ) ).
      LOOP AT lt_ba_booking ASSIGNING FIELD-SYMBOL(<ls_booking>)
      USING KEY entity WHERE TravelId = <ls_travel>-TravelId AND CurrencyCode IS NOT INITIAL.
        lt_total = VALUE #( BASE lt_total ( price = <ls_booking>-FlightPrice curr = <ls_booking>-CurrencyCode ) ).
        LOOP AT lt_ba_booksupp ASSIGNING FIELD-SYMBOL(<ls_booksuppl>)
      USING KEY entity WHERE TravelId = <ls_booking>-TravelId
      AND BookingId = <ls_booking>-BookingId AND CurrencyCode IS NOT INITIAL.
          lt_total = VALUE #( BASE lt_total ( price = <ls_booksuppl>-Price curr = <ls_booksuppl>-CurrencyCode ) ).
        ENDLOOP.
      ENDLOOP.

      LOOP AT lt_total ASSIGNING FIELD-SYMBOL(<ls_total>).
        IF <ls_total>-curr = <ls_travel>-CurrencyCode.
          lv_conv_price = <ls_total>-price.
        ELSE.
          /dmo/cl_flight_amdp=>convert_currency(
            EXPORTING
              iv_amount               = <ls_total>-price
              iv_currency_code_source = <ls_total>-curr
              iv_currency_code_target = <ls_travel>-CurrencyCode
              iv_exchange_rate_date   = cl_abap_context_info=>get_system_date(  )
            IMPORTING
              ev_amount               = lv_conv_price
          ).
        ENDIF.
        <ls_travel>-TotalPrice = <ls_travel>-TotalPrice + lv_conv_price.
      ENDLOOP.

    ENDLOOP.

    MODIFY ENTITIES OF zi_travel_fansi_m IN LOCAL MODE
    ENTITY zi_travel_fansi_m
    UPDATE FIELDS ( TotalPrice )
    WITH CORRESPONDING #( lt_travel ).

  ENDMETHOD.

  METHOD rejectTravel.

    MODIFY ENTITIES OF zi_travel_fansi_m IN LOCAL MODE
ENTITY zi_travel_fansi_m
UPDATE FIELDS ( OverallStatus )
WITH VALUE #( FOR ls_key IN keys ( %tky = ls_key-%tky OverallStatus = 'X' ) )
REPORTED DATA(lt_travel).

    READ ENTITIES OF zi_travel_fansi_m IN LOCAL MODE
    ENTITY zi_travel_fansi_m
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_result).

    result = VALUE #( FOR ls_result IN lt_result ( %tky = ls_result-%tky %param = ls_result ) ).

  ENDMETHOD.

  METHOD get_instance_features.

    READ ENTITIES OF zi_travel_fansi_m IN LOCAL MODE
    ENTITY zi_travel_fansi_m
    FIELDS ( TravelId OverallStatus )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_travel).

    result = VALUE #( FOR ls_travel IN lt_travel
    ( %tky = ls_travel-%tky
      %features-%action-acceptTravel = COND #( WHEN ls_travel-OverallStatus = 'A'
                                               THEN if_abap_behv=>fc-o-disabled
                                               ELSE if_abap_behv=>fc-o-enabled )
      %features-%action-rejectTravel = COND #( WHEN ls_travel-OverallStatus = 'X'
                                               THEN if_abap_behv=>fc-o-disabled
                                               ELSE if_abap_behv=>fc-o-enabled )
      %features-%assoc-_Booking = COND #( WHEN ls_travel-OverallStatus = 'X'
                                               THEN if_abap_behv=>fc-o-disabled
                                               ELSE if_abap_behv=>fc-o-enabled )
                                               ) ).

  ENDMETHOD.

  METHOD validateCustomer.

    READ ENTITY IN LOCAL MODE zi_travel_fansi_m
    FIELDS ( CustomerId )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_travel).

    DATA:lt_cust TYPE SORTED TABLE OF /dmo/customer WITH UNIQUE KEY customer_id.

    lt_cust =  CORRESPONDING #( lt_travel DISCARDING DUPLICATES MAPPING customer_id = CustomerId ).
    DELETE lt_cust WHERE customer_id IS INITIAL.
    IF lines( lt_cust ) > 0.
      SELECT
      FROM /dmo/customer
      FIELDS customer_id
      FOR ALL ENTRIES IN @lt_cust
      WHERE customer_id = @lt_cust-customer_id
      INTO TABLE @DATA(lt_cust_db).
      IF sy-subrc IS INITIAL.
      ENDIF.
    ENDIF.


    LOOP AT lt_travel ASSIGNING FIELD-SYMBOL(<ls_travel>).
      IF ( <ls_travel>-CustomerId IS INITIAL
        OR NOT line_exists( lt_cust_db[ customer_id = <ls_travel>-CustomerId ] ) ).
        APPEND VALUE #( %tky = <ls_travel>-%tky )
        TO failed-zi_travel_fansi_m.
        APPEND VALUE #( %tky = <ls_travel>-%tky
          %msg = NEW /dmo/cm_flight_messages(
              textid                = /dmo/cm_flight_messages=>customer_unkown
              customer_id           = <ls_travel>-CustomerId
              severity              = if_abap_behv_message=>severity-error )
          %element-CustomerId = if_abap_behv=>mk-on
  ) TO reported-zi_travel_fansi_m.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD validateBookingFee.
  ENDMETHOD.

  METHOD validateCurrencyCode.
  ENDMETHOD.

  METHOD validateDates.
    READ ENTITIES OF zi_travel_fansi_m IN LOCAL MODE
    ENTITY zi_travel_fansi_m
    FIELDS ( BeginDate EndDate )
    WITH CORRESPONDING #( keys )
    RESULT DATA(travels).

    LOOP AT travels INTO DATA(travel).

      IF travel-Enddate < travel-BeginDate."end_date before begin_date

        APPEND VALUE #( %tky = travel-%tky ) TO failed-zi_travel_fansi_m.
        APPEND VALUE #( %tky = travel-%tky
          %msg = NEW /dmo/cm_flight_messages(
              textid                = /dmo/cm_flight_messages=>begin_date_bef_end_date
              travel_id           = travel-TravelId
              begin_date = travel-BeginDate
              end_date = travel-Enddate
              severity              = if_abap_behv_message=>severity-error )
          %element-BeginDate = if_abap_behv=>mk-on
          %element-EndDate = if_abap_behv=>mk-on
  ) TO reported-zi_travel_fansi_m.
      ELSEIF travel-BeginDate < cl_abap_context_info=>get_system_date(  ). "begin date before sys date

        APPEND VALUE #( %tky = travel-%tky ) TO failed-zi_travel_fansi_m.
        APPEND VALUE #( %tky = travel-%tky
          %msg = NEW /dmo/cm_flight_messages(
              textid                = /dmo/cm_flight_messages=>begin_date_on_or_bef_sysdate
              begin_date = travel-BeginDate
              severity              = if_abap_behv_message=>severity-error )
          %element-BeginDate = if_abap_behv=>mk-on
          %element-EndDate = if_abap_behv=>mk-on
  ) TO reported-zi_travel_fansi_m.

      ENDIF.

    ENDLOOP.
  ENDMETHOD.

  METHOD validateStatus.

    READ ENTITIES OF zi_travel_fansi_m IN LOCAL MODE
    ENTITY zi_travel_fansi_m
    FIELDS ( BeginDate EndDate )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_travels).

    LOOP AT lt_travels INTO DATA(ls_travel).
      CASE ls_travel-OverallStatus.
        WHEN 'O'." Open
        WHEN 'X'." Cancelled
        WHEN 'A'."    Accepted
        WHEN OTHERS.

          APPEND VALUE #( %tky = ls_travel-%tky ) TO failed-zi_travel_fansi_m.
          APPEND VALUE #( %tky = ls_travel-%tky
            %msg = NEW /dmo/cm_flight_messages(
                textid                = /dmo/cm_flight_messages=>status_invalid
                status = ls_travel-OverallStatus
                severity              = if_abap_behv_message=>severity-error )
            %element-OverallStatus = if_abap_behv=>mk-on
    )   TO reported-zi_travel_fansi_m.
      ENDCASE.
    ENDLOOP.

  ENDMETHOD.

  METHOD calculateTotalPrice.

    MODIFY ENTITIES OF zi_travel_fansi_m IN LOCAL MODE
     ENTITY zi_travel_fansi_m
     EXECUTE recalcTotPrice
     FROM CORRESPONDING #( keys ).

  ENDMETHOD.

ENDCLASS.
