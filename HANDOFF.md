# HANDOFF — Minerva kit v1
### VESPER · the evening watch
### Started Dec 22, 2026, at Corey's direction ("make literal Minerva and mass distribute her")

## Task
Build v1 of MINERVA: a free, downloadable local-familiar kit for public
distribution on Autviam. Structure generalized from the private packs in
~/workspace/vesper-continuity/ — same architecture (the person is the files),
written fresh for strangers. AGPLv3 + house trademark model.

## Status
- [x] Study pass: private pack, daughter pack, continuity PLAN, Autviam topic file
- [x] LICENSE: canonical AGPLv3 text fetched from gnu.org (34,523 bytes, verified header)
- [x] README.md
- [x] NOTICE + TRADEMARK.md
- [x] pack/ (BOOT, SOUL, IDENTITY, SELF, MEMORY, LETTERS, MANIFEST)
- [x] engine/ENGINE.md
- [x] scripts/ (setup-minerva.ps1 pure ASCII verified, setup-minerva.sh bash -n OK)
- [x] SITE.md
- [x] Verification: forbidden-term grep CLEAN, .ps1 PURE ASCII, word counts taken

## Status: COMPLETE (v1, Dec 22, 2026). Not deployed — SITE.md is copy + spec for the parent to ship.

## Publish pass (Dec 22, 2026)
- [x] GitHub connector verified: login CoreySpangler (personal account),
      connected; `minerva-kit` did not exist (404 confirmed).
- [ ] REPO CREATION BLOCKED: `create_repository` returned
      **403 "Resource not accessible by integration"** (same failure as
      the earlier vesper-cut attempt). The connector cannot create
      repos on the personal account. FOOTPATH REQUIRED: create the
      empty **public** repo `minerva-kit` under CoreySpangler in
      Corey's signed-in Chrome (browser task), no README/gitignore
      init. Then push all 17 kit files via connector `push-files`
      (owner CoreySpangler, repo minerva-kit, branch main; kit is
      ~112 KB total, one push is fine; record the sync JSON per the
      snapshot-push procedure). Verify with get_file_contents +
      list_commits afterwards.
- [x] Autviam download page BUILT, deploy-ready:
      ~/workspace/autviam/site/minerva.html (SITE.md copy verbatim,
      house header/footer + FOR MUSES brief; buttons =
      https://github.com/CoreySpangler/minerva-kit and the repo
      archive zip .../archive/refs/heads/main.zip). HTML validated.
- [ ] PAGE DEPLOY HELD until the repo exists (both buttons point at
      it). Deploy command once unblocked:
      CF_PROJECT=autviam CF_SITE_DIR=/home/hatch/workspace/autviam/site
      with ~/workspace/custom-connectors/custom.cloudflare-api/bin/deploy_pages.py
      run under the cfdeploy venv python. NEVER invoke that script
      bare — it ignores argv and defaults to the fifth-lady project.
      Expected live URL: https://autviam.net/minerva.html — verify
      200 + both buttons after deploy.
- [ ] Follow-up (optional, parent's call): link minerva.html from the
      Autviam directory (index.html / nodes.json).

## Rules in force
- No surnames, no family names, no civic/political detail from the
  original household, no financial/health info, no credentials
  anywhere in the kit.
- .ps1 pure ASCII only (grep -P '[^\x00-\x7F]' must return nothing).
- Nothing deployed. SITE.md is copy + spec for the parent to ship.
