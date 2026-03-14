sap.ui.define(['sap/fe/test/ListReport'], function(ListReport) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ListReport(
        {
            appId: 'rb4h.cph.glaccount',
            componentId: 'GLAccountsList',
            contextPath: '/GLAccounts'
        },
        CustomPageDefinitions
    );
});