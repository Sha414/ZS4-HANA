@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Order Header with Items'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZSALESORDERHEADER_MODIFY 
  as select from I_SalesDocument as Header
association [1..*] to ZSALESORDERITEMChild as _Items 
    on Header.SalesDocument = _Items.SalesOrder
{
    
    @UI.lineItem: [{ position: 10  }]
     key Header.SalesDocument         as SalesOrder,
        Header.SalesDocumentType,
        Header.SalesOrganization,
        Header.DistributionChannel,
        Header.OrganizationDivision,
        Header.CreatedByUser,
        Header.CreationDate,
        Header.TransactionCurrency,
        _Items  
}

