const cds = require('@sap/cds');

module.exports = cds.service.impl(function () {

    // Authentication
   this.before('*', (req) => {

     console.log("=================================");
    console.log("User :", req.user.id);
    console.log("Roles :", req.user.roles);
    console.log("Attributes :", req.user.attr);

    console.log("Is Admin :", req.user.is('Admin'));
    console.log("Is Manager :", req.user.is('Manager'));
    console.log("Is Employee :", req.user.is('Employee'));

    console.log("=================================");
 });
 
    // ============================
    // BEFORE CREATE
    // ============================
    this.before('READ', 'Employees', (req) => {

        console.log("Before READ Triggered");

        // Admin -> See everything
        if (req.user.is('Admin')) {
            console.log("Admin can access all employees");
            return;

        }

        // Employee -> Own record only
        if (req.user.is('Employee')) {

            console.log("Employee Filter :", req.user.attr.email);

            req.query.SELECT.where = [
                { ref: ['email'] }, '=',
                { val: req.user.attr.email }
            ];
        }

        // Manager -> Department only
        if (req.user.is('Manager')) {

            console.log("Manager Filter :", req.user.attr.department);

            req.query.SELECT.where = [
                { ref: ['department'] }, '=',
                { val: req.user.attr.department }
            ];
        }

    });
    // ============================
    // AFTER READ
    // ============================
    this.after('READ', 'Employees', (data) => {

        if (!Array.isArray(data)) {
            data = [data];
        }

        data.forEach(emp => {
            emp.message = "Welcome " + emp.employeeName;
        });

    });

    // ============================
    // ACTION
    // ============================
    this.on('approveEmployee', async (req) => {

        console.log("approveEmployee Action Triggered");

        return "Employee Approved Successfully";

    });

    // ============================
    // FUNCTION
    // ============================
    this.on('calculateBonus', (req) => {

        console.log("calculateBonus Function Triggered");

        return req.data.salary * 0.10;

    });

});