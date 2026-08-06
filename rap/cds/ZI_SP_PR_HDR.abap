@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase Requisition'
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
define root view entity ZI_SP_PR_HDR 
    as select from zsp_pr_hdr
    composition [0..*] of ZI_SP_PR_ITEM as _Item
{
   key purchase_req_uuid,
   
    @Search.defaultSearchElement: true
    @Search.fuzzinessThreshold: 0.8
    purchase_req_no,
    
    @Search.defaultSearchElement: true
    @Search.fuzzinessThreshold: 0.7
    description,
    requested_by,
    department,
    
    @Semantics.amount.currencyCode: 'currency'
    total_amount,
    
    currency,
    status,
    required_date,
    
    created_by,
    created_at,
    last_changed_by,
    last_changed_at,
    local_last_changed_at,
    
    _Item
   
}
