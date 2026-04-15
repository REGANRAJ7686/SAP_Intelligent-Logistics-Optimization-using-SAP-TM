@EndUserText.label: 'Projection View for Order 22CS027'
@Metadata.allowExtensions: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Search.searchable: true

@UI: {
  headerInfo: { typeName: 'Logistics Order',
                typeNamePlural: 'Logistics Orders',
                title: { type: #STANDARD, value: 'OrderId' } } }
                
define root view entity ZC_TM_ORD_027
  provider contract transactional_query
  as projection on ZI_TM_ORD_027
{
  @UI.facet: [
    { id: 'OrderData', purpose: #STANDARD, type: #IDENTIFICATION_REFERENCE, label: 'Order Details', position: 10 },
    { id: 'Items', purpose: #STANDARD, type: #LINEITEM_REFERENCE, label: 'Order Items', position: 20, targetElement: '_Items' }
  ]

  @UI: { lineItem:       [ { position: 10, label: 'Order ID' } ],
         identification: [ { position: 10, label: 'Order ID' } ] }
  key OrderId,

  @Search.defaultSearchElement: true
  @UI: { lineItem:       [ { position: 20, label: 'Description' } ],
         identification: [ { position: 20, label: 'Description' } ] }
  OrderDesc,

  @UI: { lineItem:       [ { position: 30, label: 'Source' } ],
         identification: [ { position: 30, label: 'Source Location' } ] }
  SourceLocation,

  @UI: { lineItem:       [ { position: 40, label: 'Destination' } ],
         identification: [ { position: 40, label: 'Destination Location' } ] }
  DestLocation,

  @UI: { lineItem:       [ { position: 50, label: 'Weight' } ],
         identification: [ { position: 50, label: 'Cargo Weight' } ] }
  @Semantics.quantity.unitOfMeasure: 'WeightUnit'
  CargoWeight,
  WeightUnit,

  @UI: { lineItem:       [ { position: 60, label: 'Status' } ],
         identification: [ { position: 60, label: 'Order Status' } ] }
  Status,

  /* Admin Data - Hidden from UI to keep it clean */
  @UI.hidden: true
  CreatedBy,
  @UI.hidden: true
  CreatedAt,
  @UI.hidden: true
  LastChangedBy,
  @UI.hidden: true
  LastChangedAt,

  _Items : redirected to composition child ZC_TM_ITM_027
}
