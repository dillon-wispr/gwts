# gwts

Fuzzy git worktree switcher. Lists your worktrees with color-coded categories and lets you pick one with [fzf](https://github.com/junegunn/fzf).

## Install (Oh My Zsh)

```bash
git clone https://github.com/dillon-wispr/gwts ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/gwts
```

Add `gwts` to your plugins in `~/.zshrc`:

```zsh
plugins=(... gwts)
```

Restart your shell or `source ~/.zshrc`.

## Usage

```bash
gwts
```

![gwts in action](screenshot.png)

## Requirements

```bash
brew install fzf
```
