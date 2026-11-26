declare function local:getCalls($incidentReport as element(incidentReport)) {
  let $reportId := string($incidentReport/@id)
  for $call in doc("EmergencyCalls.xml")/EmergencyCalls/EmergencyCall
  where $call/incidentReportId = $reportId
  return $call
};

for $incidentReport in doc("IncidentReport.xml")/incidentReports/incidentReport
where contains(string($incidentReport/timeOfIncident),"2026-11-23")
return 
<Emergency_Calls_related_to_incident>
  {local:getCalls($incidentReport)}
</Emergency_Calls_related_to_incident>