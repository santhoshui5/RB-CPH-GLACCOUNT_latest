using {RB4HCPH_SD_GL_MAP_SYS} from './external/RB4HCPH_SD_GL_MAP_SYS.cds';
using {RB4HCPH_SD_PR_GL_ACT} from './external/RB4HCPH_SD_PR_GL_ACT.cds';

@path: '/service/rb4h_cph_glaccountService'
service rb4h_cph_glaccountService {
    // entity GLAccounts_Internal as projection on RB4HCPH_SD_PR_GL_ACT.GL_Acc;
    @Capabilities.FilterRestrictions.FilterExpressionRestrictions: [
        {
            Property          : Country,
            AllowedExpressions: 'SingleValue',
        },
        {
            Property          : CompanyCode,
            AllowedExpressions: 'SingleValue'
        },
        {
            Property          : GL_Acc,
            AllowedExpressions: 'SingleValue'
        },
        {
            Property          : Position,
            AllowedExpressions: 'SingleValue'
        },
        {
            Property          : Accounting_line,
            AllowedExpressions: 'SingleValue'
        },
        {
            Property          : Acc_Assignment_Cat,
            AllowedExpressions: 'SingleValue'
        },
        {
            Property          : CO_Object,
            AllowedExpressions: 'SingleValue'
        },
        {
            Property          : MaterialGroup,
            AllowedExpressions: 'SingleValue'
        },
        {
            Property          : NetPrice,
            AllowedExpressions: 'SingleValue'
        },
        {
            Property          : Currency,
            AllowedExpressions: 'SingleValue'
        },
        {
            Property          : Activation,
            AllowedExpressions: 'SingleValue'
        },
        {
            Property          : UsageIndicator,
            AllowedExpressions: 'SingleValue'
        },
        {
            Property          : Activity,
            AllowedExpressions: 'SingleValue'
        },
        {
            Property          : CompanyCode,
            AllowedExpressions: 'SingleValue'
        }

    ]
    entity GLAccounts       as
        projection on RB4HCPH_SD_PR_GL_ACT.GL_Acc
        // projection on GLAccounts_Internal
        {
            key ProcurementHubSourceSystem as Logical_System,
            key country_key                as Country,
            key ProcmtHubCompanyCode       as CompanyCode,
            key SAKNR                      as GL_Acc,
                NUMBER_INT                 as Position,
                ACC_INT                    as Accounting_line,
                ACC_CAT                    as Acc_Assignment_Cat,
                ACC_OBJECT                 as CO_Object,
                matgrp                     as MaterialGroup,
                @Measures.ISOCurrency: Currency
                net_price                  as NetPrice,
                currency                   as Currency,
                activation_sign            as Activation,
                usage_ind                  as UsageIndicator,
                Activity                   as Activity,
                GLACCTXT                   as GL_ShortText,
                GLACCTXTL                  as GL_LongText,
                TEXT_CATEGORY              as SelectionTextBonaparte,
                SEL_TEXT_NO                as SelectionTextNoBonaparte
        };
    // action getAIResponse(query: String) returns String;

    @readonly
    @cds.persistence.skip                      : true
    @Capabilities.SearchRestrictions.Searchable: false
    @Capabilities.FilterRestrictions.Filterable: true
    entity ConnectedSystems as
        projection on RB4HCPH_SD_GL_MAP_SYS.ConnectedSystems {
            key LogicalSystem as LogicalSystem,
                ErpType       as ErpType,
                Active        as Active
        };
}

annotate rb4h_cph_glaccountService with @requires: ['authenticated-user'];
