@EndUserText.label : 'Purchase Requisition Item'
@AbapCatalog.enhancement.category : #NOT_EXTENSIBLE
@AbapCatalog.tableCategory : #TRANSPARENT
@AbapCatalog.deliveryClass : #A
@AbapCatalog.dataMaintenance : #RESTRICTED
define table zsp_pr_item {

  key client                 : abap.clnt not null;
  key purchase_req_item_uuid : abap.raw(16) not null;
  purchase_req_uuid          : abap.raw(16) not null;
  item_no                    : abap.numc(4);
  material_description       : abap.char(255);
  quantity                   : abap.dec(13,3);
  unit_of_measure            : abap.unit(3);
  estimated_price            : abap.dec(15,2);
  currency                   : abap.cuky;
  delivery_date              : abap.dats;
  plant                      : abap.char(4);
  storage_location           : abap.char(4);
  purchasing_group           : abap.char(3);
  cost_center                : abap.char(10);
  item_remarks               : abap.char(255);
  created_by                 : abap.char(12);
  created_at                 : abap.utclong;
  last_changed_by            : abap.char(12);
  last_changed_at            : abap.utclong;
  local_last_changed_at      : abap.utclong;

}