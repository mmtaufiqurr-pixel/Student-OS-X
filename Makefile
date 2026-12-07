.PHONY: install init seed serve test dashboard audit clean

PYTHON ?= python3

install:
	$(PYTHON) -m pip install -e .

init:
	PYTHONPATH=src $(PYTHON) -m student_os_x init --demo

serve:
	PYTHONPATH=src $(PYTHON) -m student_os_x serve --host 127.0.0.1 --port 8787

dashboard:
	PYTHONPATH=src $(PYTHON) -m student_os_x cmd "/dashboard"

audit:
	PYTHONPATH=src $(PYTHON) -m student_os_x cmd "/audit"

test:
	PYTHONPATH=src $(PYTHON) -m unittest discover -s tests -v

clean:
	rm -rf build dist *.egg-info .pytest_cache .ruff_cache
	find . -name "__pycache__" -type d -exec rm -rf {} +
