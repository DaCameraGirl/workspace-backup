# Never push these to GitHub

Even in a **private** repo — credentials and financial files belong in OneDrive/local only.

| Folder | Why | Backup instead |
|--------|-----|----------------|
| `API_KEYS` | API keys, tokens, secrets | OneDrive sync only. Consider a password manager. |
| `Bank_Statement` | Financial documents | OneDrive + encrypted backup drive |
| `Claude_Resume` | Personal documents | OneDrive + `_Job Search` on Desktop |
| `CODEX_SESSIONS` | May contain session tokens | OneDrive only |
| `Reports_2022` | ~1.8 GB archive | OneDrive only (too large for git) |

## Before creating a new GitHub repo

1. Check for `.env`, `*key*`, `*secret*`, `*password*` files
2. Add them to `.gitignore` first
3. Use GitHub private repos for work-in-progress client code
4. Run `git status` before every first push