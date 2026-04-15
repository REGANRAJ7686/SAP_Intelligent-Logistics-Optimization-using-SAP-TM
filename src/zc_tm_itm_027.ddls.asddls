@EndUserText.label: 'Projection View for Items 22CS027'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Search.searchable: true

@UI: {
  headerInfo: { typeName: 'Order Item',
                typeNamePlural: 'Order Items',
                title: { type: #STANDARD, value: 'ProductName' } } }
                
define view entity ZC_TM_ITM_027
  as projection on ZI_TM_ITM_027
{
  @UI.facet: [ 
    { id: 'ItemData', purpose: #STANDARD, type: #IDENTIFICATION_REFERENCE, label: 'Item Details', position: 10 } 
  ]

  @UI.hidden: true
  key ItemId,

  @UI.hidden: true
  OrderId,

  @Search.defaultSearchElement: true
  @UI: { lineItem:       [ { position: 10, label: 'Product Name' } ],
         identification: [ { position: 10, label: 'Product Name' } ] }
  ProductName,

  @Semantics.quantity.unitOfMeasure: 'QuantityUnit'
  @UI: { lineItem:       [ { position: 20, label: 'Quantity' } ],
         identification: [ { position: 20, label: 'Quantity' } ] }
  Quantity,
  QuantityUnit,

  @UI.hidden: true
  LocalCreatedBy,
  @UI.hidden: true
  LocalCreatedAt,
  @UI.hidden: true
  LocalLastChangedBy,
  @UI.hidden: true
  LocalLastChangedAt,

  _Order : redirected to parent ZC_TM_ORD_027
}
