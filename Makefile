CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4839-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4839 demo
grafico:
	./bin/ara4839 grafico assets/grafico.svg
serve:
	./bin/ara4839 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4839 demo
	./bin/ara4839 grafico /tmp/ara4839-grafico.svg
	diff assets/grafico.svg /tmp/ara4839-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4839-bin
clean:
	rm -f bin/ara4839-bin
