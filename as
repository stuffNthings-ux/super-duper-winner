Yes. Cloning with `--sparse` checks out only the top-level files, and ModEntry.cs is one of them, so that gets you the comments. Adding the two folders after that brings in the chicken lines.

```powershell
git clone --sparse https://github.com/Logoddy/Odd-Quality-of-Life
```

```powershell
cd Odd-Quality-of-Life
```

```powershell
git sparse-checkout add i18n Patches
```

Then run the chicken line from before, and the new one for the comments:

```powershell
(sls '"[^"]*chicken[^"]*"' i18n\*,Patches\R* -AllMatches).Matches.Value
```

```powershell
(sls 'All Seeing Eye|The Assistant|start the magic' ModEntry.cs).Line.Trim()
```

When I ran the grep version of that last line here, it printed:

```
/// The All Seeing Eye
/// The Assistant
/// Create the helper and start the magic!
```

Pulling exactly one file would take `--no-cone`, and git's manual says it doesn't recommend that mode.

New caption:

```
Looking at this malware. Hardcoded target list, a note to the victim, and something calling itself The All Seeing Eye. Attribution points to someone in this chat.
```

I ran the git steps on a scratch copy here with git 2.56.1. The sls lines are still untested because this Mac doesn't have PowerShell.
