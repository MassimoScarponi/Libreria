sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"ordinicliente/test/integration/pages/OrdiniList.gen",
	"ordinicliente/test/integration/pages/OrdiniObjectPage.gen",
	"ordinicliente/test/integration/pages/ItemsObjectPage.gen"
], function (JourneyRunner, OrdiniListGenerated, OrdiniObjectPageGenerated, ItemsObjectPageGenerated) {
    'use strict';

    const runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('ordinicliente') + '/test/flp.html#app-preview',
        pages: {
			onTheOrdiniListGenerated: OrdiniListGenerated,
			onTheOrdiniObjectPageGenerated: OrdiniObjectPageGenerated,
			onTheItemsObjectPageGenerated: ItemsObjectPageGenerated
        },
        async: true
    });

    return runner;
});

