# AI System XQueries

Both queries use `AISystem.xml`. Place the `.xq` files in the repository root, next to the XML file, and open each query in BaseX to run it.

## 1. AvailableAIAgents.xq

### Purpose
This query finds AI agents with a Healthy status. It helps users see which agents are marked as healthy in the system.

### How it works
- `doc()` loads AISystem.xml.
- The `for` expression goes through all agents.
- The `where` expression selects agents whose `agentHealth` is Healthy.
- The `return` expression returns the matching XML elements, including their IDs, permissions and health status.

### Expected result
One TranscribeAgent and one ReportScaffoldAgent are returned. The Busy TranscribeAgent is not returned. Healthy is used as the selection criterion; the XML does not contain a separate availability field.

## 2. AIAgentSummary.xq

### Purpose
This query gives a short overview of the AI system, including its health and the number of agents of each type and status.

### How it works
- The `let` expressions store the AI system and its agent elements.
- `data()` reads the stored system health and active agent count.
- `count()` counts all agents, each agent type, and agents with Healthy or Busy status.
- The `return` expression creates an XML summary.

### Expected result
```xml
<AIAgentSummary>
  <systemHealth>Healthy</systemHealth>
  <activeAgentCount>3</activeAgentCount>
  <totalAgentCount>3</totalAgentCount>
  <transcribeAgentCount>2</transcribeAgentCount>
  <reportScaffoldAgentCount>1</reportScaffoldAgentCount>
  <healthyAgentCount>2</healthyAgentCount>
  <busyAgentCount>1</busyAgentCount>
</AIAgentSummary>
```

The active agent count is read from the source XML, while the total agent count is calculated from the agent elements. Both queries are read-only and do not change the XML data.
