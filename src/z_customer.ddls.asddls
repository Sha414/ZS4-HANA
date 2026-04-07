@AbapCatalog.sqlViewName: 'Z_CUSTOMER'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Customer Data'
//@OData.publish: true
define view ZCDS_CUSTOMER as select from I_Customer { 

 @UI.lineItem: [{ position: 10  }]
  
    @Search.defaultSearchElement : true    
    @Search.fuzzinessThreshold : 0.8   
    key Customer ,
    @Search.defaultSearchElement : true    
    @Search.fuzzinessThreshold : 0.8  
        CustomerName ,
    @Search.defaultSearchElement : true    
    @Search.fuzzinessThreshold : 0.8  
        CustomerAccountGroup ,
    @Search.defaultSearchElement : true    
    @Search.fuzzinessThreshold : 0.8  
        StreetName ,
    @Search.defaultSearchElement : true    
    @Search.fuzzinessThreshold : 0.8  
        CityName ,
    @Search.defaultSearchElement : true    
    @Search.fuzzinessThreshold : 0.8  
        Region ,
    @Search.defaultSearchElement : true    
    @Search.fuzzinessThreshold : 0.8  
        PostalCode 
}
