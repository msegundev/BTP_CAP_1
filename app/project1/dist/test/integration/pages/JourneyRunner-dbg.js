sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"project1/test/integration/pages/ProductosList",
	"project1/test/integration/pages/ProductosObjectPage"
], function (JourneyRunner, ProductosList, ProductosObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('project1') + '/test/flp.html#app-preview',
        pages: {
			onTheProductosList: ProductosList,
			onTheProductosObjectPage: ProductosObjectPage
        },
        async: true
    });

    return runner;
});

