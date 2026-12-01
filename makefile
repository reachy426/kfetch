UNAME := $(shell uname)
PREFIX ?= $(if $(filter Darwin,$(UNAME)),/usr/local,/usr)
MANDIR ?= $(PREFIX)/share/man

default:
	@printf "targets:\n  make install\n  make uninstall\n"

install:
	@mkdir -p $(DESTDIR)$(PREFIX)/bin $(DESTDIR)$(MANDIR)/man1
	@install -m 755 jfetch $(DESTDIR)$(PREFIX)/bin/jfetch
	@install -m 644 jfetch.1 $(DESTDIR)$(MANDIR)/man1/jfetch.1

uninstall:
	@rm -f $(DESTDIR)$(PREFIX)/bin/jfetch
	@rm -rf $(DESTDIR)$(MANDIR)/man1/jfetch.1*
