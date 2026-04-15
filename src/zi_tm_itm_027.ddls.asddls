@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Order Items 22CS027'
define view entity ZI_TM_ITM_027
  as select from ztm_itm_027
  association to parent ZI_TM_ORD_027 as _Order on $projection.OrderId = _Order.OrderId
{
  key item_id as ItemId,
  order_id as OrderId,
  product_name as ProductName,
  
  @Semantics.quantity.unitOfMeasure: 'QuantityUnit'
  quantity as Quantity,
  quantity_unit as QuantityUnit,
  
  @Semantics.user.createdBy: true
  local_created_by as LocalCreatedBy,
  @Semantics.systemDateTime.createdAt: true
  local_created_at as LocalCreatedAt,
  @Semantics.user.localInstanceLastChangedBy: true
  local_last_changed_by as LocalLastChangedBy,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt,
  
  _Order // Make association public
}
