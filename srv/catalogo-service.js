//-- srv/catalogo-service.js (lógica de negocio)
const cds = require('@sap/cds');

module.exports = cds.service.impl(async function(srv) {
  const { Productos, Pedidos } = srv.entities;

  srv.on('crearPedido', async (req) => {
    const { productoId, cantidad, cliente } = req.data;
    const prod = await SELECT.one.from(Productos)
                   .where({ ID: productoId });
    if (prod.stock < cantidad)
      return req.error(400, 'Stock insuficiente');
    
    await UPDATE(Productos, productoId)
           .with({ stock: prod.stock - cantidad });
    return INSERT.into(Pedidos).entries({
      ID: cds.utils.uuid(), producto_ID: productoId,
      cantidad, cliente, estado: 'confirmado'
    });
  });
});