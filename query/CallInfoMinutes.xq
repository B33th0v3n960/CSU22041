let $duartions := doc("../EmergencyCalls.xml")//EmergencyCall/callDurationMinutes
    return 
    <callInfoMinutes>
        <minDurationMinutes>{min($duartions)}</minDurationMinutes>
        <averageDurationMinutes>{avg($duartions)}</averageDurationMinutes>
        <maxDurationMinutes>{max($duartions)}</maxDurationMinutes>
    </callInfoMinutes>
