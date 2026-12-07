# Security Policy

## Threat Model & Privacy-by-Default Architecture

Student OS X handles sensitive academic, application, and financial-aid planning workflows. To make it safe to host as a **public GitHub repository**, the codebase enforces strict separation between public code/templates and private local data:

1. **Gitignored Private State**: `.env`, `data/`, `*.db`, `*.enc`, `secrets/`, `credentials.json`, `token.json`, and `config/profile.local.yaml` are excluded via `.gitignore`.
2. **Encrypted Local Backups**: `SecurityVault` (`src/student_os_x/engines/security.py`) encrypts SQLite snapshots using Fernet (AES-128-CBC + HMAC-SHA256) with a 390,000-iteration PBKDF2-HMAC-SHA256 key derivation and random 16-byte salt.
3. **Outbound PII Redaction**: Before any prompt leaves the machine to an external LLM API, `SecurityVault.redact_pii()` strips email addresses, phone numbers, and inline API secrets.
4. **No Autonomous External Actions**: The system never submits applications, sends emails, or discloses financial data without explicit human authorization.

## Reporting a Vulnerability

If you discover a security issue, please open a private security advisory on GitHub or contact the repository maintainer directly rather than posting exploit details publicly.
