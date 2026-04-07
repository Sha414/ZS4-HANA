@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'RAP FOR Sales'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}

define root view entity ZRAP_SALES as select from I_SalesDocument
{
key SalesDocument,
    SDDocumentCategory,
    SalesDocumentType,
    SalesDocumentProcessingType,
    CreatedByUser,
    LastChangedByUser,
    CreationDate     
}
