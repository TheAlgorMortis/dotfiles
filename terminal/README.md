# Terminal Profiles

This folder stores GNOME Terminal profile settings.

## Export (current machine)

```bash
dconf dump /org/gnome/terminal/legacy/profiles:/ > terminal/gnome-terminal-profiles.dconf
```

## Import (new machine)

```bash
dconf load /org/gnome/terminal/legacy/profiles:/ < terminal/gnome-terminal-profiles.dconf
```
