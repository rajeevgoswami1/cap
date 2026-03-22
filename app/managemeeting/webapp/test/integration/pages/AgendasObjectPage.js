sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'meeting.ui.managemeeting',
            componentId: 'AgendasObjectPage',
            contextPath: '/Meetings/agendas'
        },
        CustomPageDefinitions
    );
});