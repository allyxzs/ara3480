CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3480-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3480 demo
grafico:
	./bin/ara3480 grafico assets/grafico.svg
serve:
	./bin/ara3480 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3480 demo
	./bin/ara3480 grafico /tmp/ara3480-grafico.svg
	diff assets/grafico.svg /tmp/ara3480-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3480-bin
clean:
	rm -f bin/ara3480-bin
