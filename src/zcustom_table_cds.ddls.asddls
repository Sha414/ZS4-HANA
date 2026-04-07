@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Custom Table'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZCustom_table_CDS as select from zcustom_table
{
    key salesorder as Salesorder,
    salesorder_item as SalesorderItem,
    material as Material,
    sales_unit as SalesUnit,
    currency as Currency,
    sales_org as SalesOrg,
    distr_channel as DistrChannel
}
