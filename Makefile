CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6140
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6140 demo
grafico:
	./bin/ara6140 grafico assets/grafico.svg
serve:
	./bin/ara6140 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6140 demo
	./bin/ara6140 grafico /tmp/ara6140-grafico.svg
	diff assets/grafico.svg /tmp/ara6140-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6140-bin
clean:
	rm -f bin/ara6140
