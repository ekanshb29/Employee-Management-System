using EmployeeService as service from '../../srv/ems-service';
annotate service.Employees with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : EMPID,
            Label : 'Employee ID',
        },
        {
            $Type : 'UI.DataField',
            Value : FNAME,
            Label : 'First Name',
        },
        {
            $Type : 'UI.DataField',
            Value : LNAME,
            Label : 'Last Name',
        },
        {
            $Type : 'UI.DataField',
            Value : POSTN,
            Label : 'Position',
        },
        {
            $Type : 'UI.DataField',
            Value : DEPT,
            Label : 'Department',
        },
        {
            $Type : 'UI.DataField',
            Value : DIVSN,
            Label : 'Division',
        },
    ],
    UI.SelectionFields : [
        
    ],
    UI.HeaderInfo : {
        Title : {
            $Type : 'UI.DataField',
            Value : FULLNAME,
        },
        TypeName : '',
        TypeNamePlural : '',
        Description : {
            $Type : 'UI.DataField',
            Value : EMPID,
        },
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Personal Information',
            ID : 'PersonalInformation',
            Target : '@UI.FieldGroup#PersonalInformation',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Organizational Details',
            ID : 'OrganizationalDetails',
            Target : '@UI.FieldGroup#OrganizationalDetails',
        },
    ],
    UI.FieldGroup #PersonalInformation : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : FNAME,
            },
            {
                $Type : 'UI.DataField',
                Value : LNAME,
            },
            {
                $Type : 'UI.DataField',
                Value : EMAIL,
                Label : 'EMAIL',
            },
            {
                $Type : 'UI.DataField',
                Value : PHONE,
                Label : 'PHONE',
            },
        ],
    },
    UI.FieldGroup #OrganizationalDetails : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : POSTN,
            },
            {
                $Type : 'UI.DataField',
                Value : DIVSN,
            },
            {
                $Type : 'UI.DataField',
                Value : DEPT,
            },
            {
                $Type : 'UI.DataField',
                Value : MANAGER_ID,
                Label : 'Manager',
            },
        ],
    },
);

annotate service.Employees with {
    EMPID @Common.Label : 'Employee ID'
};

annotate service.Employees with {
    FNAME @Common.Label : 'First Name'
};

annotate service.Employees with {
    LNAME @Common.Label : 'Last Name'
};

annotate service.Employees with {
    POSTN @Common.Label : 'Position'
};

annotate service.Employees with {
    DEPT @Common.Label : 'Department'
};

annotate service.Employees with {
    DIVSN @Common.Label : 'Division'
};

annotate service.Employees with {
    FULLNAME @Common.Label : 'Employee Name'
};

annotate service.Employees with {
    MANAGER @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Employees',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : MANAGER_ID,
                    ValueListProperty : 'ID',
                },
            ],
            Label : 'Manager Name',
        },
        Common.ValueListWithFixedValues : false,
        Common.Text : FULLNAME,
        Common.Text.@UI.TextArrangement : #TextOnly,
    )
};

annotate service.Employees with {
    ID @(
        Common.Text : FULLNAME,
        Common.Text.@UI.TextArrangement : #TextOnly,
    )
};

