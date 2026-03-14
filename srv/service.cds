using {RB4HCPH_SD_PR_GL_ACT} from './external/RB4HCPH_SD_PR_GL_ACT.cds';

@path: '/service/rb4h_cph_glaccountService'
service rb4h_cph_glaccountService {
    // entity GLAccounts_Internal as projection on RB4HCPH_SD_PR_GL_ACT.GL_Acc;
    entity GLAccounts as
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
}

annotate rb4h_cph_glaccountService with @requires: ['authenticated-user'];
