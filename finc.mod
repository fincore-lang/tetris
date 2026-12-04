module github.com/fincore-lang/tetris

finc 0.31.0
require github.com/fincore-lang/vulkan v0.5.0
require github.com/fincore-lang/window v0.5.0

target (
	web     .         --target=web -o finc-tetris.html
	win     .         --target=windows_amd64 -o finc-tetris.exe
	avr-bot ./avr_bot --target=atmega32u4 -o avr_bot.hex
)
