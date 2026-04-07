namespace com.project.po;

using { managed } from '@sap/cds/common';

context transaction {

    entity PurchaseOrder : managed {
        key ID        : UUID;
        EBELN         : String(10);   // business key — not CDS key
        BUKRS         : String(4);
        BSART         : String(4);
        LIFNR         : String(10);
        AEDAT         : Date;
        ZTERM         : String(4);
        totalAmount   : Decimal(13,2);
        currency      : String(3);
        STATU         : String(20) default 'DRAFT';
        items         : Composition of many PurchaseOrderItem on items.up_ = $self;
    }

    entity PurchaseOrderItem : managed {
        key up_   : Association to PurchaseOrder;  // FK: up__ID
        key EBELP : Integer;
        MATNR     : String(40);
        MATKL     : String(9);
        WERKS     : String(4);
        LGORT     : String(4);
        MENGE     : Decimal(13,3);
        MEINS     : String(3);
        NETPR     : Decimal(13,2);
        PEINH     : Integer;
    }

    entity NumberRanges {
        key type         : String(20);
            currentValue : Integer default 0;
    }
}