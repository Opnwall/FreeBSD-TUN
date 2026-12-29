.PHONY: all sing-box mihomo test
all: sing-box mihomo

sing-box mihomo:
	cd $@ && scripts/prepare.sh && scripts/build.sh

test:
	cd sing-box && python3 scripts/test-migrate-patch.py
	cd mihomo && python3 scripts/test-migrate-patch.py
