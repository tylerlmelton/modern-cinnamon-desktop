PREFIX ?= /usr
SYSCONFDIR ?= /etc
DESTDIR ?=

BINDIR := $(PREFIX)/bin
APPDIR := $(PREFIX)/share/applications
AUTOSTARTDIR := $(SYSCONFDIR)/xdg/autostart
SKELDIR := $(SYSCONFDIR)/skel/.config/modern-cinnamon-defaults

.PHONY: all install uninstall check

all:
	@echo "Nothing to compile. Run 'make check' to validate or 'make install' to install."

install:
	install -d "$(DESTDIR)$(BINDIR)"
	install -m 0755 bin/modern-cinnamon-desktop-prompt "$(DESTDIR)$(BINDIR)/modern-cinnamon-desktop-prompt"

	install -d "$(DESTDIR)$(AUTOSTARTDIR)"
	install -m 0644 xdg/modern-cinnamon-desktop-prompt.desktop "$(DESTDIR)$(AUTOSTARTDIR)/modern-cinnamon-desktop-prompt.desktop"

	install -d "$(DESTDIR)$(APPDIR)"
	install -m 0644 applications/modern-cinnamon-desktop-apply.desktop "$(DESTDIR)$(APPDIR)/modern-cinnamon-desktop-apply.desktop"

	install -d "$(DESTDIR)$(SKELDIR)"
	install -m 0644 skel/.config/modern-cinnamon-defaults/.applied "$(DESTDIR)$(SKELDIR)/.applied"

uninstall:
	rm -f "$(DESTDIR)$(BINDIR)/modern-cinnamon-desktop-prompt"
	rm -f "$(DESTDIR)$(AUTOSTARTDIR)/modern-cinnamon-desktop-prompt.desktop"
	rm -f "$(DESTDIR)$(APPDIR)/modern-cinnamon-desktop-apply.desktop"
	rm -f "$(DESTDIR)$(SKELDIR)/.applied"

check:
	@bash -n bin/modern-cinnamon-desktop-prompt
	@echo "Shell script syntax OK."
	@if command -v desktop-file-validate >/dev/null 2>&1; then \
		desktop-file-validate xdg/modern-cinnamon-desktop-prompt.desktop; \
		desktop-file-validate applications/modern-cinnamon-desktop-apply.desktop; \
		echo "Desktop files validated cleanly."; \
	else \
		echo "Skipping desktop-file-validate (not installed)."; \
	fi
