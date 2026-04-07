@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS VIEWS'
@Search.searchable: true 
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}

define view entity ZPO_MATL_SALES as select from I_SalesDocument as SalesDoc
association [1..*] to I_SalesDocumentItem as _SalesItem on SalesDoc.SalesDocument = _SalesItem.SalesDocument

{
  
  @UI.lineItem: [{ position: 10  }]
  
  @Search.defaultSearchElement : true    
    @Search.fuzzinessThreshold : 0.8        
    @Search.ranking : #HIGH                 
  key SalesDoc.SalesDocument as SalesDocumentNo,
  
  
   @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.7
  key SalesDoc.SalesDocumentType as SalesType ,
  
  @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.7
  key _SalesItem.Material as MaterialNo ,
  
  
 @UI.lineItem: [{ position: 10  }]
  key SalesDoc.SalesDocument,
  key _SalesItem.SalesDocumentItem,
  
    SalesDoc.SalesDocumentType,
    SalesDoc.SalesOrganization,
    SalesDoc.DistributionChannel,
    SalesDoc.SalesGroup,
    SalesDoc.SalesOffice,
    SalesDoc.SoldToParty,
    SalesDoc.SalesDocumentDate,
    SalesDoc.SalesDistrict,
    @Semantics.amount.currencyCode: 'TransactionCurrency'
    SalesDoc.TotalNetAmount, 
     @Semantics.amount.currencyCode: 'TransactionCurrency'
    SalesDoc.ReleasedCreditAmount,
    @Aggregation.referenceElement: ['TransactionCurrency']
    SalesDoc.TransactionCurrency,

    _SalesItem.Material,
    _SalesItem.Plant,
    _SalesItem.StorageLocation,
    _SalesItem.BillingDocumentDate,
    @Semantics.quantity.unitOfMeasure:'OrderQuantityUnit'
    _SalesItem.OrderQuantity,
    @Semantics.amount.currencyCode: 'TransactionCurrency'
    _SalesItem.NetAmount,
     @Semantics.quantity.unitOfMeasure:'OrderQuantityUnit'
    _SalesItem.ItemGrossWeight,
     @Semantics.quantity.unitOfMeasure:'OrderQuantityUnit' 
    _SalesItem.ItemNetWeight,
    _SalesItem.HigherLevelItem,
    _SalesItem.OrderQuantityUnit  ,
    _SalesItem
    
    
}


