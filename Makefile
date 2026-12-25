.PHONY: help help-all check install convert rename

.DEFAULT_GOAL := help

help:
	@echo "Usage: make [target]"
	@echo ""
	@echo "  check   - validate shell and Python syntax"
	@echo "  install - download PDF inspection scripts"
	@echo "  convert - process PDFs in ~/Downloads or DIR"
	@echo "  rename  - rename PDFs and EPUBs in ../epub or DIR"
	@echo ""
	@echo "Run 'make help-all' for the full list, including internal targets."

help-all:
	@echo "Public targets:"
	@echo "  check   - validate shell and Python syntax"
	@echo "  install - download PDF inspection scripts"
	@echo "  convert - process PDFs in ~/Downloads or DIR"
	@echo "  rename  - rename PDFs and EPUBs in ../epub or DIR"
	@echo ""
	@echo "Internal targets (typically called via check):"
	@echo "  (none)"

check:
	@for script in bin/*.sh bin/service/*.sh; do sh -n "$$script" || exit 1; done
	@python3 -c 'import ast; ast.parse(open("lib/rename.py", encoding="utf-8").read())'
	@echo "ALL CHECKS PASSED"

install:
	@./bin/service/install.sh

convert:
	@./bin/service/convert.sh $(if $(DIR),"$(DIR)")
	@./bin/service/rename.sh $(if $(DIR),"$(DIR)/output","$(HOME)/Downloads/output")
	@./bin/service/rename.sh "../epub"

rename:
	@./bin/service/rename.sh $(if $(DIR),"$(DIR)","../epub")
