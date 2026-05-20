using rb4h_cph_glaccountService as service from '../../srv/service';

annotate service.GLAccounts with @(
    UI.FieldGroup #GeneratedGroup: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: Logical_System
            },
            {
                $Type: 'UI.DataField',
                Value: Country
            },
            {
                $Type: 'UI.DataField',
                Value: CompanyCode
            },
            {
                $Type: 'UI.DataField',
                Value: GL_Acc
            },
            {
                $Type: 'UI.DataField',
                Value: Position
            },
            {
                $Type: 'UI.DataField',
                Value: Accounting_line
            },
            {
                $Type: 'UI.DataField',
                Value: Acc_Assignment_Cat
            },
            {
                $Type: 'UI.DataField',
                Value: CO_Object
            },
            {
                $Type: 'UI.DataField',
                Value: MaterialGroup
            },
            {
                $Type: 'UI.DataField',
                Value: NetPrice
            },
            {
                $Type: 'UI.DataField',
                Value: Currency
            },
            {
                $Type: 'UI.DataField',
                Value: Activation
            },
            {
                $Type: 'UI.DataField',
                Value: UsageIndicator
            },
            {
                $Type: 'UI.DataField',
                Value: Activity
            },
            {
                $Type: 'UI.DataField',
                Value: GL_ShortText
            },
            {
                $Type: 'UI.DataField',
                Value: GL_LongText
            },
            {
                $Type: 'UI.DataField',
                Value: SelectionTextBonaparte,
            },
            {
                $Type: 'UI.DataField',
                Value: SelectionTextNoBonaparte
            },
        ],
    },
    UI.Facets                    : [{
        $Type : 'UI.ReferenceFacet',
        ID    : 'GeneratedFacet1',
        Label : 'General Information',
        Target: '@UI.FieldGroup#GeneratedGroup'
    } ],
    UI.LineItem                  : [
        {
            $Type: 'UI.DataField',
            Value: Logical_System
        },
        {
            $Type: 'UI.DataField',
            Value: Country
        },
        {
            $Type: 'UI.DataField',
            Value: CompanyCode
        },
        {
            $Type: 'UI.DataField',
            Value: GL_Acc
        },
        {
            $Type: 'UI.DataField',
            Value: Position
        },
        {
            $Type: 'UI.DataField',
            Value: Accounting_line
        },
        {
            $Type: 'UI.DataField',
            Value: Acc_Assignment_Cat
        },
        {
            $Type: 'UI.DataField',
            Value: CO_Object
        },
        {
            $Type: 'UI.DataField',
            Value: MaterialGroup
        },
        {
            $Type: 'UI.DataField',
            Value: NetPrice
        },
        {
            $Type: 'UI.DataField',
            Value: Currency
        },
        {
            $Type: 'UI.DataField',
            Value: Activation
        },
        {
            $Type: 'UI.DataField',
            Value: UsageIndicator
        },
        {
            $Type: 'UI.DataField',
            Value: Activity
        },
        {
            $Type: 'UI.DataField',
            Value: GL_ShortText
        }
    ],
    // Capabilities.FilterRestrictions: [{
    //     Property          : CompanyCode,
    //     AllowedExpressions: 'SingleValue'
    // }],
    UI.SelectionFields           : [
        Logical_System,
        Country,
        CompanyCode,
        GL_Acc,
        Position,
        Accounting_line,
        Acc_Assignment_Cat,
        CO_Object,
        MaterialGroup,
        NetPrice,
        Currency,
        Activation,
        UsageIndicator,
        Activity
    ]
);

annotate service.GLAccounts with @UI.HeaderInfo: {
    TypeName      : 'GL Account',
    TypeNamePlural: 'GL Accounts',
    Title         : {Value: GL_Acc},
    Description   : {Value: GL_ShortText}
};

annotate service.GLAccounts {
    Country            @Common.ValueListRelevant: false;
    CompanyCode        @Common.ValueListRelevant: false;
    GL_Acc             @Common.ValueListRelevant: false;
    Position           @Common.ValueListRelevant: false;
    Accounting_line    @Common.ValueListRelevant: false;
    Acc_Assignment_Cat @Common.ValueListRelevant: false;
    CO_Object          @Common.ValueListRelevant: false;
    MaterialGroup      @Common.ValueListRelevant: false;
    NetPrice           @Common.ValueListRelevant: false;
    Currency           @Common.ValueListRelevant: false;
    Activation         @Common.ValueListRelevant: false;
    UsageIndicator     @Common.ValueListRelevant: false;
    Activity           @Common.ValueListRelevant: false;
};

// ── F4 Value Help on Connected System ID only ──────────────────────
annotate service.GLAccounts with {
    Logical_System @(Common: {
        Label                   : 'Connected System ID',
        ValueListWithFixedValues: false,
        ValueList               : {
            $Type          : 'Common.ValueListType',
            CollectionPath : 'ConnectedSystems',
            SearchSupported: true,
            Parameters     : [
                {
                    $Type            : 'Common.ValueListParameterOut',
                    LocalDataProperty: Logical_System,
                    ValueListProperty: 'LogicalSystem'
                },
                // {
                //     $Type            : 'Common.ValueListParameterDisplayOnly',
                //     ValueListProperty: 'LogicalSystem'
                // },
                {
                    $Type            : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'ErpType'
                }
            ]
        }
    });
};
