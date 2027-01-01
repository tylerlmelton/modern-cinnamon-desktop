# modern-cinnamon-desktop

Metapackage for the **Modern Cinnamon Desktop** suite (`ppa:tylerlmelton/modern-cinnamon`), packaged for both **GitHub** and **Launchpad PPA**.

Installing `modern-cinnamon-desktop` pulls in all packages currently available in the Modern Cinnamon PPA and prompts existing desktop users with a confirmation dialog to apply the modern panel layout, applets, and extensions.

## Included PPA Packages (`Depends`)
- `cinnamon-applet-clipboard-history`
- `cinnamon-applet-eleven-menu`
- `cinnamon-applet-fluent-calendar-and-notifications`
- `cinnamon-applet-fluent-tray-and-controls`
- `cinnamon-applet-fluent-weather`
- `cinnamon-applet-fluent-window-list`
- `cinnamon-connect`
- `cinnamon-extension-cinnafrost`
- `cinnamon-extension-rounded-corners`
- `cinnamon-extension-shake-cursor`
- `cinnamon-settings-modern`
- `cinnatile`
- `modern-cinnamon-defaults`

## How Defaults Are Applied
- **Active Cinnamon session (immediately after install):** `debian/postinst` detects an active graphical Cinnamon session and launches `modern-cinnamon-desktop-prompt --once` detached in the background, showing a `zenity` confirmation dialog (*Apply Now* / *Not Now*). Clicking **Apply Now** asks whether to enable frosted glass effects (`CinnaFrost`), backs up current settings, applies the layout and spice configs (removing all default `@cinnamon.org` applets except `cornerbar@cinnamon.org`), and restarts Cinnamon.
- **Next login fallback (XDG autostart):** If installed over SSH, TTY, or for another user account, `/etc/xdg/autostart/modern-cinnamon-desktop-prompt.desktop` shows the same dialog once on their next Cinnamon login.
- **New user accounts / ISO installs:** `/etc/skel/.config/modern-cinnamon-defaults/.applied` is seeded alongside `modern-cinnamon-defaults`'s `/etc/skel` spice configs and GSettings overrides, so new users get the defaults automatically without a redundant popup.
- **Re-applying anytime:** Launch **Apply Modern Cinnamon Defaults** from the Cinnamon menu (or run `modern-cinnamon-desktop-prompt --force`).

## Installation (PPA)
```bash
sudo add-apt-repository ppa:tylerlmelton/modern-cinnamon
sudo apt update
sudo apt install modern-cinnamon-desktop
```

## Building & Uploading to Launchpad PPA
```bash
make check
dpkg-buildpackage -us -uc
```

For Launchpad source uploads:
```bash
debuild -S -sa
dput ppa:tylerlmelton/modern-cinnamon ../modern-cinnamon-desktop_1.1.0_source.changes
```

## License
GNU General Public License v3.0 or later — see [LICENSE](LICENSE).
