# Contributing to Student OS X

Contributions that strengthen verification accuracy, academic spaced-repetition methods, scholarship COA analysis, or offline-first performance are welcome.

## Development Workflow

1. Fork the repository and create a feature branch (`git checkout -b feat/your-feature`).
2. Keep dependencies lightweight — Student OS X must run comfortably on 8 GB RAM machines without a dedicated GPU.
3. Add or update unit tests in `tests/test_engines.py` or `tests/test_api.py`.
4. Verify all tests pass:
   ```bash
   PYTHONPATH=src python3 -m unittest discover -s tests -v
   ```
5. Never commit real personal data, API keys, or `.db` files.
6. Open a pull request describing the problem solved and verification steps.
