// srv/meeting-service.cds
using {my.meetings as db} from '../db/schema';

service MeetingService @(requires: 'authenticated-user') {

  // Expose Meetings
  entity Meetings @(
    // odata.draft.enabled: true,
    // restrict: [
    // { grant: ['READ'], to: 'Viewer', where: 'MEETING_TYPE = $user.spiderman' },
    // { grant: ['READ', 'WRITE'], to: 'Editor' } ]
    // restrict           : [
    //   {
    //     grant: ['READ'],
    //     to   : 'Viewer'
    //   },
    //   {
    //     grant: [
    //       'READ',
    //       'WRITE',
    //       'DELETE'
    //     ],
    //     to   : 'Editor',
    //     where: 'MEETING_TYPE = $user.spiderman'
    //   }
    // ],
    odata.draft.enabled: true
  )             as
    projection on db.Meetings {
      *,
      case
        MEETING_STATUS
        when '1'
             then 'Open'
        when '2'
             then 'Closed'
        else 'Unknown'
      end as StatusText : String(10)
    };

  // Expose Agendas
  entity Agendas
                //  @(restrict:
                // [
                //   { grant: ['READ'], to: 'Viewer' },
                //   { grant: ['READ', 'WRITE'], to: 'Editor' } ])
                as projection on db.Agendas;

// Optional: you could also expose navigation when using Fiori
// e.g., from Meetings to Agendas via $expand
}
