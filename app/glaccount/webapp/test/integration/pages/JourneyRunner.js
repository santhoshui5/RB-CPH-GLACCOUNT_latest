sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"rb4h/cph/glaccount/test/integration/pages/GLAccountsList",
	"rb4h/cph/glaccount/test/integration/pages/GLAccountsObjectPage"
], function (JourneyRunner, GLAccountsList, GLAccountsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('rb4h/cph/glaccount') + '/test/flp.html#app-preview',
        pages: {
			onTheGLAccountsList: GLAccountsList,
			onTheGLAccountsObjectPage: GLAccountsObjectPage
        },
        async: true
    });

    return runner;
});

