/*using CatalogoService as service from '../../srv/catalogo-service';
annotate service.Productos with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'nombre',
                Value : nombre,
            },
            {
                $Type : 'UI.DataField',
                Label : 'precio',
                Value : precio,
            },
            {
                $Type : 'UI.DataField',
                Label : 'stock',
                Value : stock,
            },
            {
                $Type : 'UI.DataField',
                Label : 'categoria',
                Value : categoria,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'nombre',
            Value : nombre,
        },
        {
            $Type : 'UI.DataField',
            Label : 'precio',
            Value : precio,
        },
        {
            $Type : 'UI.DataField',
            Label : 'stock',
            Value : stock,
        },
        {
            $Type : 'UI.DataField',
            Label : 'categoria',
            Value : categoria,
        },
    ],
);

using CatalogoService as svc from '../../srv/catalogo-service';

annotate svc.Productos with @(
  UI.LineItem: [
    { Value: nombre,    Label: 'Producto'   },
    { Value: precio,    Label: 'Precio €'   },
    { Value: stock,     Label: 'Stock'      },
    { Value: categoria, Label: 'Categoría'  }
  ],
  UI.SelectionFields: [ categoria, nombre ],
  UI.HeaderInfo: {
    TypeName:       'Producto',
    TypeNamePlural: 'Productos',
    Title:          { Value: nombre }
  }
);

annotate svc.Pedidos with @(
  UI.LineItem: [
    { Value: producto_ID, Label: 'Producto ID' },
    { Value: cantidad,    Label: 'Cantidad'    },
    { Value: estado,      Label: 'Estado'      },
    { Value: cliente,     Label: 'Cliente'     }
  ],
  UI.HeaderInfo: {
    TypeName:       'Pedido',
    TypeNamePlural: 'Pedidos',
    Title:          { Value: cliente }
  }
);
*/
using CatalogoService as svc from '../../srv/catalogo-service';

annotate svc.Productos with @(
  UI.LineItem: [
    { Value: nombre,    Label: 'Producto'  },
    { Value: precio,    Label: 'Precio €'  },
    { Value: stock,     Label: 'Stock'     },
    { Value: categoria, Label: 'Categoría' }
  ],
  UI.SelectionFields: [ categoria, nombre ],
  UI.HeaderInfo: {
    TypeName:       'Producto',
    TypeNamePlural: 'Productos',
    Title:          { Value: nombre },
    Description:    { Value: categoria }
  },
  UI.FieldGroup #Detalles: {
    $Type: 'UI.FieldGroupType',
    Data: [
      { Value: nombre,    Label: 'Nombre'    },
      { Value: precio,    Label: 'Precio €'  },
      { Value: stock,     Label: 'Stock'     },
      { Value: categoria, Label: 'Categoría' }
    ]
  },
  UI.Facets: [
    {
      $Type:  'UI.ReferenceFacet',
      ID:     'DetallesProducto',
      Label:  'Detalles del Producto',
      Target: '@UI.FieldGroup#Detalles'
    }
  ]
);

annotate svc.Pedidos with @(
  UI.LineItem: [
    { Value: producto_ID, Label: 'Producto ID' },
    { Value: cantidad,    Label: 'Cantidad'    },
    { Value: estado,      Label: 'Estado'      },
    { Value: cliente,     Label: 'Cliente'     }
  ],
  UI.HeaderInfo: {
    TypeName:       'Pedido',
    TypeNamePlural: 'Pedidos',
    Title:          { Value: cliente }
  }
);
