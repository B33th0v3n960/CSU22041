for $calls in doc("../EmergencyCalls.xml")/EmergencyCalls/EmergencyCall
where contains(string($calls/geoLocation/description), "Merrion Square")
return $calls/geoLocation
