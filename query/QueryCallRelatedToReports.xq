declare function local:getCalls($IncidentReport as element(IncidentReport)) {
  let $reportId := string($IncidentReport/@id)
  for $call in doc("../EmergencyCalls.xml")/EmergencyCalls/EmergencyCall
  where $call/incidentReportId = $reportId
  return $call
};

for $IncidentReport in doc("../IncidentReports.xml")/IncidentReports/IncidentReport
where contains(string($IncidentReport/timeOfIncident),"2026-11-23")
return 
<emergencyCallsRelatedToIncident>
  {$IncidentReport/@id}
  {local:getCalls($IncidentReport)}
</emergencyCallsRelatedToIncident>
