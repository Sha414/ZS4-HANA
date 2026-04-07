@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'RAP FOR Sales'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity ZCUSTOM_RAP as select from zcustom_table
{
  key salesorder,
  key salesorder_item,
  material,
  sales_unit,
  currency,
  sales_org,
  distr_channel
    
}


