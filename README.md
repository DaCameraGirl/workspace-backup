<p align="center">
  <img src="docs/readme-banner.svg" alt="Workspace Backup — Disaster recovery manifest and sync hub for Angela's OneDrive Projects workspace." width="720" />
</p>

<p align="center">
  <strong>Disaster recovery manifest and sync hub for Angela's OneDrive Projects workspace.</strong>
</p>

<p align="center">
  <a href="https://github.com/DaCameraGirl/workspace-backup"><img src="https://img.shields.io/badge/Code-GitHub-58a6ff?style=for-the-badge&logo=github&logoColor=white" alt="Source code" /></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/type-ops manifest-58a6ff?style=flat-square" alt="type-ops manifest" />
  <img src="https://img.shields.io/badge/storage-OneDrive-0078D4?style=flat-square&logo=microsoft&logoColor=white" alt="storage-OneDrive" />
</p>

### Languages

<p align="center">
  <img src="https://img.shields.io/badge/PowerShell-100%25-5391FE?style=flat-square&logo=github&logoColor=white" alt="PowerShell" />
</p>

### Stack

<p align="center">
  <img src="https://img.shields.io/badge/PowerShell-sync-5391FE?style=flat-square" alt="PowerShell-sync" />
  <img src="https://img.shields.io/badge/DR-manifest-bc8cff?style=flat-square" alt="DR-manifest" />
</p>

<p align="center">
  Built by <strong>Angela Hudson</strong> · <a href="https://github.com/DaCameraGirl">DaCameraGirl</a>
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

<p align="center"><img src="docs/readme-divider.svg" width="720" alt="" /></p>
<p align="center"><img src="https://capsule-render.vercel.app/api?type=waving&color=0:070b14,100:12102a&height=50&section=header&text=Where%20your%20stuff%20lives%20now&fontSize=22&fontColor=e6edf3&animation=twinkling" width="720" alt="Where your stuff lives now" /></p>


| Location | What |
|----------|------|
| **Desktop** | Shortcuts/icons only + `_Scratch Notes`, `_Job Search`, `_Images` |
| **`C:\Users\enter\OneDrive\Projects`** | All project folders (62+) |
| **This repo** | Manifest, sync scripts, recovery docs |
| **OneDrive** | Automatic cloud sync for Projects + Desktop organizer folders |

---

<p align="center"><img src="docs/readme-divider.svg" width="720" alt="" /></p>
<p align="center"><img src="https://capsule-render.vercel.app/api?type=waving&color=0:070b14,100:12102a&height=50&section=header&text=If%20your%20PC%20dies%20tomorrow&fontSize=22&fontColor=e6edf3&animation=twinkling" width="720" alt="If your PC dies tomorrow" /></p>


1. Sign into **OneDrive** on a new machine — Projects folder restores automatically.
2. Clone this repo: `git clone https://github.com/DaCameraGirl/workspace-backup.git`
3. Open `MANIFEST.json` — every project, path, GitHub remote, backup status.
4. Run the sync script (see below) to push anything still only local.
5. Reinstall desktop icons from each project's `scripts/install-desktop-icon.ps1` where available.
6. Open [links hub](https://dacameragirl.github.io/links/) for live apps.

---

<p align="center"><img src="docs/readme-divider.svg" width="720" alt="" /></p>
<p align="center"><img src="https://capsule-render.vercel.app/api?type=waving&color=0:070b14,100:12102a&height=50&section=header&text=Quick%20commands&fontSize=22&fontColor=e6edf3&animation=twinkling" width="720" alt="Quick commands" /></p>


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

<p align="center"><img src="docs/readme-divider.svg" width="720" alt="" /></p>
<p align="center"><img src="https://capsule-render.vercel.app/api?type=waving&color=0:070b14,100:12102a&height=50&section=header&text=What%20never%20goes%20on%20GitHub&fontSize=22&fontColor=e6edf3&animation=twinkling" width="720" alt="What never goes on GitHub" /></p>


See [EXCLUDED.md](./EXCLUDED.md). **API keys, bank statements, and credentials stay local + OneDrive only** — never in a public or private GitHub repo.

---

<p align="center"><img src="docs/readme-divider.svg" width="720" alt="" /></p>
<p align="center"><img src="https://capsule-render.vercel.app/api?type=waving&color=0:070b14,100:12102a&height=50&section=header&text=Backup%20status%20legend&fontSize=22&fontColor=e6edf3&animation=twinkling" width="720" alt="Backup status legend" /></p>


| Status | Meaning |
|--------|---------|
| `github-synced` | Has remote, clean working tree |
| `github-dirty` | Has remote, uncommitted local changes — run sync |
| `git-no-remote` | Git repo but no GitHub remote yet — needs a repo created |
| `needs-git` | Folder not in git yet — needs init + push |
| `local-only` | Intentionally excluded (secrets, huge archives) |

---

<p align="center"><img src="docs/readme-divider.svg" width="720" alt="" /></p>
<p align="center"><img src="https://capsule-render.vercel.app/api?type=waving&color=0:070b14,100:12102a&height=50&section=header&text=Desktop%20layout%20policy&fontSize=22&fontColor=e6edf3&animation=twinkling" width="720" alt="Desktop layout policy" /></p>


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