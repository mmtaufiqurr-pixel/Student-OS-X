# Privacy Guide for Public Repository Publishing

Before pushing your fork or customization of Student OS X to a public GitHub repository, verify:

1. **Never commit `config/profile.local.yaml`**: Keep real household income, freelance earnings, birthdates, phone numbers, and document paths strictly inside `config/profile.local.yaml` (gitignored).
2. **Never commit `.env` or `secrets/`**: Keep Anthropic, Gemini, and Google OAuth credentials in `.env` and `secrets/` only.
3. **Never commit `data/student_os_x.db`**: Your live SQLite database stays strictly local. Use `studentosx backup` to create encrypted `.enc` backups for offline/cloud storage.
4. **Financial Conflict Rule**: When historical financial records conflict, Student OS X flags `financial_conflict_flag = 1` and refuses to auto-populate financial aid figures until reconfirmed locally.
