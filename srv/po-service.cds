using { com.project.po as po } from '../db/po_view.cds';

service POV2Service @(path: '/po-v2') {


    entity PurchaseOrders as projection on po.views.PurchaseOrderView;
    
    entity PurchaseOrderItems as projection on po.views.PurchaseOrderItemView;
}