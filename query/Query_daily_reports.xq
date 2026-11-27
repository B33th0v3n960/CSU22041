for $incidentReport in doc("../IncidentReport.xml")/incidentReports/incidentReport
where contains(string($incidentReport/timeOfIncident),"2026-11-23")
return $incidentReport

