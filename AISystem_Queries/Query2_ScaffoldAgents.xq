(: Find agents permitted to generate report scaffolds. :)
for $agent in doc("AISystem.xml")/AISystem/agents/ReportScaffoldAgent
where $agent/permissions = "GenerateScaffold"
return <ScaffoldAgent>{data($agent/agentId)}</ScaffoldAgent>
