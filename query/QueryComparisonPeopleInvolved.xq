declare function local:getCalls($IncidentReport as element(IncidentReport)) {
  let $reportId := string($IncidentReport/@id)
  for $call in doc("../EmergencyCalls.xml")/EmergencyCalls/EmergencyCall
  where $call/incidentReportId = $reportId
  return $call
};

declare function local:getInformant($IncidentReport as element(IncidentReport)) {
  let $callIDs := local:getCalls($IncidentReport)/@id
  for $informant in doc("../Persons.xml")/Persons/Informant
  where $informant/callHistory/callId = $callIDs
  return <informant>
    {$informant/@id}
    {$informant/Person.name/firstname}
    {$informant/Person.name/lastname}
    </informant>
};

declare function local:getGardaCallTaker($IncidentReport as element(IncidentReport)) {
  let $callIDs := local:getCalls($IncidentReport)/@id
  for $GardaCallTaker in doc("../Persons.xml")/Persons/GardaCallTaker
  where $GardaCallTaker/callHistory/callId = $callIDs
  return <GardaCallTaker>
    {$GardaCallTaker/@id}
    {$GardaCallTaker/Person.name/firstname}
    {$GardaCallTaker/Person.name/lastname}
    </GardaCallTaker>
};



for $IncidentReport in doc("../IncidentReports.xml")/IncidentReports/IncidentReport
where contains(string($IncidentReport/timeOfIncident),"2026-11-23")
return 
<peopleInvolvedComparison>
  <peopleInvolvedCalls>
    {local:getInformant($IncidentReport)}
    {local:getGardaCallTaker($IncidentReport)}
  </peopleInvolvedCalls>
  <peopleInvolvedReport>
    {$IncidentReport/peopleInvolved/*}
  </peopleInvolvedReport>
</peopleInvolvedComparison>
