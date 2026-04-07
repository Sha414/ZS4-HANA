@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'SALES ORDER HEADER'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZSALESORDERHEADER_ROOT as select from I_SalesDocument
{
   key SalesDocument                  as SalesOrder,
    SalesDocumentType,
    SalesOrganization,
    DistributionChannel,
    OrganizationDivision,
    CreatedByUser,
    CreationDate,
    TransactionCurrency  
}



   

