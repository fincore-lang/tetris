FINC ?= finc

.PHONY: deps build build-win build-web build-avr-bot live run test clean

deps:
	$(FINC) get

build: deps
	$(FINC) build -o finc-tetris .

build-win: deps
	$(FINC) build --target=windows_amd64 -o finc-tetris.exe .

build-web: deps
	$(FINC) build --target=web -o finc-tetris.html .

build-avr-bot:
	cd avr_bot && $(FINC) get && $(FINC) build --target=atmega32u4 -o ../avr_bot.hex .

live: deps
	$(FINC) watch --live -o finc-tetris .

test:
	$(FINC) test -v ./game

run: build
	./finc-tetris

clean:
	rm -f finc-tetris finc-tetris.exe finc-tetris.html finc-tetris.fcpatch avr_bot.hex
