.PHONY: up test nuke

up:
	@mkdir -p data reports
	@echo "Prepared workspace (data, reports)"

test:
	@bash tests/validate_report.sh

nuke:
	@rm -rf data reports
	@echo "Cleaned workspace"
