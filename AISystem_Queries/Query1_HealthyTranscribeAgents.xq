(: Find transcribe agents that are healthy. :)
for $agent in doc("AISystem.xml")/AISystem/agents/TranscribeAgent
where $agent/agentHealth = "Healthy"
return <HealthyTranscribeAgent>{data($agent/agentId)}</HealthyTranscribeAgent>
