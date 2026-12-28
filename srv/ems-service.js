const cds = require('@sap/cds');

module.exports = cds.service.impl(function () {
    const { Employees } = this.entities;

    // BEFORE CREATE / ADDING A NEW EMMPLOYEE  
    this.before('CREATE', Employees, async (req) => {
        console.log(req.data);
        const { FNAME, LNAME } = req.data;
        if (!FNAME || !LNAME) return req.error(400, 'First and last name are required.');

        const last = await SELECT.one.from(Employees)
            .columns('EMPID').orderBy('EMPID desc');
        const next = last?.EMPID ? Number(last.EMPID.slice(4)) + 1 : 100001;
        req.data.EMPID = `EMP-${next}`;
    });
});
