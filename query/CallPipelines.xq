(: declare variable $callId as xs:string external; :)
let $callId := "8c779bd0-8bc9-4c22-80a2-8a105e33ccd8" return
<callPipelines>
{
    for $call in doc("../EmergencyCalls.xml")//EmergencyCall,
        $rt in doc("../CallTranscripts.xml")//CallTranscript,
        $ai in doc("../AIScaffolds.xml")//AIScaffold,
        $ir in doc("../IncidentReports.xml")//IncidentReport
        
    where $call/@id = $callId
      and $rt/emergencyCallId = $call/@id
      and $ai/transcriptId = $rt/@id
      and $ir/AIScaffoldId = $ai/@id

    return
    <callPipeline>
        <emergencyCallId>{string($call/@id)}</emergencyCallId>
        {$rt/transcriptText}
        {$ai/missingData}
        {$ir/reportSummary}
    </callPipeline>
}
</callPipelines>
