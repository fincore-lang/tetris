FINC ?= /home/rossen/dev/finc/bin/finc
FINCROOT ?= /home/rossen/dev/finc

.PHONY: deps shaders build build-win run test clean

deps:
	$(FINC) get

shaders: shaders/quad.vert.spv shaders/quad.frag.spv

shaders/quad.vert.spv: shaders/quad.vert
	glslc -o $@ $<

shaders/quad.frag.spv: shaders/quad.frag
	glslc -o $@ $<

build: deps shaders
	FINCROOT=$(FINCROOT) FINCORE_ROOT=$(FINCROOT) $(FINC) build -o finc-tetris .

build-win: deps shaders
	FINCROOT=$(FINCROOT) FINCORE_ROOT=$(FINCROOT) $(FINC) build --target=windows_amd64 -o finc-tetris.exe .

test: build
	./finc-tetris --test

run: build
	./finc-tetris

clean:
	rm -f finc-tetris finc-tetris.exe shaders/*.spv
