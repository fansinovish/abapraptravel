CLASS zcl_travel_data_generator DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES: if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_TRAVEL_DATA_GENERATOR IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    out->write( '--> Delete Booking Supplement Data.' ).
    DELETE FROM zbooksupp_fans_m.
    COMMIT WORK.
    SELECT * FROM /dmo/booksuppl_m INTO TABLE @DATA(lt_data).
    DATA wa TYPE zbooksupp_fans_m.
    LOOP AT lt_data ASSIGNING FIELD-SYMBOL(<fs>).
      MOVE-CORRESPONDING <fs> TO wa.
      INSERT zbooksupp_fans_m FROM @wa.
    ENDLOOP.
    COMMIT WORK.
    out->write( '--> Booking Supplement Data Inserted.' ).

    out->write( '--> Delete Booking Data.' ).
    DELETE FROM zbooking_fansi_m.
    COMMIT WORK.
    DATA wa1 TYPE zbooking_fansi_m.
    SELECT * FROM /dmo/booking_m INTO TABLE @DATA(lt_data1).
    LOOP AT lt_data1 ASSIGNING FIELD-SYMBOL(<fs1>).
      MOVE-CORRESPONDING <fs1> TO wa1.
      INSERT zbooking_fansi_m FROM @wa1.
    ENDLOOP.
    COMMIT WORK.
    out->write( '--> Booking Data Inserted.' ).

    out->write( '--> Delete Travel Data.' ).
    DELETE FROM ztravel_fansi_m.
    COMMIT WORK.
    SELECT * FROM /dmo/travel_m INTO TABLE @DATA(lt_data2).
    DATA wa2 TYPE ztravel_fansi_m.
    LOOP AT lt_data2 ASSIGNING FIELD-SYMBOL(<fs2>).
      MOVE-CORRESPONDING <fs2> TO wa2.
      INSERT ztravel_fansi_m FROM @wa2.
    ENDLOOP.
    COMMIT WORK.
    out->write( '--> Travel Data Inserted.' ).

  ENDMETHOD.
ENDCLASS.
