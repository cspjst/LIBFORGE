# LIBFORGE historiography

Why LIBFORGE and the RETROLIB working practice are the way they are: what was considered, what was found, and who decided. Chapters run in date order; times are GMT. Earlier chapters are only changed to correct facts.

---

## 1. From eight repos to one practice (7–26 Dec 2026, reconstruction)

*Reconstructed from the eight repos' `claude/` files, their git logs, and the Claude Code session of 24–26 Dec 2026, where most of it happened.*

### 1.1 The problem as it appeared
RETROLIB grew one repo at a time, and each new repo copied its build, README and conventions from whichever sibling was nearest. By 24 Dec there were eight, and the pattern lived only in the repos themselves. Jeremy: "do we have an md file that tells how to set up a new repo as per the big 8?" There wasn't one.

### 1.2 The agreement, before 24 Dec
- **7 Dec:** Claude created a duplicate MOUSELIB Trello board by not searching first. The agreement has said "search before creating" since.
- **13 Dec:** the commit rules: Claude's own work carries a `Co-Authored-By: Claude` trailer and the reason it was written (agreement, AI policy).
- **20 Dec:** the workshop rule: Claude's edits to Jeremy's files go in under his name, with no trailer, "as in a master painter's workshop, the finished work carries his signature" (agreement). The same day ACTORLIB was created, the seventh repo.
- Before that, MOUSELIB's notes record Jeremy judging his project-bootstrap process (Synergy: WELFARE, stakeholders, departments) too heavy for a small library. The historiography was kept as the only process.

### 1.3 What was done, 24–26 Dec, and by whom
- **24 Dec, DSALIB and the setup guide.** Jeremy created DSALIB; Claude scaffolded it at his request and wrote `retrolib-new-repo.md` from it, tested by regenerating DSALIB byte for byte.
- **24 Dec, the audit.** Jeremy asked for all eight repos to be audited against the guide. Claude found the drift (missing historiographies, old `.gitignore`s, 42 warnings, a hand-edited README on GitHub) and listed nine suggestions; Jeremy decided each one. Claude wrote `retrolib-audit.sh`, then `transfer.sh` and `vendor.sh`.
- **25 Dec, the C style guide.** Claude drafted `retrolib-c-style.md` from Jeremy's code. Where the code was split, Claude marked the point open rather than choose: Jeremy decided `if (` with a space and `f()` for empty parameter lists, asked for the legacy names and include guards to be fixed, and signed it off.
- **26 Dec, smaller rules from daily work.** clangd settings for Zed; file names in `img/` in capitals, to mark them as DOS files; DOSBox-X captures saved to one folder, kept out of the repos, and shown in a README gallery; Claude's test and demo files may say "Written by Claude" instead of the author block. Each became a check in the audit.
- **26 Dec, the guide tested against the audit.** Jeremy asked whether the setup guide met the audit's requirements. Claude made a repo by following the guide literally, in a scratch copy, and audited it: step 7 left out the style guide, and the clangd files were only a note. Both were fixed.
- **26 Dec, LIBFORGE.** Jeremy: the repo work "is similar to synergy but distinct enough to warrant its own repo". Claude suggested names (RETROWORKSHOP, RETROFORGE, RETROLIB-OPS, LIBSMITH); Jeremy chose LIBFORGE. He chose a local repo for now, master copies with a sync script rather than a snapshot, and no Trello board. Claude set it up and kept the agreement out of its `claude/`, because the audit finds libraries by that file.

**What it adds up to:** the practice was not designed up front. Each rule came from a concrete need in one repo, was decided by Jeremy, written down by Claude, and then enforced by the audit across all eight. LIBFORGE is the point where those rules stopped living in eight copies and got one home.

**Sources:** the eight repos' `claude/` files and git logs (agreement commits of 20 and 24 Dec; audit commits 24–25 Dec; style guide 25 Dec; clangd, img/ and capture commits 26 Dec); MOUSELIB `claude/mouselib-notes.md`; Claude Code session in `~/.claude/projects/-Users-jeremythornton-dosbox-cspjst-ACTORLIB/` (24–26 Dec 2026).
