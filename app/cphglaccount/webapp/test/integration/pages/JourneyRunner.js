sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"cphglaccount/test/integration/pages/GLAccountsList",
	"cphglaccount/test/integration/pages/GLAccountsObjectPage"
], function (JourneyRunner, GLAccountsList, GLAccountsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('cphglaccount') + '/test/flp.html#app-preview',
        pages: {
			onTheGLAccountsList: GLAccountsList,
			onTheGLAccountsObjectPage: GLAccountsObjectPage
        },
        async: true
    });

    return runner;
});

