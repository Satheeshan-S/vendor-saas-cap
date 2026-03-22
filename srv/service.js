module.exports = (srv) => {

  const { Inventory } = srv.entities;

  srv.before('CREATE', 'OrderItem', async (req) => {

    const { product_ID, quantity } = req.data;

    const stock = await SELECT.one.from(Inventory)
      .where({ product_ID });

    if (!stock || stock.quantity < quantity) {
      req.error(400, 'Insufficient stock');
    }

  });

};