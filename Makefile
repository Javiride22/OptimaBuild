.PHONY: check
check:
	@for file in lib/optima_build/*.rb; do ruby -c $$file || exit 1; done