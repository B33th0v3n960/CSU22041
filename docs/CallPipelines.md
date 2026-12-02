# CallInfoMinutes Xquery

This query uses the callID from 'EmergencyCalls.xml' 


### Purpose
The purpose of this query is do in order to make a call pipeline breakdown from
- `EmergencyCalls.xml`,
- `CallTranscripts.xml`,
- `AIScaffolds.xml`,
- `IncidentReports.xml`
and to see a breakdown of transcriptText from 'CallTranscripts.xml' and missingData from `AIScaffolds.xml` as well as additionalInfo from 'DispatchReports.xml'.

### How it works 
- It pulls all of our xml files into a single query using a `for` expression.
- A `where` expression is used to filter all of the files for a particular callID.
- The `return` expression shows our data we queried for

### Expected Result
with input `7011fff3-f0db-4d7a-9492-c6ffea59421c`:
```xml
<callPipelines>
  <callPipeline>
    <emergencyCallId>7011fff3-f0db-4d7a-9492-c6ffea59421c</emergencyCallId>
    <transcriptText>
        Informant: Help! Old George is mushing up Billy the Goat.
        Calltaker: George Washington is fighting Bill Gates?
        Informant: Yes, and Bill Gate does not stand a chance.
    </transcriptText>
    <missingData>Some data is missing</missingData>
    <reportSummary>George Washington fought Bill Gates</reportSummary>
  </callPipeline>
</callPipelines>
```