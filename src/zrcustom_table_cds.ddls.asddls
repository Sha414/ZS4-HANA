@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Root entity for customer table'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZRCustom_table_CDS as select from ZCustom_table_CDS
{
    key Salesorder,
    SalesorderItem,
    Material,
    SalesUnit,
    Currency,
    SalesOrg,
    DistrChannel
}
