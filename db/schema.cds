// db/schema.cds
namespace my.meetings;

using { cuid } from '@sap/cds/common';

// =======================================
// MEETINGS Entity (from previous step)
// =======================================
entity Meetings {
  key MEETING_KEY         : UUID;          // RAW(16) -> UUID
      MEETING_ID          : Integer;       // NUMC(5)
      MEETING_TYPE_KEY    : UUID;          // RAW(16)
      MEETING_TYPE        : String(10);    // CHAR(10)
      PRESENTATION_DURATION : Integer;     // NUMC(3)
      TOTAL_SLOTS         : Integer;       // NUMC(3)
      BOOKED_SLOTS        : Integer;       // NUMC(3)
      LOCATION            : String(80);    // CHAR(80)
      MEETING_STATUS      : Integer;       // NUMC(2)
      MEETING_ADMIN       : String(12);    // CHAR(12)
      MEETING_STARTING_AT : String(14);    // DEC(15) - Format: YYYYMMDDHHMMSS
      MEETING_ENDING_AT   : String(14);    // DEC(15) - Format: YYYYMMDDHHMMSS

      // Relationship: One Meeting -> Many Agendas
      agendas: composition of many Agendas on agendas.MEETING_KEY = $self.MEETING_KEY;
}

// =======================================
// AGENDA Entity (new)
// =======================================
entity Agendas {
  key AGENDA_KEY                        : UUID;          // RAW(16)
      MEETING_KEY                       : UUID;          // FK to Meetings.MEETING_KEY

      AGENDA_ID                         : Integer;       // NUMC(4)
      AGENDA_TYPE                       : Integer;       // NUMC(2)

      EXTERNAL_RFX_ID                   : String(100);   // CHAR(100)
      RFX_ID                            : String(10);    // CHAR(10)
      RFX_DESC                          : String(60);    // CHAR(60)

      SOURCINGPROJECTVERSION            : Integer;       // NUMC(5)
      PURCHASER_RESPONSIBLE             : Integer;       // NUMC(8)

      SUPPLIER                          : String;        // STRING (list of suppliers)
      MATERIAL_GROUP                    : String(9);     // CHAR(9)

      LASTCHANGEDATETIME                : String(21);    // DEC(21,7) - raw timestamp

      DEPARTMENT                        : String(32);    // CHAR(32)
      CENTRALCOMPANYCODE                : String(4);     // CHAR(4)
      CENTRALCOMPANYCODENAME            : String(25);    // CHAR(25)

      TOTAL_VALUE                       : Decimal(15,2); // CURR(15,2)
      DOCUMENTCURRENCY                  : String(5);     // CUKY(5)

      PRESENTATION_DURATION             : Integer;       // NUMC(3)

      TOTAL_ITERATIONS                  : Integer;       // NUMC(2)
      ITERATIONS_PER_MEETING_TYPE       : Integer;       // NUMC(2)

      CREATED_BY                        : String(12);    // CHAR(12)

      NOTES                             : String;        // STRING
      IS_MANUALLY_CHANGED               : String(1);     // CHAR(1)
      DECISION                          : String(2);     // CHAR(2)
      COMMENT_FOR_DECISION              : String;        // STRING

      REASSIGN_AGENDA                   : String(2);     // CHAR(2)

      SOURCE_MEETING                    : Integer;       // NUMC(5) - Meeting ID
      TARGET_MEETINGTYPE                : String(10);    // CHAR(10)
      TARGET_MEETING                    : Integer;       // NUMC(5)

      DECISION_STATUS                   : String(1);     // CHAR(1)
      RESCHEDULE_IND                    : String(1);     // CHAR(1)

      STARTING_AT                       : String(14);    // DEC(15) - YYYYMMDDHHMMSS
      ENDING_AT                         : String(14);    // DEC(15) - YYYYMMDDHHMMSS

      SOURCINGPROJECTUUID               : UUID;          // RAW(16)
      SOURCINGPROJECTQUOTATIONUUID      : UUID;          // RAW(16)

      WORKITEM_TASK                     : String(120);   // CHAR(120)
      WORKITEM_APPROVER                 : String(12);    // CHAR(12)
      WORKITEM_STATUS                   : String(1);     // CHAR(1)

      ADDITIONAL_DECISION_ADD           : String(120);   // CHAR(120)

      CSC_PLANNED_DATE                  : Date;          // /VWKS/NLP_CSC_PLANNED_DATE - DATS(8)

      COMMODITY_ID                      : String(1);     // CHAR(1)

      LEGACY_PRESENTATION_NUM           : String(60);    // CHAR(60)
      PURCHASING_GROUP                  : String(3);     // CHAR(3)

      PRESENTATION_STATUS               : Integer;       // NUMC(2)
      EXTERNAL_PRESENTATION_ID          : String(30);    // CHAR(30)

      PROCUREMENT_PROJECT               : String;        // STRING

      TTO_AWARDING_SCENARIO             : Decimal(15,2); // CURR(15,2)

      SOURCING_PROJ_TYPE                : String(2);     // CHAR(2)
      IGNORE_AWDNG_CHK                  : String(1);     // CHAR(1)

      // Association back to Meeting (navigation)
      parent: association to Meetings;
}