UNAME := $(shell uname)
PREFIX ?= $(if $(filter Darwin,$(UNAME)),/usr/local,/usr)
MANDIR ?= $(PREFIX)/share/man

default:
	@printf "targets:\n  make install\n  make uninstall\n"

install:
	@mkdir -p $(DESTDIR)$(PREFIX)/bin $(DESTDIR)$(MANDIR)/man1
	@install -m 755 kfetch $(DESTDIR)$(PREFIX)/bin/kfetch
	@install -m 644 kfetch.1 $(DESTDIR)$(MANDIR)/man1/kfetch.1

uninstall:
	@rm -f $(DESTDIR)$(PREFIX)/bin/kfetch
	@rm -rf $(DESTDIR)$(MANDIR)/man1/kfetch.1*
