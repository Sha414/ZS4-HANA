@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection view for customer table'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZP_CUSROMER_TABLE 
provider contract transactional_query
as projection on ZRCustom_table_CDS


{
    key Salesorder,
    SalesorderItem,
    Material,
    SalesUnit,
    Currency,
    SalesOrg,
    DistrChannel
}
