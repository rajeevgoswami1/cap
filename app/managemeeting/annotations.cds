using MeetingService as service from '../../srv/meeting-service';
annotate service.Meetings with @(
    UI: {
        HeaderInfo: {
            TypeName       : 'Meeting',
            TypeNamePlural : 'Meetings',
            Title          : { Value : MEETING_ID },
            Description    : { Value : MEETING_TYPE }
        },

        SelectionFields: [
            MEETING_ID,
            MEETING_TYPE,
            LOCATION,
            MEETING_STATUS
        ],
  },
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'Meeting ID',
                Value : MEETING_ID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Meeting Type',
                Value : MEETING_TYPE,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Presentation Duration',
                Value : PRESENTATION_DURATION,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Total Slots',
                Value : TOTAL_SLOTS,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Booked Slots',
                Value : BOOKED_SLOTS,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Location',
                Value : LOCATION,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Meeting Status',
                Value : MEETING_STATUS,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Meeting Admin',
                Value : MEETING_ADMIN,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Starting At',
                Value : MEETING_STARTING_AT,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Ending At',
                Value : MEETING_ENDING_AT,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },

 {
                $Type : 'UI.ReferenceFacet',
                ID : 'GeneratedFacet2',
                Label : 'Agenda Items',
                Target: 'agendas/@UI.LineItem'
            }

    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'Meeting ID',
            Value : MEETING_ID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Meeting Type',
            Value : MEETING_TYPE,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Presentation Duration',
            Value : PRESENTATION_DURATION,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Total Slots',
            Value : TOTAL_SLOTS,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Booked Slots',
            Value : BOOKED_SLOTS,
        },
    ],

);
annotate MeetingService.Agendas with @(
    UI: {
        LineItem: [
            { Value: AGENDA_ID,    Label: 'Agenda ID' },
            { Value: AGENDA_TYPE,  Label: 'Type' },
            { Value: RFX_DESC,     Label: 'Description' },
            { Value: TOTAL_VALUE,  Label: 'Total Value' },
            { Value: STARTING_AT,  Label: 'Start Time' },
            { Value: ENDING_AT,    Label: 'End Time' }
        ]
    },
    UI.Facets: [
        {
            $Type : 'UI.ReferenceFacet',
            Label: 'General Information',
            Target : '@UI.Identification',
        },
    ],
    UI.Identification: [
        {
            $Type : 'UI.DataField',
            Label : 'Agenda Id',
            Value : AGENDA_ID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Agenda Key',
            Value : AGENDA_KEY,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Agenda Type',
            Value : AGENDA_TYPE,
        },                
    ]
    
);
annotate MeetingService.Meetings with {
    @Common.Text: StatusText
    MEETING_STATUS;
};


