# Portfolio Workspace Rules

## 1. Resume Updates — Automatic, Fast, Zero Questions
Whenever the user adds, replaces, or mentions updating a resume PDF in this repository:
- **Do NOT ask for permission or ask clarifying questions** regarding updating or uploading the resume (including detecting the PDF, updating `index.html`, committing, or pushing the resume update to GitHub).
- **Act immediately** using the `.agents/skills/update-resume/SKILL.md` workflow:
  1. Detect the newest `*.pdf` file in the repository root.
  2. Run `.agents/skills/update-resume/scripts/sync-pdf-links.ps1` to update all PDF filenames, download attributes, copy-link URLs, cache-busting `?v=YYYYMMDD` query params, and file size (`KB`) in `index.html`.
  3. Read the resume PDF directly (`read_file`) and quickly sync any updated details in `index.html` (YOE/experience duration, summary, experience bullets, skills, projects, education, certifications/publications, and page count) while preserving the existing design and layout.
  4. Verify all `.pdf` references in `index.html` point to the new PDF filename.
  5. Stage, commit, and push the resume PDF and `index.html` changes to `origin/main` right away.

## 2. All Other Changes — Ask Permission First
- For **any task or change unrelated to updating/uploading the resume** (e.g., redesigning the portfolio, changing layout/CSS, editing unrelated sections, adding new features, modifying `vercel.json` or configuration files, or deleting unrelated files), **always ask the user for permission before making changes or pushing**.
