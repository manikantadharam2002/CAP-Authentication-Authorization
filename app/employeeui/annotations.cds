using EmployeeService as service from '../../srv/service';

annotate service.Employees with @(

    UI.HeaderInfo : {
        TypeName : 'Employee',
        TypeNamePlural : 'Employees',
        Title : { Value : employeeName }
    },

    UI.SelectionFields : [
        employeeName,
        department
    ],

    UI.LineItem : [
        { $Type : 'UI.DataField', Value : employeeName },
        { $Type : 'UI.DataField', Value : email },
        { $Type : 'UI.DataField', Value : department },
        { $Type : 'UI.DataField', Value : salary }
    ],

    UI.FieldGroup #General : {
        Data : [
            { $Type : 'UI.DataField', Value : employeeName },
            { $Type : 'UI.DataField', Value : email },
            { $Type : 'UI.DataField', Value : department },
            { $Type : 'UI.DataField', Value : salary }
        ]
    },

    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'General Information',
            Target : '@UI.FieldGroup#General'
        }
    ]

);