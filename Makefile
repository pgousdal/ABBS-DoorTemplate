.PHONY: check aminet aminet-check clean

check:
	./scripts/check-source.sh
	./tests/test-template.sh

aminet:
	./scripts/build-aminet.sh

aminet-check: aminet
	./scripts/check-aminet.sh

clean:
	rm -rf dist
