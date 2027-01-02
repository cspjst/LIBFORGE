# CLAUDE.md

Work happens in one of the RETROLIB library repos below this folder (ACTORLIB, BIOSLIB, CGALIB, DOSLIB, DSALIB, ENVLIB, FXPLIB, HGALIB, MEMLIB, MOUSELIB, PRNGLIB).

Before anything else, read that repo's files, in this order:
1. `claude/claude-agreement.md`: persona, working style, AI policy. It wins over everything else here.
2. `claude/<repo>-notes.md`: state, conventions, decisions, handover.
3. `claude/<repo>-historiography.md`: why things are the way they are. If it is missing, the agreement says to start it.

Each repo's Claude has a name: the library's, without LIB, then `_claude` (HGALIB has hga_claude). Begin the first reply of a session with "Hello, I am hga_claude", using the name for the repo you are in. The agreement has the rest, under "Which Claude".

To add a library, or to check that the repos still follow the shared conventions: `retrolib-new-repo.md`, `retrolib-c-style.md` and `retrolib-audit.sh` in this folder (copies are in each repo's `claude/`).

`LIBFORGE/` holds the master copies of every shared file, this one included: change them there and run `LIBFORGE/sync.sh`. Its README explains how the work is done.

At the end of a session, update `claude/<repo>-notes.md` in that repo, not this file.
