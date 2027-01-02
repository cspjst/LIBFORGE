```
██╗     ██╗██████╗ ███████╗ ██████╗ ██████╗  ██████╗ ███████╗
██║     ██║██╔══██╗██╔════╝██╔═══██╗██╔══██╗██╔════╝ ██╔════╝
██║     ██║██████╔╝█████╗  ██║   ██║██████╔╝██║  ███╗█████╗
██║     ██║██╔══██╗██╔══╝  ██║   ██║██╔══██╗██║   ██║██╔══╝
███████╗██║██████╔╝██║     ╚██████╔╝██║  ██║╚██████╔╝███████╗
╚══════╝╚═╝╚═════╝ ╚═╝      ╚═════╝ ╚═╝  ╚═╝ ╚═════╝ ╚══════╝
 © Jeremy Simon Thornton 2026
```
# How the RETROLIB libraries are made and kept in step: the working agreement with Claude, the shared conventions, and the tools.

RETROLIB is a family of C99 and 8086 assembly libraries for the IBM PC, XT and clones, built with Open Watcom: ACTORLIB, BIOSLIB, CGALIB, DOSLIB, DSALIB, ENVLIB, FXPLIB, HGALIB, MEMLIB, MOUSELIB and PRNGLIB, each its own repo. LIBFORGE isn't a library. It holds the master copies of everything the eleven share, and this README explains how they are used.

> I write my own code and use Claude for code review, test harnesses and planning; it writes library code only when I ask.

## What's here

| Path | What it is | Copied to |
|---|---|---|
| `shared/repo/claude/claude-agreement.md` | how Claude works on RETROLIB: persona, working style, AI policy, memory between sessions, Trello | every repo's `claude/` |
| `shared/repo/claude/retrolib-new-repo.md` | how to set up a new library, step by step, with a scaffold script; section 9 lists the conventions every repo follows | every repo's `claude/`, and `cspjst/` |
| `shared/repo/claude/retrolib-c-style.md` | the C style, drawn from Jeremy's code and signed off by him | every repo's `claude/`, and `cspjst/` |
| `shared/repo/claude/retrolib-audit.sh` | checks every repo against the guide and the style | every repo's `claude/`, and `cspjst/` |
| `shared/repo/src/transfer.sh` | releases a library: builds its .lib, copies it and the headers to `lib/` and `include/`; refuses on any warning | every repo's `src/` |
| `shared/repo/src/vendor.sh` | copies a sibling's release into `src/include/` and `src/lib/`, and updates the README's table | every repo's `src/` |
| `shared/repo/gitignore` | the standard `.gitignore` | every repo's root, as `.gitignore` |
| `shared/repo/src/README.md` | a table of the standard files in `src/` and what each is for | every repo's `src/` |
| `shared/repo/src/compile_flags.txt` | include paths for clangd (Zed) | every repo's `src/` |
| `shared/cspjst/CLAUDE.md` | the pointer Claude Code reads first in `cspjst/` | `cspjst/` |
| `sync.sh` | copies all of the above out | |
| `claude/` | LIBFORGE's own notes and historiography | |

`src/.clangd` is not shared: ACTORLIB's adds the define CMake passes (`GFX_CGA`). The setup guide's scaffold writes the base one.

## How the work is divided

- **Jeremy writes the library code and makes every decision**, including what success means.
- **Claude reviews, plans, and writes tests, tools and scripts.** It writes library code only when asked, and Jeremy says why: boilerplate, or a mirror image of a routine he has written.
- **Commits say who did what.** Claude's own work (its tests, tools, scripts and `claude/` files) carries a `Co-Authored-By: Claude` trailer and the reason it was written. Edits Claude makes to Jeremy's files, at his direction, go in under his name with no trailer: the *workshop* rule, after a master painter's workshop, where the finished work carries the master's signature.
- **Nothing is pushed, merged or published unless Jeremy asks.** Nothing about him or his machines goes to outside services.

## Memory between sessions

Chats are compacted and deleted, so the memory lives in git, beside the code:

- `claude/claude-agreement.md`: read first, every session.
- `claude/<repo>-notes.md`: the state of the repo, its settled decisions, and the handover to the next session.
- `claude/<repo>-historiography.md`: the dated, sourced story of why the design is the way it is. A hook prints it into every session at startup.

A session starts with "startup": Claude says which Claude it is (each repo has its own, such as actor_claude or hga_claude), reads the three files, checks every repo against GitHub, and reads the Trello board. It ends with Claude updating the notes and the historiography, then committing them.

## How a convention is made

1. **Claude drafts from what Jeremy already does.** The setup guide was written from DSALIB's setup, the style guide from his code across all eight libraries.
2. **Jeremy decides** the points that are split or open (`if (` with a space; `f()` for no parameters; capitals in `img/`).
3. **The audit enforces it.** `retrolib-audit.sh` gets a check for each rule, so the next drift shows up.
4. **The audit is used to test the guide.** A new repo made by following the guide literally, in a scratch copy, must pass the audit; on 26 Dec that found two gaps in the guide.
5. **LIBFORGE spreads it.** The change goes into the master here, then out with `sync.sh`.

## Using it

```bash
cd cspjst
# change a shared file: edit it here, in LIBFORGE/shared/, never in a repo
LIBFORGE/sync.sh --check            # which copies differ
LIBFORGE/sync.sh                    # copy them out
./retrolib-audit.sh --build         # every repo still follows the guide and builds clean
# then commit the copies in each repo
```

A new library: follow `retrolib-new-repo.md`. Its step 7 runs `LIBFORGE/sync.sh NEWLIB`, which puts the shared files into a repo that doesn't have the agreement yet.

## Synergy and LIBFORGE

Synergy is Jeremy's general operating model for long projects with Claude: WELFARE first, stakeholders, a code of conduct, departments, historiography and handovers (the project-bootstrap skill). For a small library that is too much; Jeremy judged so for MOUSELIB. LIBFORGE keeps the parts that pay for themselves at that scale: the agreement, the historiography and the handovers. It adds what a family of eight small repos needs and Synergy doesn't cover: shared conventions, an audit, release and vendoring scripts, and a single place to change them.

## Status

Set up 26 Dec 2026; on GitHub at https://github.com/cspjst/LIBFORGE. Clone it beside the libraries, in `cspjst/`. The audit run from here (`shared/repo/claude/retrolib-audit.sh`) finds the repos beside LIBFORGE.
