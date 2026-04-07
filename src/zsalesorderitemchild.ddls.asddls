@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'SalesOrderItem'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZSALESORDERITEMChild as select from I_SalesDocumentItem
{
  key SalesDocument                  as SalesOrder,
    key SalesDocumentItem               as ItemNumber,
    Material,
    Plant,
    StorageLocation,
    TransactionCurrency
}


