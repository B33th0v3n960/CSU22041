declare function local:getCalls($incidentReport as element(incidentReport)) {
  let $reportId := string($incidentReport/@id)
  for $call in doc("../EmergencyCalls.xml")/EmergencyCalls/EmergencyCall
  where $call/incidentReportId = $reportId
  return $call
};

declare function local:getInformant($incidentReport as element(incidentReport)) {
  let $callIDs := local:getCalls($incidentReport)/@id
  for $informant in doc("../Persons.xml")/Persons/Informant
  where $informant/callHistory/callId = $callIDs
  return <informant>
    {$informant/@id}
    {$informant/Person.name/firstname}
    {$informant/Person.name/lastname}
    </informant>
};

declare function local:getGardaCallTaker($incidentReport as element(incidentReport)) {
  let $callIDs := local:getCalls($incidentReport)/@id
  for $GardaCallTaker in doc("../Persons.xml")/Persons/GardaCallTaker
  where $GardaCallTaker/callHistory/callId = $callIDs
  return <GardaCallTaker>
    {$GardaCallTaker/@id}
    {$GardaCallTaker/Person.name/firstname}
    {$GardaCallTaker/Person.name/lastname}
    </GardaCallTaker>
};



for $incidentReport in doc("../IncidentReport.xml")/incidentReports/incidentReport
where contains(string($incidentReport/timeOfIncident),"2026-11-23")
return 
<peopleInvolvedComparison>
  <peopleInvolvedCalls>
    {local:getInformant($incidentReport)}
    {local:getGardaCallTaker($incidentReport)}
  </peopleInvolvedCalls>
  <peopleInvolvedReport>
    {$incidentReport/peopleInvolved/*}
  </peopleInvolvedReport>
</peopleInvolvedComparison>
