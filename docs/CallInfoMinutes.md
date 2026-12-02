# CallInfoMinutes Xquery

This query uses `EmergencyCalls.xml` file, querying the callDurationMinutes

### Purpose
The purpose of this query is to identify the minimum, average and max duration for calls made in the system.

### minDurationMinutes
- uses built in `min` function in xquery

### averageDurationMinutes
- uses built in `avg` function in xquery

### maxDurationMinutes
- uses built in `max` function in xquery

### Expected Result
```xml
<callInfoMinutes>
  <minDurationMinutes>1</minDurationMinutes>
  <averageDurationMinutes>9</averageDurationMinutes>
  <maxDurationMinutes>20</maxDurationMinutes>
</callInfoMinutes>
```