using { ZAPI_BUSINESS_PARTNER } from './external/ZAPI_BUSINESS_PARTNER.cds';

using { RiskManagement as my } from '../db/schema.cds';

@path : '/service/RiskManagementService'
service RiskManagementService
{
    annotate Mitigations with @restrict :
    [
        { grant : [ '*' ], to : [ 'RiskManager' ] },
        { grant : [ 'READ' ], to : [ 'RiskViewer' ] }
    ];

    annotate Risks with @restrict :
    [
        { grant : [ '*' ], to : [ 'RiskManager' ] },
        { grant : [ 'READ' ], to : [ 'RiskViewer' ] }
    ];

    @cds.redirection.target
    @odata.draft.enabled
    entity Risks as
        projection on my.Risks;

    @cds.redirection.target
    @odata.draft.enabled
    entity Mitigations as
        projection on my.Mitigations;

    @cds.redirection.target
    entity A_BusinessPartner as
        projection on ZAPI_BUSINESS_PARTNER.A_BusinessPartner
        {
            *
        }
        excluding
        {
            AcademicTitle,
            AuthorizationGroup,
            BusinessPartnerGrouping,
            BusinessPartnerName,
            BusinessPartnerUUID,
            CorrespondenceLanguage,
            CreatedByUser,
            CreationDate,
            CreationTime,
            FirstName,
            FormOfAddress,
            Industry,
            InternationalLocationNumber1,
            InternationalLocationNumber2,
            IsFemale,
            IsMale,
            IsNaturalPerson,
            IsSexUnknown,
            GenderCodeName,
            Language,
            LastChangeDate,
            LastChangeTime,
            LastChangedByUser,
            LastName,
            LegalForm,
            OrganizationBPName1,
            OrganizationBPName2,
            OrganizationBPName3,
            OrganizationBPName4,
            OrganizationFoundationDate,
            OrganizationLiquidationDate,
            SearchTerm1,
            SearchTerm2,
            AdditionalLastName,
            BirthDate,
            BusinessPartnerBirthDateStatus,
            BusinessPartnerBirthplaceName,
            BusinessPartnerDeathDate,
            BusinessPartnerType,
            ETag,
            GroupBusinessPartnerName1,
            GroupBusinessPartnerName2,
            IndependentAddressID,
            InternationalLocationNumber3,
            MiddleName,
            NameCountry,
            NameFormat,
            PersonFullName,
            PersonNumber,
            IsMarkedForArchiving,
            BusinessPartnerIDByExtSystem,
            TradingPartner,
            to_BuPaIdentification,
            to_BuPaIndustry,
            to_BusinessPartnerAddress,
            to_BusinessPartnerBank,
            to_BusinessPartnerContact,
            to_BusinessPartnerRole,
            to_BusinessPartnerTax,
            to_Customer,
            to_Supplier
        };
}

annotate RiskManagementService with @requires :
[
    'authenticated-user',
    'RiskViewer',
    'RiskManager'
];
