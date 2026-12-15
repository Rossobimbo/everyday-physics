.PHONY: check clean

check:
	mkdir -p build
	omc scripts/check_all.mos 2>&1 | tee build/check.log
	@if grep -qiE "error|false" build/check.log; then echo "check FAILED"; exit 1; else echo "check passed"; fi

clean:
	rm -rf build
