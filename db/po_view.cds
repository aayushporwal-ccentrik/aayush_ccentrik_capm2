namespace com.project.po;

using { com.project.po.transaction as tx } from './ZZ_PO_AP_0404';

context views {

    // View over PurchaseOrder with business-friendly aliases
    define view PurchaseOrderView as select from tx.PurchaseOrder {
 key ID              as ![PurchaseOrderUUID],
        EBELN               as ![PurchaseOrderNumber],
        BUKRS               as ![CompanyCode],
        BSART               as ![DocumentType],
        LIFNR               as ![VendorNumber],
        AEDAT               as ![DocumentDate],
        ZTERM               as ![PaymentTerms],
        totalAmount         as ![TotalAmount],
        currency            as ![Currency],
        STATU               as ![Status],
        createdAt           as ![CreatedAt],
        createdBy           as ![CreatedBy],
        modifiedAt          as ![LastModifiedAt],
        modifiedBy          as ![LastModifiedBy],
        items : Composition of many PurchaseOrderItemView on items.PurchaseOrder =  $projection.PurchaseOrderUUID 
    };

    // View over PurchaseOrderItem with business-friendly aliases
    define view PurchaseOrderItemView as select from tx.PurchaseOrderItem {
        key up_.ID          as ![PurchaseOrder], 
        key EBELP           as ![ItemNumber],
        MATNR               as ![MaterialNumber],
        MATKL               as ![MaterialGroup],
        WERKS               as ![Plant],
        LGORT               as ![StorageLocation],
        MENGE               as ![Quantity],
        MEINS               as ![UnitOfMeasure],
        NETPR               as ![NetPrice],
        PEINH               as ![PriceUnit],
        createdAt           as ![CreatedAt],
        createdBy           as ![CreatedBy],
        modifiedAt          as ![LastModifiedAt],
        modifiedBy          as ![LastModifiedBy]
    };
}