/* checksum : db1c15cde6a0d1699a5e0c303d5c8a44 */
@cds.external : true
@m.IsDefaultEntityContainer : 'true'
@sap.message.scope.supported : 'true'
@sap.supported.formats : 'atom json xlsx'
service ZAPI_BUSINESS_PARTNER {
  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  @sap.label : 'E-Mail-Adresse'
  entity A_AddressEmailAddress {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Adressnummer'
    key AddressID : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Personennummer'
    key Person : String(10) not null;
    @sap.display.format : 'NonNegative'
    @sap.label : 'Laufende Nummer'
    key OrdinalNumber : String(3) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Standard-Adr.'
    @sap.quickinfo : 'Kennz.: Diese Adresse ist die Defaultadresse'
    IsDefaultEmailAddress : Boolean;
    @sap.label : 'E-Mail-Adresse'
    EmailAddress : String(241);
    @sap.display.format : 'UpperCase'
    @sap.label : 'E-Mail-Adresse'
    @sap.quickinfo : 'Suchfeld für die E-Mail-Adresse'
    SearchEmailAddress : String(20);
    @sap.label : 'Bemerkungen'
    @sap.quickinfo : 'Bemerkungen zum Kommunikationsanschluß'
    AddressCommunicationRemarkText : String(50);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  @sap.label : 'Faxnummer'
  entity A_AddressFaxNumber {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Adressnummer'
    key AddressID : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Personennummer'
    key Person : String(10) not null;
    @sap.display.format : 'NonNegative'
    @sap.label : 'Laufende Nummer'
    key OrdinalNumber : String(3) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Standard-Nr.'
    @sap.quickinfo : 'Standardabsenderadresse in dieser Kommunikationsart'
    IsDefaultFaxNumber : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Land/Region'
    @sap.quickinfo : 'Land/Region für Telefon-/Faxnummer'
    FaxCountry : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Fax'
    @sap.quickinfo : 'Faxnummer: Vorwahl+Anschluß'
    FaxNumber : String(30);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Nebenstelle'
    @sap.quickinfo : 'Faxnummer: Durchwahl'
    FaxNumberExtension : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Fax-Nummer'
    @sap.quickinfo : 'Vollständige Nummer: Vorwahl+Anschluß+Durchwahl'
    InternationalFaxNumber : String(30);
    @sap.label : 'Bemerkungen'
    @sap.quickinfo : 'Bemerkungen zum Kommunikationsanschluß'
    AddressCommunicationRemarkText : String(50);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  @sap.label : 'Homepage-URL'
  entity A_AddressHomePageURL {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Adressnummer'
    key AddressID : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Personennummer'
    key Person : String(10) not null;
    @sap.display.format : 'NonNegative'
    @sap.label : 'Laufende Nummer'
    key OrdinalNumber : String(3) not null;
    @sap.display.format : 'Date'
    @sap.label : 'von'
    @sap.quickinfo : 'Datum gültig von - im aktuellen Release nur 00010101 möglich'
    key ValidityStartDate : Date not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Standard-Adr.'
    @sap.quickinfo : 'Kennz.: Diese Adresse ist die Defaultadresse'
    key IsDefaultURLAddress : Boolean not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'URI-Adresse'
    @sap.quickinfo : 'Suchfeld für die URI-Adresse'
    SearchURLAddress : String(50);
    @sap.label : 'Bemerkungen'
    @sap.quickinfo : 'Bemerkungen zum Kommunikationsanschluß'
    AddressCommunicationRemarkText : String(50);
    @sap.label : 'URI-Länge'
    @sap.quickinfo : 'Länge des URI-Feldes'
    URLFieldLength : Integer;
    @sap.label : 'URI'
    @sap.quickinfo : 'Universal Resource Identifier (URI)'
    WebsiteURL : String(2048);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  @sap.label : 'Telefonnummer'
  entity A_AddressPhoneNumber {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Adressnummer'
    key AddressID : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Personennummer'
    key Person : String(10) not null;
    @sap.display.format : 'NonNegative'
    @sap.label : 'Laufende Nummer'
    key OrdinalNumber : String(3) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Land/Region'
    @sap.quickinfo : 'Land/Region für Telefon-/Faxnummer'
    DestinationLocationCountry : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Standard-Nr.'
    @sap.quickinfo : 'Standardabsenderadresse in dieser Kommunikationsart'
    IsDefaultPhoneNumber : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Telefon'
    @sap.quickinfo : 'Telefonnummer: Vorwahl+Anschluß'
    PhoneNumber : String(30);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Nebenstelle'
    @sap.quickinfo : 'Telefonnummer: Nebenstelle'
    PhoneNumberExtension : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Telefonnummer'
    @sap.quickinfo : 'Vollständige Nummer: Vorwahl+Anschluss+Durchwahl'
    InternationalPhoneNumber : String(30);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Mobiltelefon'
    @sap.quickinfo : 'Kennzeichen: Das Telefon ist ein Mobiltelefon'
    PhoneNumberType : String(1);
    @sap.label : 'Bemerkungen'
    @sap.quickinfo : 'Bemerkungen zum Kommunikationsanschluß'
    AddressCommunicationRemarkText : String(50);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Ansprechpartneradresse'
  entity A_BPContactToAddress {
    @sap.display.format : 'UpperCase'
    @sap.label : 'GP-Beziehungsnummer'
    @sap.quickinfo : 'Geschäftspartner-Beziehungsnummer'
    key RelationshipNumber : String(12) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Geschäftspartner'
    @sap.quickinfo : 'Geschäftspartnernummer'
    key BusinessPartnerCompany : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Geschäftspartner'
    @sap.quickinfo : 'Geschäftspartnernummer'
    key BusinessPartnerPerson : String(10) not null;
    @sap.display.format : 'Date'
    @sap.label : 'Gültig bis'
    @sap.quickinfo : 'Gültigkeitsdatum (gültig bis)'
    key ValidityEndDate : Date not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Adressnummer'
    key AddressID : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Adressnummer'
    AddressNumber : String(10);
    @sap.label : 'Straße 3'
    AdditionalStreetPrefixName : String(40);
    @sap.label : 'Straße 5'
    AdditionalStreetSuffixName : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Zeitzone'
    @sap.quickinfo : 'Zeitzone der Adresse'
    AddressTimeZone : String(6);
    @sap.label : 'c/o'
    @sap.quickinfo : 'c/o-Name'
    CareOfName : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Ortsnummer'
    @sap.quickinfo : 'Codierung des Orts für Orts- und Straßendatei'
    CityCode : String(12);
    @sap.label : 'Ort'
    CityName : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Firmenpostleitzahl'
    @sap.quickinfo : 'Postleitzahl der Firma (bei Großkunden)'
    CompanyPostalCode : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Länder-/RegSchlüssel'
    @sap.quickinfo : 'Länder-/Regionenschlüssel'
    Country : String(3);
    @sap.label : 'Bezirk'
    @sap.quickinfo : 'Bezirk (US: County)'
    County : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Zustelldienstnummer'
    @sap.quickinfo : 'Nummer des Zustelldienstes'
    DeliveryServiceNumber : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Zustelldienstart'
    @sap.quickinfo : 'Art des Zustelldienstes'
    DeliveryServiceTypeCode : String(4);
    @sap.label : 'Ortsteil'
    District : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Anrede'
    @sap.quickinfo : 'Anredeschlüssel'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    FormOfAddress : String(4);
    @sap.label : 'Vollständiger Name'
    @sap.quickinfo : 'Vollst. Name eines Beteiligten (GP, OrgEinheit, DokAdresse)'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    FullName : String(80);
    @sap.label : 'Abw. Wohnort'
    @sap.quickinfo : 'Wohnort (abweichend vom postalischen Ort)'
    HomeCityName : String(40);
    @sap.label : 'Hausnummer'
    HouseNumber : String(10);
    @sap.label : 'Zusatz'
    @sap.quickinfo : 'Ergänzung zur Hausnummer'
    HouseNumberSupplementText : String(10);
    @sap.label : 'Sprachenschlüssel'
    Language : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Postfach'
    POBox : String(10);
    @sap.label : 'Postfach-Ort'
    @sap.quickinfo : 'Ort des Postfachs'
    POBoxDeviatingCityName : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Land/Reg. Postfach'
    @sap.quickinfo : 'Land/Region zum Postfach'
    POBoxDeviatingCountry : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Region zum Postfach'
    @sap.quickinfo : 'Region zum Postfach (Bundesstaat, Bundesland, Provinz, ...)'
    POBoxDeviatingRegion : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Postfach ohne Nr.'
    @sap.quickinfo : 'Kennzeichen: Postfachangabe ohne Nummer'
    POBoxIsWithoutNumber : Boolean;
    @sap.label : 'Postfachstation'
    @sap.quickinfo : 'Postfachstation (PO Box Lobby)'
    POBoxLobbyName : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'PLZ Postfach'
    @sap.quickinfo : 'Postleitzahl des Postfachs'
    POBoxPostalCode : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Personennummer'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    Person : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Postleitzahl'
    @sap.quickinfo : 'Postleitzahl des Orts'
    PostalCode : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kommunikationsart'
    @sap.quickinfo : 'Kommunikationsart (Schlüssel) (Business Address Services)'
    PrfrdCommMediumType : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Region'
    @sap.quickinfo : 'Region (Bundesstaat, Bundesland, Provinz, Grafschaft)'
    Region : String(3);
    @sap.label : 'Straße'
    StreetName : String(60);
    @sap.label : 'Straße 2'
    StreetPrefixName : String(40);
    @sap.label : 'Straße 4'
    StreetSuffixName : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuerstandort'
    TaxJurisdiction : String(15);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Transportzone'
    @sap.quickinfo : 'Transportzone, in die bzw. aus der geliefert wird'
    TransportZone : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Adressversion'
    @sap.quickinfo : 'Versionskennzeichen für internationale Adressen'
    AddressRepresentationCode : String(1);
    @sap.label : 'Funktion'
    ContactRelationshipFunction : String(40);
    @sap.label : 'Abteilung'
    ContactRelationshipDepartment : String(40);
    @sap.label : 'Stockwerk'
    @sap.quickinfo : 'Stockwerk im Gebäude'
    Floor : String(10);
    @sap.label : 'Gebäudekürzel'
    @sap.quickinfo : 'Gebäude (Nummer oder Kürzel)'
    ContactPersonBuilding : String(10);
    @sap.label : 'Raumnummer'
    @sap.quickinfo : 'Nummer einer Wohnung, eines Appartements oder eines Raumes'
    RoomNumber : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kommunikationsart'
    @sap.quickinfo : 'Kommunikationsart (Schlüssel) (Business Address Services)'
    ContactPersonPrfrdCommMedium : String(3);
    @sap.label : 'Kurzbezeichnung'
    @sap.quickinfo : 'Kurzbezeichnung für Schriftverkehr'
    CorrespondenceShortName : String(10);
    @sap.label : 'Hauspost'
    @sap.quickinfo : 'Hauspostcode'
    InhouseMail : String(10);
    to_EmailAddress : Association to many A_AddressEmailAddress {  };
    to_FaxNumber : Association to many A_AddressFaxNumber {  };
    to_MobilePhoneNumber : Association to many A_AddressPhoneNumber {  };
    to_PhoneNumber : Association to many A_AddressPhoneNumber {  };
    to_URLAddress : Association to many A_AddressHomePageURL {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Funktion und Abteilung'
  entity A_BPContactToFuncAndDept {
    @sap.display.format : 'UpperCase'
    @sap.label : 'GP-Beziehungsnummer'
    @sap.quickinfo : 'Geschäftspartner-Beziehungsnummer'
    key RelationshipNumber : String(12) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Geschäftspartner'
    @sap.quickinfo : 'Geschäftspartnernummer'
    key BusinessPartnerCompany : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Geschäftspartner'
    @sap.quickinfo : 'Geschäftspartnernummer'
    key BusinessPartnerPerson : String(10) not null;
    @sap.display.format : 'Date'
    @sap.label : 'Gültig bis'
    @sap.quickinfo : 'Gültigkeitsdatum (gültig bis)'
    key ValidityEndDate : Date not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Funktion'
    @sap.quickinfo : 'Funktion des Partners'
    ContactPersonFunction : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Abteilung'
    ContactPersonDepartment : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Telefon'
    @sap.quickinfo : 'Telefonnummer: Vorwahl+Anschluß'
    PhoneNumber : String(30);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Nebenstelle'
    @sap.quickinfo : 'Telefonnummer: Nebenstelle'
    PhoneNumberExtension : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Fax'
    @sap.quickinfo : 'Faxnummer: Vorwahl+Anschluß'
    FaxNumber : String(30);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Nebenstelle'
    @sap.quickinfo : 'Faxnummer: Durchwahl'
    FaxNumberExtension : String(10);
    @sap.label : 'E-Mail-Adresse'
    EmailAddress : String(241);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Beziehungstyp'
    @sap.quickinfo : 'Geschäftspartner-Beziehungstyp'
    RelationshipCategory : String(6);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  @sap.label : 'Adressverwendung'
  entity A_BuPaAddressUsage {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Geschäftspartner'
    @sap.quickinfo : 'Geschäftspartnernummer'
    key BusinessPartner : String(10) not null;
    @odata.Type : 'Edm.DateTimeOffset'
    @sap.label : 'Gültig bis'
    @sap.quickinfo : 'Gültigkeitsende einer Geschäftspartneraddressverwendung'
    key ValidityEndDate : DateTime not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Adressart'
    key AddressUsage : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Adressnummer'
    key AddressID : String(10) not null;
    @odata.Type : 'Edm.DateTimeOffset'
    @sap.label : 'Gültig ab'
    @sap.quickinfo : 'Gültigkeitsbeginn einer Geschäftspartneradressverwendung'
    ValidityStartDate : DateTime;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Standardverwendung'
    @sap.quickinfo : 'Kennzeichen: Standardadresse einer Adressverwendung'
    StandardUsage : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Berechtigungsgruppe'
    AuthorizationGroup : String(4);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  @sap.label : 'Identifikation'
  entity A_BuPaIdentification {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Geschäftspartner'
    @sap.quickinfo : 'Geschäftspartnernummer'
    key BusinessPartner : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Identifikationsart'
    key BPIdentificationType : String(6) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'IdentifikatNummer'
    @sap.quickinfo : 'Identifikationsnummer'
    key BPIdentificationNumber : String(60) not null;
    @sap.label : 'Zuständ. Institution'
    @sap.quickinfo : 'Zuständige Institution für die Identifikationsnummer'
    BPIdnNmbrIssuingInstitute : String(40);
    @sap.display.format : 'Date'
    @sap.label : 'Datum des Eintrags'
    @sap.quickinfo : 'Datum des Eintrags für die Identifikationsnummer'
    BPIdentificationEntryDate : Date;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Land/Region'
    @sap.quickinfo : 'Land/Region, wo eine ID-Nr. gültig ist bzw. vergeben wurde'
    Country : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Region'
    @sap.quickinfo : 'Region (Bundesstaat, Bundesland, Provinz, Grafschaft)'
    Region : String(3);
    @sap.display.format : 'Date'
    @sap.label : 'Gültig von'
    @sap.quickinfo : 'Gültigkeitsbeginn der Identifikationsnummer'
    ValidityStartDate : Date;
    @sap.display.format : 'Date'
    @sap.label : 'Gültig bis'
    @sap.quickinfo : 'Gültigkeitsende der Identifikationsnummer'
    ValidityEndDate : Date;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Berechtigungsgruppe'
    AuthorizationGroup : String(4);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  @sap.label : 'Branche'
  entity A_BuPaIndustry {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Branche'
    key IndustrySector : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Branchensystem'
    key IndustrySystemType : String(4) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Geschäftspartner'
    @sap.quickinfo : 'Geschäftspartnernummer'
    key BusinessPartner : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Standardbranche'
    @sap.quickinfo : 'Branche ist Standardbranche im Branchensystem'
    IsStandardIndustry : String(1);
    @sap.label : 'Bezeichnung'
    IndustryKeyDescription : String(100);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Geschäftspartner'
  entity A_BusinessPartner {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Geschäftspartner'
    @sap.quickinfo : 'Geschäftspartnernummer'
    key BusinessPartner : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Debitor'
    @sap.quickinfo : 'Debitorennummer'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    Customer : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Lieferant'
    @sap.quickinfo : 'Kontonummer des Lieferanten bzw. Kreditors'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    Supplier : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Akademischer Titel 1'
    @sap.quickinfo : 'Akademischer Titel: Schlüssel'
    AcademicTitle : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Berechtigungsgruppe'
    AuthorizationGroup : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Geschäftspartnertyp'
    BusinessPartnerCategory : String(1);
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    BusinessPartnerFullName : String(81);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Gruppierung'
    @sap.quickinfo : 'Geschäftspartnergruppierung'
    BusinessPartnerGrouping : String(4);
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    BusinessPartnerName : String(81);
    @sap.label : 'GP-GUID'
    @sap.quickinfo : 'GUID eines Geschäftspartners'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    BusinessPartnerUUID : UUID;
    @sap.label : 'Korrespondenzsprache'
    @sap.quickinfo : 'Geschäftspartner: Korrespondenzsprache'
    CorrespondenceLanguage : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Angelegt von'
    @sap.quickinfo : 'Benutzer, der das Objekt angelegt hat'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CreatedByUser : String(12);
    @sap.display.format : 'Date'
    @sap.label : 'Angelegt am'
    @sap.quickinfo : 'Datum, an dem das Objekt angelegt wurde'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CreationDate : Date;
    @sap.label : 'Angelegt um'
    @sap.quickinfo : 'Uhrzeit, zu der das Objekt angelegt wurde'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CreationTime : Time;
    @sap.label : 'Vorname'
    @sap.quickinfo : 'Vorname des Geschäftspartners (Person)'
    FirstName : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Anrede'
    @sap.quickinfo : 'Anredeschlüssel'
    FormOfAddress : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Branche'
    Industry : String(10);
    @sap.display.format : 'NonNegative'
    @sap.label : 'Int. Lokationsnr. 1'
    @sap.quickinfo : 'Internationale Lokationsnummer (Teil 1)'
    InternationalLocationNumber1 : String(7);
    @sap.display.format : 'NonNegative'
    @sap.label : 'Int. Lokationsnr. 2'
    @sap.quickinfo : 'Internationale Lokationsnummer (Teil 2)'
    InternationalLocationNumber2 : String(5);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Weiblich'
    @sap.quickinfo : 'Auswahl: Geschäftspartner ist weiblich'
    IsFemale : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Männlich'
    @sap.quickinfo : 'Auswahl: Geschäftspartner ist männlich'
    IsMale : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Natürliche Person'
    @sap.quickinfo : 'Geschäftspartner gilt steuerrechlich als natürliche Person'
    IsNaturalPerson : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Unbekannt'
    @sap.quickinfo : 'Auswahl: Geschlecht des Geschäftspartners ist unbekannt'
    IsSexUnknown : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Geschlecht'
    @sap.quickinfo : 'Geschlecht des Geschäftspartners (Person)'
    GenderCodeName : String(1);
    @sap.label : 'Sprache'
    @sap.quickinfo : 'Geschäftspartner: Sprache'
    Language : String(2);
    @sap.display.format : 'Date'
    @sap.label : 'Geändert am'
    @sap.quickinfo : 'Datum, an dem das Objekt zuletzt geändert wurde'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    LastChangeDate : Date;
    @sap.label : 'Geändert um'
    @sap.quickinfo : 'Uhrzeit, an der das Objekt zuletzt geändert wurde'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    LastChangeTime : Time;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Geändert von'
    @sap.quickinfo : 'Benutzer, der das Objekt zuletzt geändert hat'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    LastChangedByUser : String(12);
    @sap.label : 'Nachname'
    @sap.quickinfo : 'Nachname des Geschäftspartners (Person)'
    LastName : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Rechtsform'
    @sap.quickinfo : 'GP: Rechtsform der Organisation'
    LegalForm : String(2);
    @sap.label : 'Name 1'
    @sap.quickinfo : 'Name 1 der Organisation'
    OrganizationBPName1 : String(40);
    @sap.label : 'Name 2'
    @sap.quickinfo : 'Name 2 der Organisation'
    OrganizationBPName2 : String(40);
    @sap.label : 'Name 3'
    @sap.quickinfo : 'Name 3 der Organisation'
    OrganizationBPName3 : String(40);
    @sap.label : 'Name 4'
    @sap.quickinfo : 'Name 4 der Organisation'
    OrganizationBPName4 : String(40);
    @sap.display.format : 'Date'
    @sap.label : 'Gründungsdatum'
    @sap.quickinfo : 'Gründungsdatum der Organisation'
    OrganizationFoundationDate : Date;
    @sap.display.format : 'Date'
    @sap.label : 'Liquidationsdatum'
    @sap.quickinfo : 'Liquidationsdatum der Organisation'
    OrganizationLiquidationDate : Date;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Suchbegriff 1'
    @sap.quickinfo : 'Suchbegriff 1 zum Geschäftspartner'
    SearchTerm1 : String(20);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Suchbegriff 2'
    @sap.quickinfo : 'Suchbegriff 2 zum Geschäftspartner'
    SearchTerm2 : String(20);
    @sap.label : '2. Nachname'
    @sap.quickinfo : 'Zweiter Nachname der Person'
    AdditionalLastName : String(40);
    @sap.display.format : 'Date'
    @sap.label : 'Geburtsdatum'
    @sap.quickinfo : 'Geburtsdatum des Geschäftspartners'
    BirthDate : Date;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Status Geburtsdatum'
    @sap.quickinfo : 'Geburtsdatum: Status'
    BusinessPartnerBirthDateStatus : String(1);
    @sap.label : 'Geburtsort'
    @sap.quickinfo : 'Geburtsort des Geschäftspartners'
    BusinessPartnerBirthplaceName : String(40);
    @sap.display.format : 'Date'
    @sap.label : 'Sterbedatum'
    @sap.quickinfo : 'Sterbedatum des Geschäftspartners'
    BusinessPartnerDeathDate : Date;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Zentrale Sperre'
    @sap.quickinfo : 'Zentrale Sperre für den Geschäftspartner'
    BusinessPartnerIsBlocked : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Geschäftspartnerart'
    BusinessPartnerType : String(4);
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    ETag : String(26);
    @sap.label : 'Name 1'
    @sap.quickinfo : 'Name 1 (Gruppe)'
    GroupBusinessPartnerName1 : String(40);
    @sap.label : 'Name 2'
    @sap.quickinfo : 'Name 2 (Gruppe)'
    GroupBusinessPartnerName2 : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Adreßnummer'
    @sap.quickinfo : 'Adressnummer'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    IndependentAddressID : String(10);
    @sap.display.format : 'NonNegative'
    @sap.label : 'Prüfziffer'
    @sap.quickinfo : 'Prüfziffer der internationalen Lokationsnummer'
    InternationalLocationNumber3 : String(1);
    @sap.label : '2. Vorname'
    @sap.quickinfo : 'Mittlerer Name oder zweiter Vorname der Person'
    MiddleName : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Land/Reg. f. Aufber.'
    @sap.quickinfo : 'Land/Region für Namensaufbereitungsregel'
    NameCountry : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Format Namensaufb.'
    @sap.quickinfo : 'Format für die Namensaufbereitung'
    NameFormat : String(2);
    @sap.label : 'Vollständiger Name'
    PersonFullName : String(80);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Personennummer'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    PersonNumber : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Archiviervormerkung'
    @sap.quickinfo : 'Zentrale Archiviervormerkung'
    IsMarkedForArchiving : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Ext. Partnernummer'
    @sap.quickinfo : 'Geschäftspartnernummer im externen System'
    BusinessPartnerIDByExtSystem : String(20);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Partnergesellsch.Nr.'
    @sap.quickinfo : 'Partner Gesellschaftsnummer'
    TradingPartner : String(6);
    to_BuPaIdentification : Association to many A_BuPaIdentification {  };
    to_BuPaIndustry : Association to many A_BuPaIndustry {  };
    to_BusinessPartnerAddress : Association to many A_BusinessPartnerAddress {  };
    to_BusinessPartnerBank : Association to many A_BusinessPartnerBank {  };
    to_BusinessPartnerContact : Association to many A_BusinessPartnerContact {  };
    to_BusinessPartnerRole : Association to many A_BusinessPartnerRole {  };
    to_BusinessPartnerTax : Association to many A_BusinessPartnerTaxNumber {  };
    to_Customer : Association to A_Customer {  };
    to_Supplier : Association to A_Supplier {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  @sap.label : 'Adresse'
  entity A_BusinessPartnerAddress {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Geschäftspartner'
    @sap.quickinfo : 'Geschäftspartnernummer'
    key BusinessPartner : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Adressnummer'
    key AddressID : String(10) not null;
    @odata.Type : 'Edm.DateTimeOffset'
    @sap.label : 'Gültig ab'
    @sap.quickinfo : 'Gültigkeitsbeginn einer Geschäftspartneradresse'
    ValidityStartDate : DateTime;
    @odata.Type : 'Edm.DateTimeOffset'
    @sap.label : 'Gültig bis'
    @sap.quickinfo : 'Gültigkeitsende einer Geschäftspartneradresse'
    ValidityEndDate : DateTime;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Berechtigungsgruppe'
    AuthorizationGroup : String(4);
    @sap.label : 'GUID einer Geschäftspartneradresse'
    @sap.heading : ''
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    AddressUUID : UUID;
    @sap.label : 'Straße 3'
    AdditionalStreetPrefixName : String(40);
    @sap.label : 'Straße 5'
    AdditionalStreetSuffixName : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Zeitzone'
    @sap.quickinfo : 'Zeitzone der Adresse'
    AddressTimeZone : String(6);
    @sap.label : 'c/o'
    @sap.quickinfo : 'c/o-Name'
    CareOfName : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Ortsnummer'
    @sap.quickinfo : 'Codierung des Orts für Orts- und Straßendatei'
    CityCode : String(12);
    @sap.label : 'Ort'
    CityName : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Firmenpostleitzahl'
    @sap.quickinfo : 'Postleitzahl der Firma (bei Großkunden)'
    CompanyPostalCode : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Länder-/RegSchlüssel'
    @sap.quickinfo : 'Länder-/Regionenschlüssel'
    Country : String(3);
    @sap.label : 'Bezirk'
    @sap.quickinfo : 'Bezirk (US: County)'
    County : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Zustelldienstnummer'
    @sap.quickinfo : 'Nummer des Zustelldienstes'
    DeliveryServiceNumber : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Zustelldienstart'
    @sap.quickinfo : 'Art des Zustelldienstes'
    DeliveryServiceTypeCode : String(4);
    @sap.label : 'Ortsteil'
    District : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Anrede'
    @sap.quickinfo : 'Anredeschlüssel'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    FormOfAddress : String(4);
    @sap.label : 'Vollständiger Name'
    @sap.quickinfo : 'Vollst. Name eines Beteiligten (GP, OrgEinheit, DokAdresse)'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    FullName : String(80);
    @sap.label : 'Abw. Wohnort'
    @sap.quickinfo : 'Wohnort (abweichend vom postalischen Ort)'
    HomeCityName : String(40);
    @sap.label : 'Hausnummer'
    HouseNumber : String(10);
    @sap.label : 'Zusatz'
    @sap.quickinfo : 'Ergänzung zur Hausnummer'
    HouseNumberSupplementText : String(10);
    @sap.label : 'Sprachenschlüssel'
    Language : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Postfach'
    POBox : String(10);
    @sap.label : 'Postfach-Ort'
    @sap.quickinfo : 'Ort des Postfachs'
    POBoxDeviatingCityName : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Land/Reg. Postfach'
    @sap.quickinfo : 'Land/Region zum Postfach'
    POBoxDeviatingCountry : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Region zum Postfach'
    @sap.quickinfo : 'Region zum Postfach (Bundesstaat, Bundesland, Provinz, ...)'
    POBoxDeviatingRegion : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Postfach ohne Nr.'
    @sap.quickinfo : 'Kennzeichen: Postfachangabe ohne Nummer'
    POBoxIsWithoutNumber : Boolean;
    @sap.label : 'Postfachstation'
    @sap.quickinfo : 'Postfachstation (PO Box Lobby)'
    POBoxLobbyName : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'PLZ Postfach'
    @sap.quickinfo : 'Postleitzahl des Postfachs'
    POBoxPostalCode : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Personennummer'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    Person : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Postleitzahl'
    @sap.quickinfo : 'Postleitzahl des Orts'
    PostalCode : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kommunikationsart'
    @sap.quickinfo : 'Kommunikationsart (Schlüssel) (Business Address Services)'
    PrfrdCommMediumType : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Region'
    @sap.quickinfo : 'Region (Bundesstaat, Bundesland, Provinz, Grafschaft)'
    Region : String(3);
    @sap.label : 'Straße'
    StreetName : String(60);
    @sap.label : 'Straße 2'
    StreetPrefixName : String(40);
    @sap.label : 'Straße 4'
    StreetSuffixName : String(40);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuerstandort'
    TaxJurisdiction : String(15);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Transportzone'
    @sap.quickinfo : 'Transportzone, in die bzw. aus der geliefert wird'
    TransportZone : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Externe Adressnummer'
    @sap.quickinfo : 'Adressnummer im fremden System'
    AddressIDByExternalSystem : String(20);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kreiscode'
    @sap.quickinfo : 'Kreiscode für Kreis'
    CountyCode : String(8);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Stadtcode'
    @sap.quickinfo : 'Stadtcode für Stadt'
    TownshipCode : String(8);
    @sap.label : 'Stadt'
    TownshipName : String(40);
    to_AddressUsage : Association to many A_BuPaAddressUsage {  };
    to_EmailAddress : Association to many A_AddressEmailAddress {  };
    to_FaxNumber : Association to many A_AddressFaxNumber {  };
    to_MobilePhoneNumber : Association to many A_AddressPhoneNumber {  };
    to_PhoneNumber : Association to many A_AddressPhoneNumber {  };
    to_URLAddress : Association to many A_AddressHomePageURL {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  @sap.label : 'Bank'
  entity A_BusinessPartnerBank {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Geschäftspartner'
    @sap.quickinfo : 'Geschäftspartnernummer'
    key BusinessPartner : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Bankverbindungs-ID'
    key BankIdentification : String(4) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Bankland/-region'
    @sap.quickinfo : 'Länder-/Regionenschlüssel der Bank'
    BankCountryKey : String(3);
    @sap.label : 'Geldinstitut'
    @sap.quickinfo : 'Name des Geldinstituts'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    BankName : String(60);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Bankschlüssel'
    BankNumber : String(15);
    @sap.display.format : 'UpperCase'
    @sap.label : 'SWIFT/BIC'
    @sap.quickinfo : 'SWIFT/BIC für internationale Zahlungen'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    SWIFTCode : String(11);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Bankenkontr.schl.'
    @sap.quickinfo : 'Bankenkontrollschlüssel'
    BankControlKey : String(2);
    @sap.label : 'Kontoinhaber'
    @sap.quickinfo : 'Name des Kontoinhabers'
    BankAccountHolderName : String(60);
    @sap.label : 'Kontobezeichnung'
    @sap.quickinfo : 'Bezeichnung der Bankverbindung'
    BankAccountName : String(40);
    @odata.Type : 'Edm.DateTimeOffset'
    @sap.label : 'Gültig ab'
    @sap.quickinfo : 'Gültigkeitsbeginn einer Geschäftspartner-Bankverbindung'
    ValidityStartDate : DateTime;
    @odata.Type : 'Edm.DateTimeOffset'
    @sap.label : 'Gültig bis'
    @sap.quickinfo : 'Gültigkeitsende einer Geschäftspartner-Bankverbindung'
    ValidityEndDate : DateTime;
    @sap.display.format : 'UpperCase'
    @sap.label : 'IBAN'
    @sap.quickinfo : 'IBAN (International Bank Account Number)'
    IBAN : String(34);
    @sap.display.format : 'Date'
    @sap.label : 'IBAN gültig ab'
    @sap.quickinfo : 'Gültigkeitsbeginn der IBAN'
    IBANValidityStartDate : Date;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Bankkonto'
    @sap.quickinfo : 'Bankkontonummer'
    BankAccount : String(18);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Referenzangabe'
    @sap.quickinfo : 'Referenzangabe zur Bankverbindung'
    BankAccountReferenceText : String(20);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Einzugserm.'
    @sap.quickinfo : 'Kennzeichen: Einzugsermächtigung'
    CollectionAuthInd : Boolean;
    @sap.label : 'Ort'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CityName : String(35);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Berechtigungsgruppe'
    AuthorizationGroup : String(4);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  @sap.label : 'Kontakt'
  entity A_BusinessPartnerContact {
    @sap.display.format : 'UpperCase'
    @sap.label : 'GP-Beziehungsnummer'
    @sap.quickinfo : 'Geschäftspartner-Beziehungsnummer'
    key RelationshipNumber : String(12) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Geschäftspartner'
    @sap.quickinfo : 'Geschäftspartnernummer'
    key BusinessPartnerCompany : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Geschäftspartner'
    @sap.quickinfo : 'Geschäftspartnernummer'
    key BusinessPartnerPerson : String(10) not null;
    @sap.display.format : 'Date'
    @sap.label : 'Gültig bis'
    @sap.quickinfo : 'Gültigkeitsdatum (gültig bis)'
    key ValidityEndDate : Date not null;
    @sap.display.format : 'Date'
    @sap.label : 'Gültig ab'
    @sap.quickinfo : 'Gültigkeitsdatum (gültig ab)'
    ValidityStartDate : Date;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Standard'
    @sap.quickinfo : 'Standardbeziehung'
    IsStandardRelationship : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Beziehungstyp'
    @sap.quickinfo : 'Geschäftspartner-Beziehungstyp'
    RelationshipCategory : String(6);
    to_ContactAddress : Association to many A_BPContactToAddress {  };
    to_ContactRelationship : Association to A_BPContactToFuncAndDept {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Rolle'
  entity A_BusinessPartnerRole {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Geschäftspartner'
    @sap.quickinfo : 'Geschäftspartnernummer'
    key BusinessPartner : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'GP-Rolle'
    key BusinessPartnerRole : String(6) not null;
    @odata.Type : 'Edm.DateTimeOffset'
    @sap.label : 'Gültig ab'
    @sap.quickinfo : 'Gültigkeitsbeginn einer GP-Rolle'
    ValidFrom : DateTime;
    @odata.Type : 'Edm.DateTimeOffset'
    @sap.label : 'Gültig bis'
    @sap.quickinfo : 'Gültigkeitsende einer GP-Rolle'
    ValidTo : DateTime;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Berechtigungsgruppe'
    AuthorizationGroup : String(4);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  @sap.label : 'Steuernummer'
  entity A_BusinessPartnerTaxNumber {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Geschäftspartner'
    @sap.quickinfo : 'Geschäftspartnernummer'
    key BusinessPartner : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuernummertyp'
    @sap.quickinfo : 'Steuernummerntyp'
    key BPTaxType : String(4) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuernummer'
    @sap.quickinfo : 'Steuernummer zum Geschäftspartner'
    BPTaxNumber : String(20);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuernummer'
    @sap.quickinfo : 'Steuernummer des Geschäftspartners'
    BPTaxLongNumber : String(60);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Berechtigungsgruppe'
    AuthorizationGroup : String(4);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Kunde'
  entity A_Customer {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Debitor'
    @sap.quickinfo : 'Debitorennummer'
    key Customer : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Berechtigung'
    @sap.quickinfo : 'Berechtigungsgruppe'
    AuthorizationGroup : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Fakturasperre'
    @sap.quickinfo : 'Zentrale Fakturasperre für Debitor'
    BillingIsBlockedForCustomer : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Angelegt von'
    @sap.quickinfo : 'Name des Sachbearbeiters, der das Objekt hinzugefügt hat'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CreatedByUser : String(12);
    @sap.display.format : 'Date'
    @sap.label : 'Angelegt am'
    @sap.quickinfo : 'Datum, an dem der Satz hinzugefügt wurde'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CreationDate : Date;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kontengruppe'
    @sap.quickinfo : 'Kontengruppe Debitor'
    CustomerAccountGroup : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kundenklassifiz.'
    @sap.quickinfo : 'Kundenklassifizierung'
    CustomerClassification : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kundenname'
    @sap.quickinfo : 'Vollständiger Name des Kunden'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CustomerFullName : String(220);
    @sap.label : 'Name des Kunden'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CustomerName : String(80);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Liefersperre'
    @sap.quickinfo : 'Zentrale Liefersperre für Debitor'
    DeliveryIsBlocked : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Natürliche Person'
    NFPartnerIsNaturalPerson : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Auftragssperre'
    @sap.quickinfo : 'Zentrale Auftragssperre für Debitor'
    OrderIsBlockedForCustomer : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Buchungssperre'
    @sap.quickinfo : 'Zentrale Buchungssperre'
    PostingIsBlocked : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Lieferant'
    @sap.quickinfo : 'Kontonummer des Lieferanten bzw. Kreditors'
    Supplier : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Konzernschlüssel'
    CustomerCorporateGroup : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Fisk. Anschrift'
    @sap.quickinfo : 'Kontonummer des Stammsatzes mit der fiskalischen Anschrift'
    FiscalAddress : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Branche'
    @sap.quickinfo : 'Branchenschlüssel'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    Industry : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Branchencode 1'
    IndustryCode1 : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Branchencode 2'
    IndustryCode2 : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Branchencode 3'
    IndustryCode3 : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Branchencode 4'
    IndustryCode4 : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Branchencode 5'
    IndustryCode5 : String(10);
    @sap.display.format : 'NonNegative'
    @sap.label : 'Int. Lokationsnr. 1'
    @sap.quickinfo : 'Internationale Lokationsnummer (Teil 1)'
    InternationalLocationNumber1 : String(7);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Nielsenbezirk'
    @sap.quickinfo : 'Nielsen-Bezirk'
    NielsenRegion : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuerart'
    ResponsibleType : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuernummer 1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    TaxNumber1 : String(16);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuernummer 2'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    TaxNumber2 : String(11);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuernummer 3'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    TaxNumber3 : String(18);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuernummer 4'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    TaxNumber4 : String(18);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuernummer 5'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    TaxNumber5 : String(60);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuernummertyp'
    TaxNumberType : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Umsatzsteuer-Id.Nr'
    @sap.quickinfo : 'Umsatzsteuer-Identifikationsnummer'
    VATRegistration : String(20);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Löschvormerk.'
    @sap.quickinfo : 'Zentrale Löschvormerkung für Stammsatz'
    DeletionIndicator : Boolean;
    @sap.label : 'Expressbahnhof'
    ExpressTrainStationName : String(25);
    @sap.label : 'Bahnhof'
    @sap.quickinfo : 'Bahnstation'
    TrainStationName : String(25);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Orts-Code'
    CityCode : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'County Code'
    County : String(3);
    to_CustomerCompany : Association to many A_CustomerCompany {  };
    to_CustomerSalesArea : Association to many A_CustomerSalesArea {  };
    to_CustomerTaxGrouping : Association to many A_CustomerTaxGrouping {  };
    to_CustomerText : Association to many A_CustomerText {  };
    to_CustomerUnloadingPoint : Association to many A_CustomerUnloadingPoint {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Kundenunternehmen'
  entity A_CustomerCompany {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Debitor'
    @sap.quickinfo : 'Debitorennummer'
    key Customer : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Buchungskreis'
    key CompanyCode : String(4) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Toleranzgruppe'
    @sap.quickinfo : 'Toleranzgruppe für den Geschäftspartner/Sachkonto'
    APARToleranceGroup : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Konto beim Debitor'
    @sap.quickinfo : 'Unsere Kontonummer beim Debitor'
    AccountByCustomer : String(12);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sachb.-Kürzel'
    @sap.quickinfo : 'Kürzel des Buchhaltungssachbearbeiters'
    AccountingClerk : String(2);
    @sap.label : 'Telefax Sachbearbei.'
    @sap.quickinfo : 'Telefaxnummer des Sachbearbeiters beim Geschäftspartner'
    AccountingClerkFaxNumber : String(31);
    @sap.label : 'Internetadr. Sachb.'
    @sap.quickinfo : 'Internetadresse des Sachbearbeiters beim Geschäftspartner'
    AccountingClerkInternetAddress : String(130);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Telefon Sachbearbei.'
    @sap.quickinfo : 'Telefonnummer des Sachbearbeiters beim Geschäftspartner'
    AccountingClerkPhoneNumber : String(30);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Abw.Zahlungsregul.'
    @sap.quickinfo : 'Kontonummer eines abweichenden Zahlungsregulierers'
    AlternativePayerAccount : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Berechtigung'
    @sap.quickinfo : 'Berechtigungsgruppe'
    AuthorizationGroup : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sammelr.Variante'
    @sap.quickinfo : 'Sammelrechnungs-Variante'
    CollectiveInvoiceVariant : String(1);
    @sap.label : 'Kontovermerk'
    @sap.quickinfo : 'Vermerk'
    CustomerAccountNote : String(30);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Zentrale'
    @sap.quickinfo : 'Kontonummer der Zentrale (bei Filialkonten)'
    CustomerHeadOffice : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Verrechn. mit Kred.'
    @sap.quickinfo : 'Kennzeichen: Verrechnung zwischen Debitor und Kreditor ?'
    CustomerSupplierClearingIsUsed : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Hausbank'
    @sap.quickinfo : 'Kurzschlüssel für eine Hausbank'
    HouseBank : String(5);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Zinskennzeichen'
    InterestCalculationCode : String(2);
    @sap.display.format : 'Date'
    @sap.label : 'Ltz.Stichtag'
    @sap.quickinfo : 'Stichtag der letzten Verzinsung'
    InterestCalculationDate : Date;
    @sap.display.format : 'NonNegative'
    @sap.label : 'Verz.Rhythmus'
    @sap.quickinfo : 'Zinsrhythmus in Monaten'
    IntrstCalcFrequencyInMonths : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Dezentrale Verarb.'
    @sap.quickinfo : 'Kennzeichen: Dezentrale Verarbeitung ?'
    IsToBeLocallyProcessed : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Einzelzahlung'
    @sap.quickinfo : 'Kennzeichnen: Alle Posten einzeln bezahlen ?'
    ItemIsToBePaidSeparately : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'SortierSchlüssel'
    @sap.quickinfo : 'Schlüssel für die Sortierung nach Zuordnungsnummern'
    LayoutSortingRule : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Zahlungssperre'
    @sap.quickinfo : 'Sperrschlüssel für Zahlung'
    PaymentBlockingReason : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Zahlwege'
    @sap.quickinfo : 'Liste der Zahlwege, die zu berücksichtigen sind'
    PaymentMethodsList : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Zahlungsbedingung'
    @sap.quickinfo : 'Zahlungsbedingungsschlüssel'
    PaymentTerms : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Zahlungsavis per EDI'
    @sap.quickinfo : 'Kennzeichen: Zahlungsavise per EDI versenden'
    PaytAdviceIsSentbyEDI : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'BuSperre BuKr'
    @sap.quickinfo : 'Buchungssperre für Buchungskreis'
    PhysicalInventoryBlockInd : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Abstimmkonto'
    @sap.quickinfo : 'Abstimmkonto in der Hauptbuchhaltung'
    ReconciliationAccount : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Aufz. Zahlverhalt.'
    @sap.quickinfo : 'Kennzeichen: Zahlungsverhalten aufzeichnen ?'
    RecordPaymentHistoryIndicator : Boolean;
    @sap.label : 'Sachb.beim Debitor'
    @sap.quickinfo : 'Sachbearbeiter beim Debitor'
    UserAtCustomer : String(15);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Löschvorm. BuKr'
    @sap.quickinfo : 'Löschvormerkung für Stammsatz (Buchungskreisebene)'
    DeletionIndicator : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Finanzdispogruppe'
    @sap.quickinfo : 'Finanzdispositionsgruppe'
    CashPlanningGroup : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Urlaubsvereinbarung'
    @sap.quickinfo : 'Kurzschlüssel für eine Urlaubsvereinbarung'
    KnownOrNegotiatedLeave : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Wertberichtigung'
    @sap.quickinfo : 'Wertberichtigungschlüssel'
    ValueAdjustmentKey : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kontengruppe'
    @sap.quickinfo : 'Kontengruppe Debitor'
    CustomerAccountGroup : String(4);
    to_CompanyText : Association to many A_CustomerCompanyText {  };
    to_CustomerDunning : Association to many A_CustomerDunning {  };
    to_WithHoldingTax : Association to many A_CustomerWithHoldingTax {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  @sap.label : 'Text für Kundenunternehmen'
  entity A_CustomerCompanyText {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Debitor'
    @sap.quickinfo : 'Debitorennummer'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key Customer : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Buchungskreis'
    key CompanyCode : String(4) not null;
    @sap.label : 'Sprache'
    @sap.quickinfo : 'Sprachenschlüssel'
    key Language : String(2) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Text-ID'
    key LongTextID : String(4) not null;
    @sap.label : 'Zeichenfolge'
    @sap.heading : ''
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    LongText : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  @sap.label : 'Mahnung Kunde'
  entity A_CustomerDunning {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Debitor'
    @sap.quickinfo : 'Debitorennummer'
    key Customer : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Buchungskreis'
    key CompanyCode : String(4) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Mahnbereich'
    key DunningArea : String(2) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Mahnsperre'
    DunningBlock : String(1);
    @sap.display.format : 'NonNegative'
    @sap.label : 'Mahnstufe'
    DunningLevel : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Mahnverfahren'
    DunningProcedure : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Mahnempfänger'
    @sap.quickinfo : 'Kontonummer des Mahnempfängers'
    DunningRecipient : String(10);
    @sap.display.format : 'Date'
    @sap.label : 'Letzte Mahnung'
    @sap.quickinfo : 'Datum der letzten Mahnung'
    LastDunnedOn : Date;
    @sap.display.format : 'Date'
    @sap.label : 'Ger.Mahnverf. vom'
    @sap.quickinfo : 'Datum des gerichtlichen Mahnverfahrens'
    LegDunningProcedureOn : Date;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sachbearb.Mahnung'
    @sap.quickinfo : 'Sachbearbeiter Mahnen'
    DunningClerk : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Berechtigung'
    @sap.quickinfo : 'Berechtigungsgruppe'
    AuthorizationGroup : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kontengruppe'
    @sap.quickinfo : 'Kontengruppe Debitor'
    CustomerAccountGroup : String(4);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Vertriebsbereich'
  entity A_CustomerSalesArea {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Debitor'
    @sap.quickinfo : 'Debitorennummer'
    key Customer : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Verkaufsorganisation'
    key SalesOrganization : String(4) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Vertriebsweg'
    key DistributionChannel : String(2) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sparte'
    key Division : String(2) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Konto beim Debitor'
    @sap.quickinfo : 'Unsere Kontonummer beim Kunden oder Lieferanten'
    AccountByCustomer : String(12);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Berechtigungsgruppe'
    AuthorizationGroup : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'FakSperre VtBer'
    @sap.quickinfo : 'Fakturasperre für Debitor (Vertriebsebene)'
    BillingIsBlockedForCustomer : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Komplettlieferung'
    @sap.quickinfo : 'Vollieferung pro Auftrag vorgeschrieben?'
    CompleteDeliveryIsDefined : Boolean;
    @sap.label : 'Währung'
    @sap.semantics : 'currency-code'
    Currency : String(5);
    @sap.display.format : 'UpperCase'
    @sap.label : 'ABC-Klassifizierung'
    @sap.quickinfo : 'Kundenklassifizierung (ABC-Analyse)'
    CustomerABCClassification : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kontierungsgrp.Kunde'
    @sap.quickinfo : 'Kontierungsgruppe für diesen Kunden'
    CustomerAccountAssignmentGroup : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kundengruppe'
    CustomerGroup : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Zahlungsbedingung'
    @sap.quickinfo : 'Zahlungsbedingungsschlüssel'
    CustomerPaymentTerms : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kundenpreisgruppe'
    CustomerPriceGroup : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kundenschema'
    @sap.quickinfo : 'Kundenklassifikation für Kalkulationsschemaermittlung'
    CustomerPricingProcedure : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'LiefSperreVtBer'
    @sap.quickinfo : 'Liefersperre für Debitor (Vertriebsebene)'
    DeliveryIsBlockedForCustomer : String(2);
    @sap.display.format : 'NonNegative'
    @sap.label : 'Lieferpriorität'
    DeliveryPriority : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Incoterms'
    @sap.quickinfo : 'Incoterms Teil 1'
    IncotermsClassification : String(3);
    @sap.label : 'Incoterms-Ort 2'
    IncotermsLocation2 : String(70);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Incoterms-Version'
    IncotermsVersion : String(4);
    @sap.label : 'Incoterms-Ort 1'
    IncotermsLocation1 : String(70);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Löschvorm.VtBer'
    @sap.quickinfo : 'Löschvormerkung für Debitor (Vertriebsebene)'
    DeletionIndicator : Boolean;
    @sap.label : 'Incoterms Teil 2'
    IncotermsTransferLocation : String(28);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Rechnungstermine'
    @sap.quickinfo : 'Rechnungstermine (Kalenderidentifikation)'
    InvoiceDate : String(2);
    @sap.display.format : 'NonNegative'
    @sap.label : 'Auftr.Wahrscheinl'
    @sap.quickinfo : 'Auftragswahrscheinlichkeit der Position'
    ItemOrderProbabilityInPercent : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'AuftrZusammenführung'
    @sap.quickinfo : 'Kennzeichen Auftragszusammenführung'
    OrderCombinationIsAllowed : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'AufSperre VtBer'
    @sap.quickinfo : 'Auftragssperre für Debitor (Vertriebsbereich)'
    OrderIsBlockedForCustomer : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Teillieferung/Pos.'
    @sap.quickinfo : 'Teillieferung auf Positionsebene'
    PartialDeliveryIsAllowed : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Preislistentyp'
    PriceListType : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Verkäufergruppe'
    SalesGroup : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Verkaufsbüro'
    SalesOffice : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Versandbedingung'
    ShippingCondition : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Auslieferungswerk'
    @sap.quickinfo : 'Auslieferungswerk (eigen oder fremd)'
    SupplyingPlant : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kundenbezirk'
    SalesDistrict : String(6);
    @sap.display.format : 'UpperCase'
    @sap.label : 'RechnListentermine'
    @sap.quickinfo : 'Rechnungslistentermine (Kalenderidentifikation)'
    InvoiceListSchedule : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kurstyp'
    ExchangeRateType : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kundengruppe 1'
    AdditionalCustomerGroup1 : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kundengruppe 2'
    AdditionalCustomerGroup2 : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kundengruppe 3'
    AdditionalCustomerGroup3 : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kundengruppe 4'
    AdditionalCustomerGroup4 : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kundengruppe 5'
    AdditionalCustomerGroup5 : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Absicherungsschema'
    @sap.quickinfo : 'Kundenabsicherungsschema'
    PaymentGuaranteeProcedure : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kontengruppe'
    @sap.quickinfo : 'Kontengruppe Debitor'
    CustomerAccountGroup : String(4);
    to_PartnerFunction : Association to many A_CustSalesPartnerFunc {  };
    to_SalesAreaTax : Association to many A_CustomerSalesAreaTax {  };
    to_SalesAreaText : Association to many A_CustomerSalesAreaText {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Vertriebsbereichssteuer'
  entity A_CustomerSalesAreaTax {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Debitor'
    @sap.quickinfo : 'Debitorennummer'
    key Customer : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Verkaufsorganisation'
    key SalesOrganization : String(4) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Vertriebsweg Kun/Mat'
    @sap.quickinfo : 'Vertriebsweg Kunden- und Materialstamm'
    key DistributionChannel : String(2) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sparte'
    key Division : String(2) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Abgangsland/-region'
    @sap.quickinfo : 'Abgangsland/-region (aus dem/der die Ware versandt wird)'
    key DepartureCountry : String(3) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuertyp'
    @sap.quickinfo : 'Steuertyp (sales tax, federal sales tax,...)'
    key CustomerTaxCategory : String(4) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuerklassifikation'
    @sap.quickinfo : 'Steuerklassifikation Debitor'
    CustomerTaxClassification : String(1);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  @sap.label : 'Text für Kundenvertriebsbereich'
  entity A_CustomerSalesAreaText {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Debitor'
    @sap.quickinfo : 'Debitorennummer'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key Customer : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Verkaufsorganisation'
    key SalesOrganization : String(4) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Vertriebsweg'
    key DistributionChannel : String(2) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sparte'
    key Division : String(2) not null;
    @sap.label : 'Sprache'
    @sap.quickinfo : 'Sprachenschlüssel'
    key Language : String(2) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Text-ID'
    key LongTextID : String(4) not null;
    @sap.label : 'Zeichenfolge'
    @sap.heading : ''
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    LongText : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Steuergruppierung für Kunden'
  entity A_CustomerTaxGrouping {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Debitor'
    @sap.quickinfo : 'Debitorennummer'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key Customer : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuerkategorie'
    @sap.quickinfo : 'Kategorisierungskennzeichen für Steuerkennzeichen'
    key CustomerTaxGroupingCode : String(3) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Nr.Befr.-Lizenz'
    @sap.quickinfo : 'Nummer der Befreiungslizenz'
    CustTaxGrpExemptionCertificate : String(15);
    @sap.label : 'Freibetragssatz'
    CustTaxGroupExemptionRate : Decimal(5, 2);
    @sap.display.format : 'Date'
    @sap.label : 'Befreit ab'
    @sap.quickinfo : 'Startdatum der Befreiung'
    CustTaxGroupExemptionStartDate : Date;
    @sap.display.format : 'Date'
    @sap.label : 'Befreit bis'
    @sap.quickinfo : 'Enddatum der Befreiung'
    CustTaxGroupExemptionEndDate : Date;
    @sap.display.format : 'Date'
    @sap.label : 'Steuerpfl. ab'
    @sap.quickinfo : 'Steuerpflichtig ab'
    CustTaxGroupSubjectedStartDate : Date;
    @sap.display.format : 'Date'
    @sap.label : 'Steuerpfl. bis'
    @sap.quickinfo : 'Steuerpflichtig bis'
    CustTaxGroupSubjectedEndDate : Date;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  @sap.label : 'Kundentext'
  entity A_CustomerText {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Debitor'
    @sap.quickinfo : 'Debitorennummer'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key Customer : String(10) not null;
    @sap.label : 'Sprache'
    @sap.quickinfo : 'Sprachenschlüssel'
    key Language : String(2) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Text-ID'
    key LongTextID : String(4) not null;
    @sap.label : 'Zeichenfolge'
    @sap.heading : ''
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    LongText : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  @sap.label : 'Kundenabladestelle'
  entity A_CustomerUnloadingPoint {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Debitor'
    @sap.quickinfo : 'Debitorennummer'
    key Customer : String(10) not null;
    @sap.label : 'Abladestelle'
    key UnloadingPointName : String(25) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kundenkalender'
    @sap.quickinfo : 'Fabrikkalender des Kunden'
    CustomerFactoryCalenderCode : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Warenannahmezeiten'
    @sap.quickinfo : 'Warenannahmezeiten-ID (Vorschlagsnummer)'
    BPGoodsReceivingHoursCode : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Defaultabladestelle'
    IsDfltBPUnloadingPoint : Boolean;
    @sap.label : 'Montag'
    @sap.quickinfo : 'Warenannahmezeiten: Montagvormittag ab...'
    MondayMorningOpeningTime : Time;
    @sap.label : 'Montag'
    @sap.quickinfo : 'Warenannahmezeiten: Montagvormittag bis ...'
    MondayMorningClosingTime : Time;
    @sap.label : 'Montag'
    @sap.quickinfo : 'Warenannahmezeiten: Montagnachmittag ab ...'
    MondayAfternoonOpeningTime : Time;
    @sap.label : 'Montag'
    @sap.quickinfo : 'Warenannahmezeiten: Montagnachmittag bis ...'
    MondayAfternoonClosingTime : Time;
    @sap.label : 'Dienstag'
    @sap.quickinfo : 'Warenannahmezeiten: Dienstagvormittag ab...'
    TuesdayMorningOpeningTime : Time;
    @sap.label : 'Dienstag'
    @sap.quickinfo : 'Warenannahmezeiten: Dienstagvormittag bis ...'
    TuesdayMorningClosingTime : Time;
    @sap.label : 'Dienstag'
    @sap.quickinfo : 'Warenannahmezeiten: Dienstagnachmittag ab ...'
    TuesdayAfternoonOpeningTime : Time;
    @sap.label : 'Dienstag'
    @sap.quickinfo : 'Warenannahmezeiten: Dienstagnachmittag bis ...'
    TuesdayAfternoonClosingTime : Time;
    @sap.label : 'Mittwoch'
    @sap.quickinfo : 'Warenannahmezeiten: Mittwochvormittag ab...'
    WednesdayMorningOpeningTime : Time;
    @sap.label : 'Mittwoch'
    @sap.quickinfo : 'Warenannahmezeiten: Mittwochvormittag bis ...'
    WednesdayMorningClosingTime : Time;
    @sap.label : 'Mittwoch'
    @sap.quickinfo : 'Warenannahmezeiten: Mittwochnachmittag ab...'
    WednesdayAfternoonOpeningTime : Time;
    @sap.label : 'Mittwoch'
    @sap.quickinfo : 'Warenannahmezeiten: Mittwochnachmittag bis ...'
    WednesdayAfternoonClosingTime : Time;
    @sap.label : 'Donnerstag'
    @sap.quickinfo : 'Warenannahmezeiten: Donnerstagvormittag ab ...'
    ThursdayMorningOpeningTime : Time;
    @sap.label : 'Donnerstag'
    @sap.quickinfo : 'Warenannahmezeiten: Donnerstagvormittag bis ...'
    ThursdayMorningClosingTime : Time;
    @sap.label : 'Donnerstag'
    @sap.quickinfo : 'Warenannahmezeiten: Donnerstagnachmittag ab...'
    ThursdayAfternoonOpeningTime : Time;
    @sap.label : 'Donnerstag'
    @sap.quickinfo : 'Warenannahmezeiten: Donnerstagnachmittag bis ...'
    ThursdayAfternoonClosingTime : Time;
    @sap.label : 'Freitag'
    @sap.quickinfo : 'Warenannahmezeiten: Freitagvormittag ab ...'
    FridayMorningOpeningTime : Time;
    @sap.label : 'Freitag'
    @sap.quickinfo : 'Warenannahmezeiten: Freitagvormittag bis ...'
    FridayMorningClosingTime : Time;
    @sap.label : 'Freitag'
    @sap.quickinfo : 'Warenannahmezeiten: Freitagnachmittag ab ...'
    FridayAfternoonOpeningTime : Time;
    @sap.label : 'Freitag'
    @sap.quickinfo : 'Warenannahmezeiten: Freitagnachmittag bis ...'
    FridayAfternoonClosingTime : Time;
    @sap.label : 'Samstag'
    @sap.quickinfo : 'Warenannahmezeiten: Samstagvormittag ab...'
    SaturdayMorningOpeningTime : Time;
    @sap.label : 'Samstag'
    @sap.quickinfo : 'Warenannahmezeiten: Samstagvormittag bis ...'
    SaturdayMorningClosingTime : Time;
    @sap.label : 'Samstag'
    @sap.quickinfo : 'Warenannahmezeiten: Samstagnachmittag ab...'
    SaturdayAfternoonOpeningTime : Time;
    @sap.label : 'Samstag'
    @sap.quickinfo : 'Warenannahmezeiten: Samstagnachmittag bis ...'
    SaturdayAfternoonClosingTime : Time;
    @sap.label : 'Sonntag'
    @sap.quickinfo : 'Warenannahmezeiten: Sonntagvormittag ab...'
    SundayMorningOpeningTime : Time;
    @sap.label : 'Sonntag'
    @sap.quickinfo : 'Warenannahmezeiten: Sonntagvormittag bis ..'
    SundayMorningClosingTime : Time;
    @sap.label : 'Sonntag'
    @sap.quickinfo : 'Warenannahmezeiten: Sonntagnachmittag ab ...'
    SundayAfternoonOpeningTime : Time;
    @sap.label : 'Sonntag'
    @sap.quickinfo : 'Warenannahmezeiten: Sonntagnachmittag bis ...'
    SundayAfternoonClosingTime : Time;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  @sap.label : 'Quellensteuer'
  entity A_CustomerWithHoldingTax {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Debitor'
    @sap.quickinfo : 'Debitorennummer'
    key Customer : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Buchungskreis'
    key CompanyCode : String(4) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Quellensteuertyp'
    @sap.quickinfo : 'Kennzeichen für Quellensteuertyp'
    key WithholdingTaxType : String(2) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'QSt.Kennzeichen'
    @sap.quickinfo : 'Quellensteuerkennzeichen'
    WithholdingTaxCode : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'qst.abzugsberechtigt'
    @sap.quickinfo : 'Kennzeichen: quellensteuerabzugsberechtigt?'
    WithholdingTaxAgent : Boolean;
    @sap.display.format : 'Date'
    @sap.label : 'abzugsberechtigt ab'
    @sap.quickinfo : 'quellensteuerabzugsberechtigt ab'
    ObligationDateBegin : Date;
    @sap.display.format : 'Date'
    @sap.label : 'abzugsberechtigt bis'
    @sap.quickinfo : 'quellensteuerabzugsberechtigt bis'
    ObligationDateEnd : Date;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Qst.Nummer'
    @sap.quickinfo : 'Quellensteueridentifikationsnummer'
    WithholdingTaxNumber : String(16);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Befreiungsnummer'
    @sap.quickinfo : 'Nummer des Befreiungszertifikates'
    WithholdingTaxCertificate : String(25);
    @sap.label : 'Befreiungssatz'
    WithholdingTaxExmptPercent : Decimal(5, 2);
    @sap.display.format : 'Date'
    @sap.label : 'Startdatum Befreiung'
    @sap.quickinfo : 'Startdatum der Befreiung'
    ExemptionDateBegin : Date;
    @sap.display.format : 'Date'
    @sap.label : 'Enddatum Befreiung'
    @sap.quickinfo : 'Enddatum der Befreiung'
    ExemptionDateEnd : Date;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Befreiungsgrund'
    ExemptionReason : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Berechtigung'
    @sap.quickinfo : 'Berechtigungsgruppe'
    AuthorizationGroup : String(4);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  @sap.label : 'Partnerfunktionen Vertrieb'
  entity A_CustSalesPartnerFunc {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Debitor'
    @sap.quickinfo : 'Debitorennummer'
    key Customer : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Verkaufsorganisation'
    key SalesOrganization : String(4) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Vertriebsweg'
    key DistributionChannel : String(2) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sparte'
    key Division : String(2) not null;
    @sap.display.format : 'NonNegative'
    @sap.label : 'Partnerzähler'
    key PartnerCounter : String(3) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Partnerrolle'
    key PartnerFunction : String(2) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kunde'
    @sap.quickinfo : 'Kundennummer des Geschäftspartners'
    BPCustomerNumber : String(10);
    @sap.label : 'Partnerbezeichnung'
    @sap.quickinfo : 'Kundenindividuelle Bez. des Geschäftspartners (Werk, Lager)'
    CustomerPartnerDescription : String(30);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Defaultpartner'
    DefaultPartner : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Lieferant'
    @sap.quickinfo : 'Kontonummer des Lieferanten bzw. Kreditors'
    Supplier : String(10);
    @sap.display.format : 'NonNegative'
    @sap.label : 'Personalnummer'
    PersonnelNumber : String(8);
    @sap.display.format : 'NonNegative'
    @sap.label : 'Ansprechpartner'
    @sap.quickinfo : 'Nummer des Ansprechpartners'
    ContactPerson : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Berechtigung'
    @sap.quickinfo : 'Berechtigungsgruppe'
    AuthorizationGroup : String(4);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Lieferant'
  entity A_Supplier {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Lieferant'
    @sap.quickinfo : 'Kontonummer des Lieferanten bzw. Kreditors'
    key Supplier : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Abw. Zahlungsempf.'
    @sap.quickinfo : 'Kontonummer des abweichenden Zahlungsempfängers'
    AlternativePayeeAccountNumber : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Berechtigung'
    @sap.quickinfo : 'Berechtigungsgruppe'
    AuthorizationGroup : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Angelegt von'
    @sap.quickinfo : 'Name des Sachbearbeiters, der das Objekt hinzugefügt hat'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CreatedByUser : String(12);
    @sap.display.format : 'Date'
    @sap.label : 'Angelegt am'
    @sap.quickinfo : 'Datum, an dem der Satz hinzugefügt wurde'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CreationDate : Date;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Debitor'
    @sap.quickinfo : 'Debitorennummer'
    Customer : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Zahlsperre'
    PaymentIsBlockedForSupplier : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Buchungssperre'
    @sap.quickinfo : 'Zentrale Buchungssperre'
    PostingIsBlocked : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Einkaufssperre'
    @sap.quickinfo : 'Zentral vergebene Einkaufssperre'
    PurchasingIsBlocked : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kontengruppe'
    @sap.quickinfo : 'Kontengruppe Kreditor'
    SupplierAccountGroup : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Name des Lieferanten'
    @sap.quickinfo : 'Vollständiger Name des Lieferanten'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    SupplierFullName : String(220);
    @sap.label : 'Name des Lieferanten'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    SupplierName : String(80);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Umsatzsteuer-Id.Nr'
    @sap.quickinfo : 'Umsatzsteuer-Identifikationsnummer'
    VATRegistration : String(20);
    @sap.display.format : 'Date'
    @sap.label : 'Geburtsdatum'
    @sap.quickinfo : 'Geburtsdatum des Quellensteuerpflichtigen'
    BirthDate : Date;
    @sap.label : 'Internat. LokatNr.'
    @sap.quickinfo : 'Konkatenierte internationale Lokationsnummer'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    ConcatenatedInternationalLocNo : String(20);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Löschvormerk.'
    @sap.quickinfo : 'Zentrale Löschvormerkung für Stammsatz'
    DeletionIndicator : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Fisk. Anschrift'
    @sap.quickinfo : 'Kontonummer des Stammsatzes mit fiskalischer Anschrift'
    FiscalAddress : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Branche'
    @sap.quickinfo : 'Branchenschlüssel'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    Industry : String(4);
    @sap.display.format : 'NonNegative'
    @sap.label : 'Int. Lokationsnr. 1'
    @sap.quickinfo : 'Internationale Lokationsnummer (Teil 1)'
    InternationalLocationNumber1 : String(7);
    @sap.display.format : 'NonNegative'
    @sap.label : 'Int. Lokationsnr. 2'
    @sap.quickinfo : 'Internationale Lokationsnummer (Teil 2)'
    InternationalLocationNumber2 : String(5);
    @sap.display.format : 'NonNegative'
    @sap.label : 'Prüfziffer'
    @sap.quickinfo : 'Prüfziffer der internationalen Lokationsnummer'
    InternationalLocationNumber3 : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Natürliche Person'
    IsNaturalPerson : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuerart'
    ResponsibleType : String(2);
    @sap.display.format : 'Date'
    @sap.label : 'QM-System gültig bis'
    @sap.quickinfo : 'Gültigkeitsdatum der Zertifizierung'
    SuplrQltyInProcmtCertfnValidTo : Date;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Ist-QM-System'
    @sap.quickinfo : 'QM-System des Lieferanten'
    SuplrQualityManagementSystem : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Konzernschlüssel'
    SupplierCorporateGroup : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sperrfunktion'
    @sap.quickinfo : 'Funktion, die gesperrt wird'
    SupplierProcurementBlock : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuernummer 1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    TaxNumber1 : String(16);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuernummer 2'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    TaxNumber2 : String(11);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuernummer 3'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    TaxNumber3 : String(18);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuernummer 4'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    TaxNumber4 : String(18);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuernummer 5'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    TaxNumber5 : String(60);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuernummer'
    @sap.quickinfo : 'Steuernummer beim zuständigen Finanzamt'
    TaxNumberResponsible : String(18);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuernummertyp'
    TaxNumberType : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'LEB relevant'
    @sap.quickinfo : 'Kennzeichen Lieferant relevant für Lieferempfangsbestätigung'
    SuplrProofOfDelivRlvtCode : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuerteilung'
    @sap.quickinfo : 'Kennzeichen: Steuerwert geteilt'
    BR_TaxIsSplit : Boolean;
    to_SupplierCompany : Association to many A_SupplierCompany {  };
    to_SupplierPurchasingOrg : Association to many A_SupplierPurchasingOrg {  };
    to_SupplierText : Association to many A_SupplierText {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Lieferantenunternehmen'
  entity A_SupplierCompany {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Lieferant'
    @sap.quickinfo : 'Kontonummer des Lieferanten bzw. Kreditors'
    key Supplier : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Buchungskreis'
    key CompanyCode : String(4) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Berechtigung'
    @sap.quickinfo : 'Berechtigungsgruppe'
    AuthorizationGroup : String(4);
    @sap.label : 'Gesellschaftsname'
    @sap.quickinfo : 'Buchungskreis- oder Gesellschafts-Bezeichnung'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CompanyCodeName : String(25);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Zahlungssperre'
    @sap.quickinfo : 'Sperrschlüssel für Zahlung'
    PaymentBlockingReason : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'BuSperre BuKr'
    @sap.quickinfo : 'Buchungssperre für Buchungskreis'
    SupplierIsBlockedForPosting : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sachb.-Kürzel'
    @sap.quickinfo : 'Kürzel des Buchhaltungssachbearbeiters'
    AccountingClerk : String(2);
    @sap.label : 'Telefax Sachbearbei.'
    @sap.quickinfo : 'Telefaxnummer des Sachbearbeiters beim Geschäftspartner'
    AccountingClerkFaxNumber : String(31);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Telefon Sachbearbei.'
    @sap.quickinfo : 'Telefonnummer des Sachbearbeiters beim Geschäftspartner'
    AccountingClerkPhoneNumber : String(30);
    @sap.label : 'Sachb. b. Kreditor'
    @sap.quickinfo : 'Sachbearbeiter beim Kreditor'
    SupplierClerk : String(15);
    @sap.label : 'Internetadr. Sachb.'
    @sap.quickinfo : 'Internetadresse des Sachbearbeiters beim Geschäftspartner'
    SupplierClerkURL : String(130);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Zahlwege'
    @sap.quickinfo : 'Liste der Zahlwege, die zu berücksichtigen sind'
    PaymentMethodsList : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Zahlungsbedingung'
    @sap.quickinfo : 'Zahlungsbedingungsschlüssel'
    PaymentTerms : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Verrechn. mit Debi.'
    @sap.quickinfo : 'Kennzeichen: Verrechnung zwischen Debitor und Kreditor ?'
    ClearCustomerSupplier : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Dezentrale Verarb.'
    @sap.quickinfo : 'Kennzeichen: Dezentrale Verarbeitung ?'
    IsToBeLocallyProcessed : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Einzelzahlung'
    @sap.quickinfo : 'Kennzeichnen: Alle Posten einzeln bezahlen ?'
    ItemIsToBePaidSeparately : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Zahlungsavis per EDI'
    @sap.quickinfo : 'Kennzeichen: Zahlungsavise per EDI versenden'
    PaymentIsToBeSentByEDI : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Hausbank'
    @sap.quickinfo : 'Kurzschlüssel für eine Hausbank'
    HouseBank : String(5);
    @sap.label : 'Dauer Scheckrückl.'
    @sap.quickinfo : 'Voraussichtliche Dauer bis zur Scheckeinlösung'
    CheckPaidDurationInDays : Decimal(3, 0);
    @sap.label : 'Währung'
    @sap.quickinfo : 'Währungsschlüssel'
    @sap.semantics : 'currency-code'
    Currency : String(5);
    @sap.unit : 'Currency'
    @sap.label : 'Wechsellimit'
    @sap.quickinfo : 'Wechsellimit (in Hauswährung)'
    BillOfExchLmtAmtInCoCodeCrcy : Decimal(14, 3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Konto b. Kreditor'
    @sap.quickinfo : 'Unsere Kontonummer beim Kreditor'
    SupplierClerkIDBySupplier : String(12);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Abstimmkonto'
    @sap.quickinfo : 'Abstimmkonto in der Hauptbuchhaltung'
    ReconciliationAccount : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Zinskennzeichen'
    InterestCalculationCode : String(2);
    @sap.display.format : 'Date'
    @sap.label : 'Ltz.Stichtag'
    @sap.quickinfo : 'Stichtag der letzten Verzinsung'
    InterestCalculationDate : Date;
    @sap.display.format : 'NonNegative'
    @sap.label : 'Verz.Rhythmus'
    @sap.quickinfo : 'Zinsrhythmus in Monaten'
    IntrstCalcFrequencyInMonths : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Zentrale'
    @sap.quickinfo : 'Kontonummer der Zentrale'
    SupplierHeadOffice : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Abw. Zahlungsempf.'
    @sap.quickinfo : 'Kontonummer des abweichenden Zahlungsempfängers'
    AlternativePayee : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'SortierSchlüssel'
    @sap.quickinfo : 'Schlüssel für die Sortierung nach Zuordnungsnummern'
    LayoutSortingRule : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Toleranzgruppe'
    @sap.quickinfo : 'Toleranzgruppe für den Geschäftspartner/Sachkonto'
    APARToleranceGroup : String(4);
    @sap.display.format : 'Date'
    @sap.label : 'Zertifizierungsdatum'
    @sap.quickinfo : 'Datum der Zertifizierung'
    SupplierCertificationDate : Date;
    @sap.label : 'Kontovermerk'
    @sap.quickinfo : 'Vermerk'
    SupplierAccountNote : String(30);
    @sap.display.format : 'UpperCase'
    @sap.label : 'QST-L/R-Schlüssel'
    @sap.quickinfo : 'Quellensteuer Länder-/Regionenschlüssel'
    WithholdingTaxCountry : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Löschvorm. BuKr'
    @sap.quickinfo : 'Löschvormerkung für Stammsatz (Buchungskreisebene)'
    DeletionIndicator : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Finanzdispogruppe'
    @sap.quickinfo : 'Finanzdispositionsgruppe'
    CashPlanningGroup : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Prf.dopp.Rechnung'
    @sap.quickinfo : 'Prüfungsvermerk für doppelte Rechnungen bzw. Gutschriften'
    IsToBeCheckedForDuplicates : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Minderheitenkennz.'
    @sap.quickinfo : 'Minderheitenkennzeichen'
    MinorityGroup : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kontengruppe'
    @sap.quickinfo : 'Kontengruppe Kreditor'
    SupplierAccountGroup : String(4);
    to_CompanyText : Association to many A_SupplierCompanyText {  };
    to_Supplier : Association to A_Supplier {  };
    to_SupplierDunning : Association to many A_SupplierDunning {  };
    to_SupplierWithHoldingTax : Association to many A_SupplierWithHoldingTax {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  @sap.label : 'Text für Lieferantenunternehmen'
  entity A_SupplierCompanyText {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Lieferant'
    @sap.quickinfo : 'Kontonummer des Lieferanten bzw. Kreditors'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key Supplier : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Buchungskreis'
    key CompanyCode : String(4) not null;
    @sap.label : 'Sprache'
    @sap.quickinfo : 'Sprachenschlüssel'
    key Language : String(2) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Text-ID'
    key LongTextID : String(4) not null;
    @sap.label : 'Zeichenfolge'
    @sap.heading : ''
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    LongText : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  @sap.label : 'Mahnung Lieferant'
  entity A_SupplierDunning {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Lieferant'
    @sap.quickinfo : 'Kontonummer des Lieferanten bzw. Kreditors'
    key Supplier : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Buchungskreis'
    key CompanyCode : String(4) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Mahnbereich'
    key DunningArea : String(2) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Mahnsperre'
    DunningBlock : String(1);
    @sap.display.format : 'NonNegative'
    @sap.label : 'Mahnstufe'
    DunningLevel : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Mahnverfahren'
    DunningProcedure : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Mahnempfänger'
    @sap.quickinfo : 'Kontonummer des Mahnempfängers'
    DunningRecipient : String(10);
    @sap.display.format : 'Date'
    @sap.label : 'Letzte Mahnung'
    @sap.quickinfo : 'Datum der letzten Mahnung'
    LastDunnedOn : Date;
    @sap.display.format : 'Date'
    @sap.label : 'Ger.Mahnverf. vom'
    @sap.quickinfo : 'Datum des gerichtlichen Mahnverfahrens'
    LegDunningProcedureOn : Date;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sachbearb.Mahnung'
    @sap.quickinfo : 'Sachbearbeiter Mahnen'
    DunningClerk : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Berechtigung'
    @sap.quickinfo : 'Berechtigungsgruppe'
    AuthorizationGroup : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kontengruppe'
    @sap.quickinfo : 'Kontengruppe Kreditor'
    SupplierAccountGroup : String(4);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  @sap.label : 'Partnerfunktionen Einkauf'
  entity A_SupplierPartnerFunc {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Lieferant'
    @sap.quickinfo : 'Kontonummer des Lieferanten bzw. Kreditors'
    key Supplier : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'EinkOrganisation'
    @sap.quickinfo : 'Einkaufsorganisation'
    key PurchasingOrganization : String(4) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Lieferantenteilsort.'
    @sap.quickinfo : 'Lieferantenteilsortiment'
    key SupplierSubrange : String(6) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Werk'
    key Plant : String(4) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Partnerrolle'
    key PartnerFunction : String(2) not null;
    @sap.display.format : 'NonNegative'
    @sap.label : 'Partnerzähler'
    key PartnerCounter : String(3) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Defaultpartner'
    DefaultPartner : Boolean;
    @sap.display.format : 'Date'
    @sap.label : 'Angelegt am'
    @sap.quickinfo : 'Datum, an dem der Satz hinzugefügt wurde'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CreationDate : Date;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Angelegt von'
    @sap.quickinfo : 'Name des Sachbearbeiters, der das Objekt hinzugefügt hat'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CreatedByUser : String(12);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Verweis Liefer.'
    @sap.quickinfo : 'Verweis auf anderen Lieferanten'
    ReferenceSupplier : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Berechtigung'
    @sap.quickinfo : 'Berechtigungsgruppe'
    AuthorizationGroup : String(4);
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Einkaufsorganisation'
  entity A_SupplierPurchasingOrg {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Lieferant'
    @sap.quickinfo : 'Kontonummer des Lieferanten'
    key Supplier : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'EinkOrganisation'
    @sap.quickinfo : 'Einkaufsorganisation'
    key PurchasingOrganization : String(4) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Schemagr. Lieferant'
    @sap.quickinfo : 'Gruppe für Kalkulationsschema (Lieferant)'
    CalculationSchemaGroupCode : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Löschvorm. EOrg'
    @sap.quickinfo : 'Löschvormerkung für Lieferant auf Einkaufsebene'
    DeletionIndicator : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Incoterms'
    @sap.quickinfo : 'Incoterms Teil 1'
    IncotermsClassification : String(3);
    @sap.label : 'Incoterms Teil 2'
    IncotermsTransferLocation : String(28);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Incoterms-Version'
    IncotermsVersion : String(4);
    @sap.label : 'Incoterms-Ort 1'
    IncotermsLocation1 : String(70);
    @sap.label : 'Incoterms-Ort 2'
    IncotermsLocation2 : String(70);
    @sap.display.format : 'UpperCase'
    @sap.label : 'WE-bez.RechnPrüfung'
    @sap.quickinfo : 'Kennzeichen für WE-bezogene Rechnungsprüfung'
    InvoiceIsGoodsReceiptBased : Boolean;
    @sap.label : 'Planlieferzeit'
    @sap.quickinfo : 'Planlieferzeit in Tagen'
    MaterialPlannedDeliveryDurn : Decimal(3, 0);
    @sap.unit : 'PurchaseOrderCurrency'
    @sap.label : 'Mindestbestellwert'
    MinimumOrderAmount : Decimal(14, 3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Zahlungsbedingung'
    @sap.quickinfo : 'Zahlungsbedingungsschlüssel'
    PaymentTerms : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Steuerung Preisdatum'
    @sap.quickinfo : 'Steuerung Preisfindungsdatum'
    PricingDateControl : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'AutoBestellung'
    @sap.quickinfo : 'Automatische Bestellung erlaubt'
    PurOrdAutoGenerationIsAllowed : Boolean;
    @sap.label : 'Bestellwährung'
    @sap.semantics : 'currency-code'
    PurchaseOrderCurrency : String(5);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Einkäufergruppe'
    PurchasingGroup : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'EinkSperre EOrg'
    @sap.quickinfo : 'Einkaufssperre auf Einkaufsorganisationsebene'
    PurchasingIsBlockedForSupplier : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Versandbedingung'
    ShippingCondition : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'ABC-Kennzeichen'
    SupplierABCClassificationCode : String(1);
    @sap.label : 'Telefon'
    @sap.quickinfo : 'Telefonnummer des Lieferanten'
    SupplierPhoneNumber : String(16);
    @sap.label : 'VerkäuferIn'
    @sap.quickinfo : 'Zuständige VerkäuferIn beim Lieferanten'
    SupplierRespSalesPersonName : String(30);
    @sap.display.format : 'UpperCase'
    @sap.label : 'BestätigSteuerung'
    @sap.quickinfo : 'Bestätigungssteuerschlüssel'
    SupplierConfirmationControlKey : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Bestätigungspflicht'
    @sap.quickinfo : 'Auftragsbestätigungspflicht'
    IsOrderAcknRqd : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Berechtigung'
    @sap.quickinfo : 'Berechtigungsgruppe'
    AuthorizationGroup : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Kontengruppe'
    @sap.quickinfo : 'Kontengruppe Kreditor'
    SupplierAccountGroup : String(4);
    to_PartnerFunction : Association to many A_SupplierPartnerFunc {  };
    to_PurchasingOrgText : Association to many A_SupplierPurchasingOrgText {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  @sap.label : 'Text zur Einkaufsorganisation'
  entity A_SupplierPurchasingOrgText {
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key Supplier : String(10) not null;
    key PurchasingOrganization : String(4) not null;
    @sap.label : 'Sprache'
    @sap.quickinfo : 'Sprachenschlüssel'
    key Language : String(2) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Text-ID'
    key LongTextID : String(4) not null;
    @sap.label : 'Zeichenfolge'
    @sap.heading : ''
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    LongText : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  @sap.label : 'Lieferantentext'
  entity A_SupplierText {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Lieferant'
    @sap.quickinfo : 'Kontonummer des Lieferanten bzw. Kreditors'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key Supplier : String(10) not null;
    @sap.label : 'Sprache'
    @sap.quickinfo : 'Sprachenschlüssel'
    key Language : String(2) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Text-ID'
    key LongTextID : String(4) not null;
    @sap.label : 'Zeichenfolge'
    @sap.heading : ''
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    LongText : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  @sap.label : 'Quellensteuer Unternehmen'
  entity A_SupplierWithHoldingTax {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Lieferant'
    @sap.quickinfo : 'Kontonummer des Lieferanten bzw. Kreditors'
    key Supplier : String(10) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Buchungskreis'
    key CompanyCode : String(4) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Quellensteuertyp'
    @sap.quickinfo : 'Kennzeichen für Quellensteuertyp'
    key WithholdingTaxType : String(2) not null;
    @sap.display.format : 'Date'
    @sap.label : 'Startdatum Befreiung'
    @sap.quickinfo : 'Startdatum der Befreiung'
    ExemptionDateBegin : Date;
    @sap.display.format : 'Date'
    @sap.label : 'Enddatum Befreiung'
    @sap.quickinfo : 'Enddatum der Befreiung'
    ExemptionDateEnd : Date;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Befreiungsgrund'
    ExemptionReason : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'qst.pflichtig'
    @sap.quickinfo : 'Kennzeichen: quellensteuerpflichtig?'
    IsWithholdingTaxSubject : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Quellensteuerklasse'
    @sap.quickinfo : 'Quellensteuerklasse eines Kreditors'
    RecipientType : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Befreiungsnummer'
    @sap.quickinfo : 'Nummer des Befreiungszertifikates'
    WithholdingTaxCertificate : String(25);
    @sap.display.format : 'UpperCase'
    @sap.label : 'QSt.Kennzeichen'
    @sap.quickinfo : 'Quellensteuerkennzeichen'
    WithholdingTaxCode : String(2);
    @sap.label : 'Befreiungssatz'
    WithholdingTaxExmptPercent : Decimal(5, 2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Qst.Nummer'
    @sap.quickinfo : 'Quellensteueridentifikationsnummer'
    WithholdingTaxNumber : String(16);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Berechtigung'
    @sap.quickinfo : 'Berechtigungsgruppe'
    AuthorizationGroup : String(4);
  };
};

