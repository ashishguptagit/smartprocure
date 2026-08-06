managed implementation in class zbp_i_sp_pr_hdr unique;
strict ( 2 );

define behavior for ZI_SP_PR_HDR alias PurchaseRequisition
persistent table zsp_pr_hdr
lock master
authorization master ( instance )
etag master local_last_changed_at
{
  create ( authorization : global );
  update;
  delete;

  field ( readonly, numbering : managed ) purchase_req_uuid;

  field ( readonly ) purchase_req_no,
                     created_by,
                     created_at,
                     last_changed_by,
                     last_changed_at,
                     local_last_changed_at;

  association _Item { create; }
}

define behavior for ZI_SP_PR_ITEM alias PurchaseRequisitionItem
persistent table zsp_pr_item
lock dependent by _PurchaseRequisition
authorization dependent by _PurchaseRequisition
etag master local_last_changed_at
{
  update;
  delete;

  field ( readonly, numbering : managed ) purchase_req_item_uuid;

  field ( readonly ) created_by,
                     created_at,
                     last_changed_by,
                     last_changed_at,
                     local_last_changed_at;

  field ( readonly:update ) purchase_req_uuid;

  association _PurchaseRequisition;
}