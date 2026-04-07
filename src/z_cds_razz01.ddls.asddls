@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'DESCRIPTION'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity z_cds_razz01 as select from I_SalesDocument as salesheader
association [1..*] to I_SalesDocumentItem as _salesitem on $projection.SalesDocument 
= _salesitem.SalesDocument

{ key SalesDocument ,
_salesitem
    
}
