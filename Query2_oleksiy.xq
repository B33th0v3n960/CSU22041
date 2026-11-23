declare function local:getCalls($incidentReport as element(incidentReport)) {
  let $reportId := string($incidentReport/@reportID)
  for $call in doc("EmergencyCalls.xml")/EmergencyCalls/EmergencyCall
  where $call/incidentRecordId = $reportId
  return $call
};

for $incidentReport in doc("IncidentReport.xml")/incidentReport
where contains(string($incidentReport/timeOfIncident),"2021-03-25")
return local:getCalls($incidentReport)