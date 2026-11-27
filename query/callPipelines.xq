(: declare variable $callId as xs:string external; :)
let $callId := "7011fff3-f0db-4d7a-9492-c6ffea59421c" return
<callPipelines>
{
    for $call in doc("../EmergencyCalls.xml")//EmergencyCall,
        $rt in doc("../CallTranscripts.xml")//CallTranscript,
        $ai in doc("../AIScaffolds.xml")//AIScaffold,
        $dr in doc("../DispatchReports.xml")//DispatchReport
        
    where $call/@id = $callId
      and $rt/emergencyCallId = $call/@id
      and $ai/transcriptId = $rt/@id
      and $dr/AIScaffoldId = $ai/@id

    return
    <callPipeline>
        <emergencyCallId>{string($call/@id)}</emergencyCallId>
        {$rt/transcriptText}
        {$ai/missingData}
    </callPipeline>
}
</callPipelines>
