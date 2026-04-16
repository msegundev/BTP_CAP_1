/*--srv/catalogo-service.cds*/
using my.proyecto as db from '../db/schema';

service CatalogoService @(path: '/catalogo') {
  entity Productos as projection on db.Productos;
  entity Pedidos   as projection on db.Pedidos;

  action crearPedido(
    productoId : UUID,
    cantidad   : Integer,
    cliente    : String
  ) returns {
    ID       : UUID;
    estado   : String;
    cantidad : Integer;
    cliente  : String;
  };
}