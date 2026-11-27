(: Summarise the AI system and its agents. :)
let $system := doc("../AISystem.xml")/AISystem
let $agents := $system/agents/*
return
  <AIAgentSummary>
    <systemHealth>{data($system/systemHealth)}</systemHealth>
    <activeAgentCount>{data($system/activeAgentCount)}</activeAgentCount>
    <totalAgentCount>{count($agents)}</totalAgentCount>
    <transcribeAgentCount>{count($agents[self::TranscribeAgent])}</transcribeAgentCount>
    <reportScaffoldAgentCount>{count($agents[self::ReportScaffoldAgent])}</reportScaffoldAgentCount>
    <healthyAgentCount>{count($agents[agentHealth = "Healthy"])}</healthyAgentCount>
    <busyAgentCount>{count($agents[agentHealth = "Busy"])}</busyAgentCount>
  </AIAgentSummary>
