WANGC  ?= wangc
PREFIX ?= $(HOME)/.local/bin

.PHONY: all build install test clean

all: build

build:
	$(WANGC) build --strip src/whex.wg -o whex

install: build
	mkdir -p $(PREFIX)
	cp whex $(PREFIX)/whex

clean:
	rm -f whex

test: build
	@sh tests/smoke.sh
