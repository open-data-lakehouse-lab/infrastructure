.PHONY: help bootstrap validate clean

help:
	@echo "Open Data Lakehouse Lab infrastructure"
	@echo ""
	@echo "Available targets:"
	@echo "  bootstrap  Prepare the local infrastructure foundation"
	@echo "  validate   Validate the local infrastructure foundation"
	@echo "  clean      Clean generated local infrastructure artifacts"

bootstrap:
	./scripts/bootstrap.sh

validate:
	./scripts/validate.sh

clean:
	./scripts/clean.sh
