@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Logistics Order 22CS027'
define root view entity ZI_TM_ORD_027
  as select from ztm_ord_027
  composition [0..*] of ZI_TM_ITM_027 as _Items
{
  key order_id as OrderId,
  order_desc as OrderDesc,
  source_location as SourceLocation,
  dest_location as DestLocation,
  
  @Semantics.quantity.unitOfMeasure: 'WeightUnit'
  cargo_weight as CargoWeight,
  weight_unit as WeightUnit,
  status as Status,
  
  @Semantics.user.createdBy: true
  created_by as CreatedBy,
  @Semantics.systemDateTime.createdAt: true
  created_at as CreatedAt,
  @Semantics.user.localInstanceLastChangedBy: true
  last_changed_by as LastChangedBy,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  last_changed_at as LastChangedAt,
  
  _Items // Make association public
}
