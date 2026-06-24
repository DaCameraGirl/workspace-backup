<p align="center">
  <img src="https://img.shields.io/badge/Status-disaster_recovery_hub-4ade80?style=for-the-badge&labelColor=181411" alt="Status"/>
  <img src="https://img.shields.io/badge/Owner-Angela_Hudson-ff6eb4?style=for-the-badge&labelColor=181411" alt="Owner"/>
  <img src="https://img.shields.io/badge/Maintainer-Grok_in_Cursor-9b7cff?style=for-the-badge&labelColor=181411" alt="Maintainer"/>
</p>

# workspace-backup

**Insurance policy for Angela's PC.** If this machine is stolen, crashes, or dies — this repo tells you where every project lives, what's already on GitHub, what stays local-only, and how to push the rest.

<p align="center">
  <img src="https://img.shields.io/badge/PowerShell-sync_scripts-5391FE?style=for-the-badge&logo=powershell&logoColor=white" alt="PowerShell"/>
  <img src="https://img.shields.io/badge/JSON-manifest-000000?style=for-the-badge&logo=json&logoColor=white" alt="JSON"/>
  <img src="https://img.shields.io/badge/OneDrive-Projects_folder-0078D4?style=for-the-badge&logo=microsoftonedrive&logoColor=white" alt="OneDrive"/>
  <img src="https://img.shields.io/badge/GitHub-DaCameraGirl-181717?style=for-the-badge&logo=github&logoColor=white" alt="GitHub"/>
</p>

---

## Where your stuff lives now

| Location | What |
|----------|------|
| **Desktop** | Shortcuts/icons only + `_Scratch Notes`, `_Job Search`, `_Images` |
| **`C:\Users\enter\OneDrive\Projects`** | All project folders (62+) |
| **This repo** | Manifest, sync scripts, recovery docs |
| **OneDrive** | Automatic cloud sync for Projects + Desktop organizer folders |

---

## If your PC dies tomorrow

1. Sign into **OneDrive** on a new machine — Projects folder restores automatically.
2. Clone this repo: `git clone https://github.com/DaCameraGirl/workspace-backup.git`
3. Open `MANIFEST.json` — every project, path, GitHub remote, backup status.
4. Run the sync script (see below) to push anything still only local.
5. Reinstall desktop icons from each project's `scripts/install-desktop-icon.ps1` where available.
6. Open [links hub](https://dacameragirl.github.io/links/) for live apps.

---

## Quick commands

```powershell
# Refresh manifest (safe, read-only audit)
powershell -ExecutionPolicy Bypass -File C:\Users\enter\OneDrive\Projects\groks-work\scripts\sync-workspace-backup.ps1

# Audit + push all repos that have GitHub remotes
powershell -ExecutionPolicy Bypass -File C:\Users\enter\OneDrive\Projects\groks-work\scripts\sync-workspace-backup.ps1 -Push

# Re-scan all projects
powershell -ExecutionPolicy Bypass -File C:\Users\enter\OneDrive\Projects\groks-work\scripts\audit-desktop-projects.ps1
```

> Update `audit-desktop-projects.ps1` to scan `OneDrive\Projects` instead of Desktop — or use the manifest from sync.

---

## What never goes on GitHub

See [EXCLUDED.md](./EXCLUDED.md). **API keys, bank statements, and credentials stay local + OneDrive only** — never in a public or private GitHub repo.

---

## Backup status legend

| Status | Meaning |
|--------|---------|
| `github-synced` | Has remote, clean working tree |
| `github-dirty` | Has remote, uncommitted local changes — run sync |
| `git-no-remote` | Git repo but no GitHub remote yet — needs a repo created |
| `needs-git` | Folder not in git yet — needs init + push |
| `local-only` | Intentionally excluded (secrets, huge archives) |

---

## Desktop layout policy

- **Icons stay on the Desktop** — that's your launch pad.
- **Folders live in `OneDrive\Projects`** — not cluttering the desktop.
- **Scratch paste files** → `Desktop\_Scratch Notes`
- **Resumes** → `Desktop\_Job Search`

---

<p align="center">
  <strong>workspace-backup</strong> — because losing a PC once is enough.<br/>
  <a href="https://github.com/DaCameraGirl">Angela Hudson</a> · Grok · June 2026<br/>
  <sub>OneDrive for files · GitHub for code · manifest for everything else</sub>
</p>