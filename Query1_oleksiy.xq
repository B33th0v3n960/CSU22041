for $incidentReport in doc("IncidentReport.xml")/incidentReport
where contains(string($incidentReport/timeOfIncident),"2021-03-25")
return $incidentReport

