sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"fileextract/test/integration/pages/DocumentsList",
	"fileextract/test/integration/pages/DocumentsObjectPage"
], function (JourneyRunner, DocumentsList, DocumentsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('fileextract') + '/test/flp.html#app-preview',
        pages: {
			onTheDocumentsList: DocumentsList,
			onTheDocumentsObjectPage: DocumentsObjectPage
        },
        async: true
    });

    return runner;
});

