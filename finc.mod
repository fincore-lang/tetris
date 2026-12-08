module github.com/fincore-lang/tetris

finc 0.48.0
require github.com/fincore-lang/vulkan v0.6.0
require github.com/fincore-lang/window v0.7.0

target (
	web     .         --target=web -o finc-tetris.html
	win     .         --target=windows_amd64 -o finc-tetris.exe
	avr-bot ./avr_bot --target=atmega32u4 -o avr_bot.hex
)
