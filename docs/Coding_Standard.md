# Naming Conventions
- File are named in Upper CamelCase
- Upper CamelCase for class names
- Lower CamelCase for properties
- Dot notation reserved for inheritance
- Ids (own id) are stored as attributes 
- Use UUID over incremental ids
- Booleans are stored as (true, false) only

- Time is stored in ISO 8601 `xs:dateTime` format:
- example
```
2026-11-21T21:39:00Z
```
- Note: `z` at the end mean zero offset i.e. UTC timezone
