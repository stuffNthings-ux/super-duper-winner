You only need the source at work, because the chicken sentence is in i18n/default.json, not inside the DLL. In PowerShell:

```powershell
git clone https://github.com/Logoddy/Odd-Quality-of-Life
```

```powershell
cd Odd-Quality-of-Life
```

```powershell
(sls '"[^"]*chicken[^"]*"' i18n\*,Patches\R* -AllMatches).Matches.Value
```

If git isn't on the work box, use Download ZIP on the repo page and run the last line from the folder that has ModEntry.cs.

Running the same pattern through strings and grep on the clone here printed:

```
"{{animalName}} is only a chicken. Please do not {{action}} them!"
"White Chicken"
"Brown Chicken"
"Blue Chicken"
"Void Chicken"
```

Caption to post with the screenshot:

```
Looking at this malware. Hardcoded target list and a note to the victim. Attribution points to someone in this chat.
```

PowerShell isn't installed on this Mac, so I haven't run the sls line. I only checked it against Microsoft's Select-String 5.1 docs. I also updated the state file.
