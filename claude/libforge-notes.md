# LIBFORGE notes

Owner: Jeremy; Claude keeps it current at the end of each session. Read `shared/repo/claude/claude-agreement.md` first: LIBFORGE keeps its master copy there, not in `claude/`, so that the audit doesn't take LIBFORGE for a ninth library (it finds repos by `claude/claude-agreement.md`).

## Handover (1 Jan 2027): a short root

- **Five files moved from every repo's root into `src/`** (Jeremy asked, Claude did): `.clangd`, `compile_flags.txt`, `transfer.sh`, `vendor.sh`, `README.md.in`. Jeremy: "the longer that first list is on github the less likely people will scroll down". Run `src/transfer.sh` and `src/vendor.sh CGA`.
- The masters are in `shared/repo/src/`. `compile_flags.txt` now has `-I.` and `-Iinclude`. Each `src/CMakeLists.txt` reads `README.md.in` from beside it.
- The audit checks the files in `src/`, and flags any of the five left at a root.
- `sync.sh` only adds and updates: a master that moves leaves its old copies behind, to be removed in each repo.
- Checked: the audit with `--build` on all nine; in a scratch copy, a release, a vendoring, and a new repo made from the guide.
- **`src/README.md`** (Jeremy asked, Claude wrote): a shared table of the standard files and folders in `src/`. It is the same in every repo, so it leaves out one-offs (ENVLIB's `nschk.sh`, CGALIB's `BENCH/` and `.old` files).
- Older notes that say `./transfer.sh`, `./vendor.sh` or a root `README.md.in` mean the files now in `src/`.

## Handover (27 Dec 2026)

- **Audit: init / deinit considerations (Jeremy asked, Claude wrote; 80c86b7):** `retrolib-audit.sh` prints `consider:` lines for each type in a library's own headers with `x_new` but no `x_init`, or `x_init` and `x_free` but no `x_deinit`. Jeremy: "more nuanced so to flag for consideration more than anything": they don't fail a repo or change the exit status. Synced to the eight repos and the cspjst root, committed in each, and pushed.
- First flags: CGALIB `cga_hi_bmp_slice` (no deinit, rightly: it owns nothing), CGALIB `cga_hi_bmp_strip` (no init), ACTORLIB `actor_cursor` (no deinit).
- **Minimum versions in full (Jeremy asked, Claude wrote; 27 Dec, late):** the setup guide's version template adds `XXX_VERSION_FULL` (`0xMMmmpp`), step 5 says minimums are `0xMMmmpp` compared with `<LIB>_VERSION_FULL`, and the README Minimum column gives full versions. The audit flags a repo without `_FULL`, a minimum in the old 4-digit form, or a check comparing `<LIB>_VERSION`. All eight repos changed and re-released to match (ACTORLIB notes, 27 Dec).

## Start here (handover, 26 Dec 2026)

**State:** set up by Claude at Jeremy's request on 26 Dec 2026, first locally; later that day Jeremy asked for the remote, and Claude created https://github.com/cspjst/LIBFORGE, public like the libraries, with the README's first line as the description and topics retrocomputing, dos, 8086, c99, open-watcom, ibm-pc, claude-code, developer-workflow. No Trello board (Jeremy).

**What it is:** the master copies of every file the eight RETROLIB repos share, `sync.sh` to copy them out, and a README explaining how Jeremy and Claude work. See README.md.

**Rules:**
- Change a shared file in `shared/`, never in a repo; then `sync.sh`, then `retrolib-audit.sh`, then commit the copies in each repo.
- The audit checks every repo's copies, and the cspjst root's, against `shared/`, when LIBFORGE is beside the repos.
- `.clangd` stays per repo (ACTORLIB's has `-DGFX_CGA`); the setup guide's scaffold writes the base one.
- Keep no `claude/claude-agreement.md` here (see above).

**Checked (26 Dec):** in a scratch copy of the eight repos and LIBFORGE, `sync.sh` updated the 27 copies that the LIBFORGE edits changed and then reported none; the audit, run from a repo and from LIBFORGE, passed every repo but ACTORLIB (its `gfx_cga.c` has no author header, Jeremy's file); a repo made by following the guide with `sync.sh NEWLIB` passed the audit with `--build`; a copy changed in one repo was reported by both the audit and `sync.sh --check`. Then synced for real.

**Changes made with it (26 Dec):** the agreement names LIBFORGE as the master; the setup guide's steps 5 and 7 take the shared files from `sync.sh`; its glyph table has an F, for LIBFORGE's banner; the audit finds the root from inside LIBFORGE and checks the copies; `cspjst/CLAUDE.md` points here. Synced, committed and pushed in all eight repos (26 Dec).

- **DS in `__asm` (Jeremy agreed, 1 Jan 2027):** the style guide now says to load DS before naming a variable, and the audit disassembles each release to check (`ds_scan`; needs `wlib` and `wdis`). It names the three faulty routines in BIOSLIB 0.10.0 and passes every current release. It reads straight down and doesn't follow jumps, and repos with no release aren't checked.
- **Named Claudes (Jeremy, 2 Jan 2027):** with HGALIB starting beside ACTORLIB, each repo's Claude has a name, announces it at the start of a session and signs its commits with it. Suggested by actor_claude; the greeting is Jeremy's. Rules in the agreement, "Which Claude".
