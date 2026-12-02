for $incidentReport in doc("../IncidentReports.xml")/IncidentReports/IncidentReport
where contains(string($incidentReport/timeOfIncident),"2026-11-23")
return $incidentReport

