@AbapCatalog.sqlViewName: 'ZSALESOVERVIEW'
@EndUserText.label: 'Sales Overview Report CDS View'
@Analytics.dataCategory: #CUBE
define view ZSalesOverview1
  with parameters
    p_start_date: abap.dats,
    p_end_date: abap.dats
  as select from I_SalesDocument
    inner join I_SalesDocumentItem on I_SalesDocument.SalesDocument = I_SalesDocumentItem.SalesDocument
    inner join I_Customer on I_SalesDocument.SoldToParty  = I_Customer.Customer
    inner join I_Product on I_SalesDocumentItem.Material = I_Product.Product
{
  key I_SalesDocument.SalesDocument       as SalesOrder,
  I_SalesDocument.CreationDate            as OrderDate,
  I_Customer.CustomerName                 as CustomerName,
  I_Product.ProductCategory               as ProductCategory,
  sum(I_SalesDocumentItem.NetAmount)      as TotalSalesAmount,
  sum(I_SalesDocumentItem.OrderQuantity)  as TotalQuantity

}
where
  I_SalesDocument.CreationDate between $parameters.p_start_date and $parameters.p_end_date
group by
  I_SalesDocument.SalesDocument,
  I_SalesDocument.CreationDate,
  I_Customer.CustomerName ,
  I_Product.ProductCategory 
