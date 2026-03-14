sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'rb4h.cph.glaccount',
            componentId: 'GLAccountsObjectPage',
            contextPath: '/GLAccounts'
        },
        CustomPageDefinitions
    );
});