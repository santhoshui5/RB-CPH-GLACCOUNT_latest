/* checksum : 062d089d1ab1ddf452461f2bbf83e996 */
@cds.external : true
@CodeList.CurrencyCodes.Url : '../../../../default/iwbep/common/0001/$metadata'
@CodeList.CurrencyCodes.CollectionPath : 'Currencies'
@Aggregation.ApplySupported.Transformations : [ 'aggregate', 'groupby', 'filter' ]
@Aggregation.ApplySupported.Rollup : #None
@Common.ApplyMultiUnitBehaviorForSortingAndFiltering : true
@Capabilities.FilterFunctions : [
  'eq',
  'ne',
  'gt',
  'ge',
  'lt',
  'le',
  'and',
  'or',
  'contains',
  'startswith',
  'endswith',
  'any',
  'all'
]
@Capabilities.SupportedFormats : [ 'application/json', 'application/pdf' ]
@PDF.Features.DocumentDescriptionReference : '../../../../default/iwbep/common/0001/$metadata'
@PDF.Features.DocumentDescriptionCollection : 'MyDocumentDescriptions'
@PDF.Features.ArchiveFormat : true
@PDF.Features.Border : true
@PDF.Features.CoverPage : true
@PDF.Features.FitToPage : true
@PDF.Features.FontName : true
@PDF.Features.FontSize : true
@PDF.Features.Margin : true
@PDF.Features.Padding : true
@PDF.Features.Signature : true
@PDF.Features.HeaderFooter : true
@PDF.Features.ResultSizeDefault : 20000
@PDF.Features.ResultSizeMaximum : 20000
@Capabilities.KeyAsSegmentSupported : true
@Capabilities.AsynchronousRequestsSupported : true
service RB4HCPH_SD_PR_GL_ACT {
  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'GL Account determination report'
  @Capabilities.SearchRestrictions.Searchable : false
  @Capabilities.FilterRestrictions.Filterable : true
  @Capabilities.FilterRestrictions.FilterExpressionRestrictions : [
    {
      Property: ProcurementHubSourceSystem,
      AllowedExpressions: 'MultiValue'
    },
    { Property: country_key, AllowedExpressions: 'SingleValue' },
    { Property: ProcmtHubCompanyCode, AllowedExpressions: 'SingleValue' },
    { Property: NUMBER_INT, AllowedExpressions: 'SingleValue' },
    { Property: ACC_INT, AllowedExpressions: 'SingleValue' },
    { Property: ACC_CAT, AllowedExpressions: 'SingleValue' },
    { Property: ACC_OBJECT, AllowedExpressions: 'SingleValue' },
    { Property: matgrp, AllowedExpressions: 'SingleValue' },
    { Property: net_price, AllowedExpressions: 'SingleValue' }
  ]
  @Capabilities.InsertRestrictions.Insertable : false
  @Capabilities.DeleteRestrictions.Deletable : false
  @Capabilities.UpdateRestrictions.Updatable : false
  @Capabilities.UpdateRestrictions.QueryOptions.SelectSupported : true
  entity GL_Acc {
    @Common.Label : 'Connected System ID'
    key ProcurementHubSourceSystem : String(10) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Country/Region Key'
    @Common.Heading : 'C/R'
    key country_key : String(3) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Company Code'
    @Common.Heading : 'CoCd'
    key ProcmtHubCompanyCode : String(4) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'G/L Account'
    @Common.Heading : 'G/L Acct'
    @Common.QuickInfo : 'G/L Account Number'
    key SAKNR : String(10) not null;
    @Common.Label : 'Position Number'
    @Common.IsDigitSequence : true
    @Common.Heading : 'numc5'
    @Common.QuickInfo : '5 Character Numeric NUMC'
    NUMBER_INT : String(5) not null;
    @Common.Label : 'Accounting line'
    @Common.IsDigitSequence : true
    @Common.Heading : 'numc5'
    @Common.QuickInfo : '5 Character Numeric NUMC'
    ACC_INT : String(5) not null;
    @Common.Label : 'Accounting Category'
    @Common.IsUpperCase : true
    @Common.Heading : 'R2tab'
    @Common.QuickInfo : 'R/2 table'
    ACC_CAT : String(5) not null;
    @Common.Label : 'Leading controlling object'
    @Common.IsUpperCase : true
    @Common.Heading : 'Text 24'
    @Common.QuickInfo : 'Character field length 24'
    ACC_OBJECT : String(24) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Material Group'
    @Common.Heading : 'Matl Group'
    matgrp : String(9) not null;
    @Measures.ISOCurrency : currency
    @Common.Label : 'Net Price'
    net_price : Decimal(11, 2) not null;  //Due to backend change
    @Common.IsCurrency : true
    @Common.IsUpperCase : true
    @Common.Label : 'Currency'
    @Common.Heading : 'Crcy'
    @Common.QuickInfo : 'Currency Key'
    currency : String(3) not null;
    @Common.Label : 'Activation sign'
    @Common.IsUpperCase : true
    @Common.QuickInfo : 'Single-Character Flag'
    activation_sign : String(1) not null;
    @Common.Label : 'Usage Indicator'
    @Common.IsUpperCase : true
    @Common.QuickInfo : '3-Byte field'
    usage_ind : String(3) not null;
    @Common.Label : 'Activity'
    @Common.IsUpperCase : true
    @Common.QuickInfo : 'Undefined range (can be used for patch levels)'
    Activity : String(4) not null;
    @Common.Label : 'Short Text'
    @Common.QuickInfo : 'G/L Account Short Text'
    GLACCTXT : String(20) not null;
    @Common.Label : 'G/L Acct Long Text'
    @Common.Heading : 'Long Text'
    @Common.QuickInfo : 'G/L Account Long Text'
    GLACCTXTL : String(50) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Selection Text'
    @Common.Heading : 'Selection Text (BonaPARTe)'
    @Common.QuickInfo : 'Selection Text (BonaPARTe)'
    TEXT_CATEGORY : String(120) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'SelectionText Number'
    @Common.QuickInfo : 'Selection Text Number (Bonaparte)'
    SEL_TEXT_NO : String(4) not null;
  };
};

