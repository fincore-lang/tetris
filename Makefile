FINC ?= /home/rossen/dev/finc/bin/finc
FINCROOT ?= /home/rossen/dev/finc

.PHONY: deps shaders build run test clean

deps:
	$(FINC) get

shaders: shaders/quad.vert.spv shaders/quad.frag.spv

shaders/quad.vert.spv: shaders/quad.vert
	glslc -o $@ $<

shaders/quad.frag.spv: shaders/quad.frag
	glslc -o $@ $<

build: deps shaders
	FINCROOT=$(FINCROOT) FINCORE_ROOT=$(FINCROOT) $(FINC) build -o finc-tetris .

test: build
	./finc-tetris --test

run: build
	./finc-tetris

clean:
	rm -f finc-tetris shaders/*.spv
