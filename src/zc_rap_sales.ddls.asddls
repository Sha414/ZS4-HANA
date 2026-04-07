@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection view'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity ZC_RAP_Sales as projection on ZRAP_SALES 
{
    key SalesDocument,
    SDDocumentCategory,
    SalesDocumentType,
    SalesDocumentProcessingType,
    CreatedByUser,
    LastChangedByUser,
    CreationDate
}
