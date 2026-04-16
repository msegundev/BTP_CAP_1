namespace my.proyecto;

entity Productos {
    key ID        : UUID;
    nombre        : String(100);
    precio        : Decimal(10,2);
    stock         : Integer;
    categoria     : String(50);
}

entity Pedidos {
    key ID        : UUID;
    producto_ID   : UUID;
    cantidad      : Integer;
    estado        : String(20) default 'pendiente';
    cliente       : String(100);
}