using { vendor.saas as db } from '../db/schema';

service VendorService {

  entity Shops      as projection on db.Shop;
  entity Products   as projection on db.Product;
  entity Customers  as projection on db.Customer;
  entity Orders     as projection on db.Order;
  entity Inventory  as projection on db.Inventory;
  entity Payments   as projection on db.Payment;

}