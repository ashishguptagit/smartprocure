@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase Requisition Item'
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
define view entity ZI_SP_PR_ITEM 
    as select from zsp_pr_item
    association to parent ZI_SP_PR_HDR as _PurchaseRequisition
    on $projection.purchase_req_uuid = _PurchaseRequisition.purchase_req_uuid
{
    key purchase_req_item_uuid,
    purchase_req_uuid,
    item_no,
     
    @Search.defaultSearchElement: true
    @Search.fuzzinessThreshold: 0.7
    material_description,
    
    @Semantics.quantity.unitOfMeasure: 'unit_of_measure'
    quantity,
    unit_of_measure,
    
    @Semantics.amount.currencyCode: 'currency'
    estimated_price,
    currency,
    
    delivery_date,
    
    plant,
    storage_location,
    
    purchasing_group,
    cost_center,
    
    item_remarks,
    
    created_by,
    created_at,
    last_changed_by,
    last_changed_at,
    local_last_changed_at,
    
    _PurchaseRequisition
}
