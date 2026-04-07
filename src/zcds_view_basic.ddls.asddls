@AbapCatalog.sqlViewName: 'ZCDS_VIEW2'
@EndUserText.label: 'First CDS view'
@AbapCatalog.preserveKey:false
@AbapCatalog.buffering.status: #SWITCHED_OFF
@AbapCatalog.buffering.type: #NONE
@AbapCatalog.buffering.numberOfKeyFields: 000


   define view ZCDS_VIEW
     as   select from I_SalesDocument
          { 
            key SalesDocument as Salesorder_no,
                SoldToParty as customer 
          };
        

 
 
    
    
 
 
 
 
        

