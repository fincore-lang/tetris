FINC ?= finc
K1B  ?= ../fcodegen/x64/k1b

FMS_COMMON := ../fmir/ir/types.fms ../fcodegen/spirv/spirv.fms \
	fms/effects.fms fms/game.fms fms/font.fms fms/render.fms fms/app.fms fms/vk.fms

.PHONY: deps build build-win build-web build-avr-bot build-fms build-fms-linux build-fms-windows live run test clean

build-fms: build-fms-linux build-fms-windows

build-fms-linux:
	mkdir -p bin
	(for f in $(FMS_COMMON) ../fmir/std/linux/syscall.fms fms/platform_linux.fms; do printf "; #file %s\n" "$$f"; cat "$$f"; printf "\n"; done) | $(K1B) > bin/tetris-linux
	chmod +x bin/tetris-linux

build-fms-windows:
	mkdir -p bin
	(printf "; target: windows-x64-gui\n"; cat $(FMS_COMMON) fms/platform_windows.fms) | $(K1B) > bin/tetris-windows.exe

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
