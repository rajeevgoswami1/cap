sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"meeting/ui/managemeeting/test/integration/pages/MeetingsList",
	"meeting/ui/managemeeting/test/integration/pages/MeetingsObjectPage",
	"meeting/ui/managemeeting/test/integration/pages/AgendasObjectPage"
], function (JourneyRunner, MeetingsList, MeetingsObjectPage, AgendasObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('meeting/ui/managemeeting') + '/test/flp.html#app-preview',
        pages: {
			onTheMeetingsList: MeetingsList,
			onTheMeetingsObjectPage: MeetingsObjectPage,
			onTheAgendasObjectPage: AgendasObjectPage
        },
        async: true
    });

    return runner;
});

