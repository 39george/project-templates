.PHONY: run dev build clean logs

run: dev

dev:
	@echo "🚀 Running Lapis server..."
	lx --lua-version 5.1 exec lapis server development --no-loader

build:
	lx --lua-version 5.1 exec lapis build

clean:
	rm -f nginx.conf.compiled logs/nginx.pid

logs:
	tail -f logs/error.log
