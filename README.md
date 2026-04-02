# gwts

Fuzzy git worktree switcher. Lists your worktrees with color-coded categories and lets you pick one with [fzf](https://github.com/junegunn/fzf).

## Install

### Oh My Zsh

```bash
brew install fzf
git clone https://github.com/dillon-wispr/gwts ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/gwts
```

Add `gwts` to your plugins in `~/.zshrc`:

```zsh
plugins=(... gwts)
```

Restart your shell or `source ~/.zshrc`.

### Manual

```bash
brew install fzf
git clone https://github.com/dillon-wispr/gwts ~/.gwts
```

Add to your `~/.zshrc`:

```zsh
source ~/.gwts/gwts.plugin.zsh
```

Restart your shell or `source ~/.zshrc`.

## Update

```bash
cd ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/gwts && git pull
```

## Usage

```bash
gwts
```
