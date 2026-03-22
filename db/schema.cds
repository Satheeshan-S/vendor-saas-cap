namespace vendor.saas;

using { cuid, managed } from '@sap/cds/common';

entity Shop : cuid, managed {
  name        : String;
  ownerName   : String;
  email       : String;
}

entity Product : cuid, managed {
  name        : String;
  price       : Decimal(10,2);
  shop        : Association to Shop;
}

entity Inventory : cuid, managed {
  product     : Association to Product;
  quantity    : Integer;
}

entity Customer : cuid, managed {
  name        : String;
  phone       : String;
}

entity Order : cuid, managed {
  customer    : Association to Customer;
  status      : String default 'CREATED';

  items       : Composition of many OrderItem
                on items.order = $self;
}

entity OrderItem : cuid, managed {
  order       : Association to Order;
  product     : Association to Product;
  quantity    : Integer;
}

entity Payment : cuid, managed {
  order       : Association to Order;
  amount      : Decimal(10,2);
  status      : String;
}