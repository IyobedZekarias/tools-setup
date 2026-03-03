### Iyobed Zekarias dev-setup

1. first install [ghostty](https://ghostty.org/download) locally
  - install JetBrainsMono font on ghostty as nerd font
  - copy files from `<this-folder>/ghostty` into `~/.config/ghostty/`
2. Install [nvim](https://github.com/neovim/neovim/blob/master/INSTALL.md) on dev-desktop
  - copy files from `<this-folder>/nvim` into `~/.config/nvim/`
  - install JetBrainsmono from the .zip
3. Install [tmux](https://github.com/tmux/tmux/wiki/Installing) on dev-desktop
  - copy `<this-folder>/tmux/.tmux.conf` into `~`
  - copy `<this-folder/tmux/plugins` into `~/.config/tmux/`
4. Copy this to the end of `~/.zshrc` or `~/.bashrc`
```sh
# Swap capslock and left control
hidutil property --set '{"UserKeyMapping":[{"HIDKeyboardModifierMappingSrc":0x700000039,"HIDKeyboardModifierMappingDst":0x7000000E0},{"HIDKeyboardModifierMappingSrc":0x7000000E0,"HIDKeyboardModifierMappingDst":0x700000039}]}' > /dev/null 2>&1
```

