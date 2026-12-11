  (sls '"[^"]*chicken[^"]*"|"[^"]*Milk\.Base": "milk"|///.*(Eye|Assistant|magic!)' i18n\*,Patches\R*,ModEntry.cs
  -AllMatches).Matches.Value
