@AbapCatalog.sqlViewName: 'ZSALES_HDR_ITEM'
@EndUserText.label: 'Sales Document Header and Item Details'
define view Z_SALES_HDR_ITEM as 
select from I_SalesDocument as SalesHeader
inner join I_SalesDocumentItem as SalesItem
    on SalesHeader.SalesDocument = SalesItem.SalesDocument
{
    // Key Fields
    key SalesHeader.SalesDocument,           // Sales Order Number
    key SalesItem.SalesDocumentItem,          // Sales Order Item Number

    // Header Fields
    SalesHeader.SalesDocumentType,            // Sales Document Type
    SalesHeader.SalesOrganization,            // Sales Organization
    SalesHeader.DistributionChannel,          // Distribution Channel
    SalesHeader.OrganizationDivision,         // Division
    SalesHeader.SalesGroup,                    // Sales Group
    SalesHeader.SoldToParty,                   // Sold-To Party
    SalesHeader.PurchaseOrderByCustomer,       // Customer PO Number
    SalesHeader.CreationDate,                  // Creation Date
    SalesHeader.CreatedByUser,                 // Created By User
    SalesHeader.TotalNetAmount,                // Total Net Amount
    SalesHeader.TransactionCurrency,           // Currency
    SalesHeader.OverallSDProcessStatus,        // Overall Status

    // Item Fields
    SalesItem.Material,                        // Material Number
    SalesItem.Plant,                           // Plant
    SalesItem.StorageLocation,                 // Storage Location
    SalesItem.RequestedQuantity,               // Requested Quantity
    SalesItem.NetAmount,                        // Item Net Amount
    SalesItem.ItemGrossWeight                   // Gross Weight
}
