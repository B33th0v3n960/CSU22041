declare function local:getCalls($incidentReport as element(incidentReport)) {
  let $reportId := string($incidentReport/@reportID)
  for $call in doc("EmergencyCalls.xml")/EmergencyCalls/EmergencyCall
  where $call/incidentRecordId = $reportId
  return $call
};

declare function local:getInformant($incidentReport as element(incidentReport)) {
  let $callID := string(local:getCalls($incidentReport)/@callId)
  for $informant in doc("Persons.xml")/Persons/Informant 
  where $informant/Informant.callhistory = $callID
  return <informant>
    {$informant/@informantID}
    {$informant/Person.name/firstname}
    {$informant/Person.name/lastname}
    </informant>
};

declare function local:getGardaCallTaker($incidentReport as element(incidentReport)) {
  let $callID := string(local:getCalls($incidentReport)/@callId)
  for $GardaCallTaker in doc("Persons.xml")/Persons/GardaCallTaker 
  where $GardaCallTaker/GardaCallTaker.callhistory = $callID
  return <GardaCallTaker>
    {$GardaCallTaker/@GardaCallTakerID}
    {$GardaCallTaker/Person.name/firstname}
    {$GardaCallTaker/Person.name/lastname}
    </GardaCallTaker>
};



for $incidentReport in doc("IncidentReport.xml")/incidentReport
where contains(string($incidentReport/timeOfIncident),"2021-03-25")
return 
<peopleinvolved>
  {local:getInformant($incidentReport)}
  {local:getGardaCallTaker($incidentReport)}
  <Other_people>
    {$incidentReport/peopleInvolved/person}
  </Other_people>
</peopleinvolved>
