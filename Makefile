FINC ?= /home/rossen/dev/finc/bin/finc
FINCROOT ?= /home/rossen/dev/finc

.PHONY: deps build build-win run test clean

deps:
	$(FINC) get

build: deps
	FINCROOT=$(FINCROOT) FINCORE_ROOT=$(FINCROOT) $(FINC) build -o finc-tetris .

build-win: deps
	FINCROOT=$(FINCROOT) FINCORE_ROOT=$(FINCROOT) $(FINC) build --target=windows_amd64 -o finc-tetris.exe .

test: build
	./finc-tetris --test

run: build
	./finc-tetris

clean:
	rm -f finc-tetris finc-tetris.exe
