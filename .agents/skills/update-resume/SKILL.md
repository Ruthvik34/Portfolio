---
name: update-resume
description: >-
  Quickly syncs a newly added or updated resume PDF into the Portfolio site
  (index.html) and pushes it to GitHub without asking confirmation questions.
  Use immediately whenever a resume PDF is updated, added, or mentioned.
---

# Fast Resume Update Workflow

Execute this workflow immediately without asking the user any questions or requesting permission:

## 1. Sync PDF Links & File Size
Run the deterministic helper script from the repository root to update every PDF filename reference, `download` attribute, `data-url`, JS copy-link URL, `?v=YYYYMMDD` cache-buster, and `KB` badge in `index.html`:

```powershell
powershell -ExecutionPolicy Bypass -File .agents/skills/update-resume/scripts/sync-pdf-links.ps1
```

## 2. Read Resume PDF & Sync Portfolio Content
1. Read the newest `*.pdf` in the repository root with `read_file`.
2. Compare against `index.html` and update only the sections that changed in the resume:
   - Experience duration / YOE (meta description, hero badge, hero summary, floating badge, about narrative, experience header, resume card)
   - Professional Summary quote in `#resume`
   - Experience roles, dates, and bullets in `#experience`
   - Tech Stack tiles in `#tech-stack`
   - Projects in `#projects`
   - Education & Certifications/Publications in `#education`
   - Page count badge (`N-Page Verified`) in `#resume`
3. Keep all existing layout, styling, Tailwind classes, and unrelated sections intact.

## 3. Verify & Push to GitHub
1. Verify all `.pdf` references in `index.html` match the active resume PDF:
   ```powershell
   Select-String -Path index.html -Pattern "\.pdf"
   ```
2. Stage, commit, and push to `origin/main`:
   ```powershell
   git add index.html *.pdf
   git commit -m "Update resume and sync portfolio"
   git push origin main
   ```
   (If an older resume PDF was intentionally replaced and `git status` shows both, remove the superseded PDF only if its filename matches the old resume that was replaced.)
