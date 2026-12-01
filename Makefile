FINC ?= /home/rossen/dev/finc/bin/finc
FINCROOT ?= /home/rossen/dev/finc

.PHONY: deps build build-win build-web build-avr-bot live run test clean

deps:
	$(FINC) get

build: deps
	FINCROOT=$(FINCROOT) FINCORE_ROOT=$(FINCROOT) $(FINC) build -o finc-tetris .

build-win: deps
	FINCROOT=$(FINCROOT) FINCORE_ROOT=$(FINCROOT) $(FINC) build --target=windows_amd64 -o finc-tetris.exe .

build-web: deps
	FINCROOT=$(FINCROOT) FINCORE_ROOT=$(FINCROOT) $(FINC) build --target=web -o finc-tetris.html .

build-avr-bot:
	cd avr_bot && $(FINC) get && FINCROOT=$(FINCROOT) FINCORE_ROOT=$(FINCROOT) $(FINC) build --target=atmega32u4 -o ../avr_bot.hex .

live: deps
	FINCROOT=$(FINCROOT) FINCORE_ROOT=$(FINCROOT) $(FINC) watch --live -o finc-tetris .

test: build
	./finc-tetris --test

run: build
	./finc-tetris

clean:
	rm -f finc-tetris finc-tetris.exe finc-tetris.html finc-tetris.fcpatch avr_bot.hex
