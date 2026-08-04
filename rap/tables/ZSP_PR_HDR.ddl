@EndUserText.label : 'Purchase Requisition'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #RESTRICTED
define table zsp_pr_hdr {

  key client            : abap.clnt not null;
  key purchase_req_uuid : abap.raw(16) not null;
  purchase_req_no       : abap.char(10);
  description           : abap.char(255);
  requested_by          : abap.char(12);
  department            : abap.char(40);
  total_amount          : abap.dec(15,2);
  currency              : abap.cuky;
  status                : abap.char(20);
  required_date         : abap.dats;
  created_by            : abap.char(12);
  created_at            : abap.utclong;
  last_changed_by       : abap.char(12);
  last_changed_at       : abap.utclong;
  local_last_changed_at : abap.utclong;

}