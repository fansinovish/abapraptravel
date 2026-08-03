@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Approver Projection Booking'
@Metadata.ignorePropagatedAnnotations: true
@UI.headerInfo: {
    typeName: 'Booking',
    typeNamePlural: 'Bookings',

    title: {
        type: #STANDARD,
        label: 'Booking',
        value: 'BookingId'
    }
}
define view entity ZC_BOOKING_APPROVER_FANSI_M
  as projection on ZI_BOOKING_FANSI_M
{
      @UI.facet: [
      {
          id: 'Booking',
          purpose: #STANDARD,
          position:10 ,
          label: 'Booking',
          type:#IDENTIFICATION_REFERENCE
      },
        {
          id: 'BookingSuppl',
          purpose: #STANDARD,
          position:20 ,
          label: 'Booking Supplement',
          type:#LINEITEM_REFERENCE,
          targetElement: '_BookingSupp'
      }
      ]
      @Search.defaultSearchElement: true
  key TravelId,
      @UI.lineItem: [{ position : 20 }]
      @UI.identification: [{ position: 20 }]
      @Search.defaultSearchElement: true
  key BookingId,
      @UI.lineItem: [{ position : 30 }]
      @UI.identification: [{ position: 30 }]
      BookingDate,
      @UI.lineItem: [{ position : 40 }]
      @UI.identification: [{ position: 40 }]
      @UI.selectionField: [{ position: 10 }]
      @Search.defaultSearchElement: true
      @ObjectModel.text.element: [ 'CustomerName' ]
      CustomerId,
      _Customer.LastName         as CustomerName,
      @UI.lineItem: [{ position : 50, importance: #HIGH }]
      @UI.identification: [{ position: 50 }]
      @ObjectModel.text.element: [ 'CarrierName' ]
      CarrierId,
      _Carrier.Name              as CarrierName,
      @UI.lineItem: [{ position : 60, importance: #HIGH }]
      @UI.identification: [{ position: 60 }]
      ConnectionId,
      @UI.lineItem: [{ position : 70, importance: #HIGH }]
      @UI.identification: [{ position: 70 }]
      FlightDate,
      @UI.lineItem: [{ position : 80, importance: #HIGH }]
      @UI.identification: [{ position: 80 }]
      @Semantics.amount.currencyCode: 'CurrencyCode'
      FlightPrice,
      CurrencyCode,
      @UI.lineItem: [{ position : 90,importance: #HIGH,label: 'Status' }]
      @UI.identification: [{ position: 90,label: 'Status' }]
      @UI.textArrangement: #TEXT_ONLY
      @Consumption.valueHelpDefinition: [{ entity: {
                                         name: '/DMO/I_Booking_Status_VH',
                                         element: 'BookingStatus'
                                     } }]
      @ObjectModel.text.element: [ 'BookingStatusText' ]
      BookingStatus,
      _Booking_Status._Text.Text as BookingStatusText : localized,
      @UI.hidden: true
      LastChangedAt,
      /* Associations */
      _BookingSupp,
      _Booking_Status,
      _Carrier,
      _Connection,
      _Customer,
      _Travel : redirected to parent ZC_TRAVEL_APPROVER_FANSI_M
}
