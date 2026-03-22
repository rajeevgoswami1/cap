const cds = require('@sap/cds')

module.exports = class MeetingService extends cds.ApplicationService { init() {

  const { Meetings, Agendas } = cds.entities('MeetingService')

  this.before (['CREATE', 'UPDATE'], Meetings, async (req) => {
    console.log('Before CREATE/UPDATE Meetings', req.data)
  })
  this.after ('READ', Meetings, async (meetings, req) => {
    console.log('After READ Meetings', meetings)
  })
  this.before (['CREATE', 'UPDATE'], Agendas, async (req) => {
    console.log('Before CREATE/UPDATE Agendas', req.data)
  })
  this.after ('READ', Agendas, async (agendas, req) => {
    console.log('After READ Agendas', agendas)
  })


  return super.init()
}}
