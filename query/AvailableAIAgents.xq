(: Return AI agents whose health status is Healthy. :)
for $agent in doc("../AISystem.xml")/AISystem/agents/*
where $agent/agentHealth = "Healthy"
return $agent
