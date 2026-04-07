@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'RAP'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZRAP as select from zcustom_table
{
    key salesorder as Salesorder,
    salesorder_item as SalesorderItem,
    material as Material,
    sales_unit as SalesUnit,
    currency as Currency,
    sales_org as SalesOrg,
    distr_channel as DistrChannel
}
