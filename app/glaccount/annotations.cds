using rb4h_cph_glaccountService as service from '../../srv/service';

annotate service.GLAccounts with @(
    UI.FieldGroup #GeneratedGroup: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: Logical_System,
            },
            {
                $Type: 'UI.DataField',
                Value: Country,
            },
            {
                $Type: 'UI.DataField',
                Value: CompanyCode,
            },
            {
                $Type: 'UI.DataField',
                Value: GL_Acc,
            },
            {
                $Type: 'UI.DataField',
                Value: Position,
            },
            {
                $Type: 'UI.DataField',
                Value: Accounting_line,
            },
            {
                $Type: 'UI.DataField',
                Value: Acc_Assignment_Cat,
            },
            {
                $Type: 'UI.DataField',
                Value: CO_Object,
            },
            {
                $Type: 'UI.DataField',
                Value: MaterialGroup,
            },
            {
                $Type: 'UI.DataField',
                Value: NetPrice,
            },
            {
                $Type: 'UI.DataField',
                Value: Currency,
            },
            {
                $Type: 'UI.DataField',
                Value: Activation,
            },
            {
                $Type: 'UI.DataField',
                Value: UsageIndicator,
            },
            {
                $Type: 'UI.DataField',
                Value: Activity,
            },
            {
                $Type: 'UI.DataField',
                Value: GL_ShortText,
            },
            {
                $Type: 'UI.DataField',
                Value: GL_LongText,
            },
            {
                $Type: 'UI.DataField',
                Value: SelectionTextBonaparte,
            },
            {
                $Type: 'UI.DataField',
                Value: SelectionTextNoBonaparte,
            },
        ],
    },
    UI.Facets                    : [{
        $Type : 'UI.ReferenceFacet',
        ID    : 'GeneratedFacet1',
        Label : 'General Information',
        Target: '@UI.FieldGroup#GeneratedGroup',
    }, ],
    UI.LineItem                  : [
        {
            $Type: 'UI.DataField',
            Value: Logical_System,
        },
        {
            $Type: 'UI.DataField',
            Value: Country,
        },
        {
            $Type: 'UI.DataField',
            Value: CompanyCode,
        },
        {
            $Type: 'UI.DataField',
            Value: GL_Acc,
        },
        {
            $Type: 'UI.DataField',
            Value: Position,
        },
        {
            $Type: 'UI.DataField',
            Value: Accounting_line,
        },
        {
            $Type: 'UI.DataField',
            Value: Acc_Assignment_Cat,
        },
        {
            $Type: 'UI.DataField',
            Value: CO_Object,
        },
        {
            $Type: 'UI.DataField',
            Value: MaterialGroup,
        },
        {
            $Type: 'UI.DataField',
            Value: NetPrice,
        },
        {
            $Type: 'UI.DataField',
            Value: Currency,
        },
        {
            $Type: 'UI.DataField',
            Value: Activation,
        },
        {
            $Type: 'UI.DataField',
            Value: UsageIndicator,
        },
        {
            $Type: 'UI.DataField',
            Value: Activity,
        },
        {
            $Type: 'UI.DataField',
            Value: GL_ShortText,
        },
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
    ],
);

annotate service.GLAccounts with @UI.HeaderInfo: {
    TypeName      : 'GL Account',
    TypeNamePlural: 'GL Accounts',
    Title         : {Value: GL_Acc},
    Description   : {Value: GL_ShortText}
};

annotate service.GLAccounts {
    Logical_System     @Common.ValueList: false;
    Country            @Common.ValueList: false;
    GL_Acc             @Common.ValueList: false;
    Position           @Common.ValueList: false;
    Accounting_line    @Common.ValueList: false;
    Acc_Assignment_Cat @Common.ValueList: false;
    CO_Object          @Common.ValueList: false;
    MaterialGroup      @Common.ValueList: false;
    NetPrice           @Common.ValueList: false;
    Currency           @Common.ValueList: false;
    Activation         @Common.ValueList: false;
    UsageIndicator     @Common.ValueList: false;
    Activity           @Common.ValueList: false;
    CompanyCode        @Common.ValueList: false;
};
