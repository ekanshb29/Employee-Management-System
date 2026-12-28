sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"employeemgmt/test/integration/pages/EmployeesList.gen",
	"employeemgmt/test/integration/pages/EmployeesObjectPage.gen"
], function (JourneyRunner, EmployeesListGenerated, EmployeesObjectPageGenerated) {
    'use strict';

    const runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('employeemgmt') + '/test/flpSandbox.html#employeemgmt-tile',
        pages: {
			onTheEmployeesListGenerated: EmployeesListGenerated,
			onTheEmployeesObjectPageGenerated: EmployeesObjectPageGenerated
        },
        async: true
    });

    return runner;
});

