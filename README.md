# zsh-atomcode

TAB completion in Zsh for [AtomCode](https://github.com/atomgit-atomcode/atomcode), an open-source coding agent for the terminal.

It completes subcommands, nested subcommands and options. The completion script comes from your installed AtomCode, so it matches your version.

```shell
atomcode <TAB>       # subcommands
atomcode mcp <TAB>   # subcommands of a subcommand
atomcode --<TAB>     # options
```

## Requirements

- Zsh
- AtomCode 5.0.3 or later, with `atomcode` on your `PATH`

## Installation

### Oh My Zsh

1. Clone this repository into your custom plugins folder:

   ```shell
   git clone https://github.com/TheoCui-Saulcy/zsh-atomcode "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-atomcode"
   ```

2. Add `zsh-atomcode` to the plugins in your `~/.zshrc`:

   ```shell
   plugins=(... zsh-atomcode)
   ```

3. Open a new terminal.

### Without a framework

Clone the repository anywhere, then load the plugin in your `~/.zshrc` after `compinit`:

```shell
autoload -Uz compinit && compinit
source /path/to/zsh-atomcode/zsh-atomcode.plugin.zsh
```

## How it works

Each time a shell starts, the plugin runs `atomcode completion zsh` in the background and saves the result as `_atomcode`. After you update AtomCode, open a new terminal to get its new completions.

The file is saved in `$ZSH_CACHE_DIR/completions` with Oh My Zsh, and in `~/.cache/zsh-atomcode/completions` without it. The plugin adds no aliases or key bindings, and does nothing if AtomCode is not installed.

## Uninstall

Remove `zsh-atomcode` from your `~/.zshrc`, then delete the plugin folder and the saved `_atomcode` file.

## About

I contribute to AtomCode. The plugin was written with the help of Claude Code, starting from the `codex` plugin in [Oh My Zsh](https://github.com/ohmyzsh/ohmyzsh).

## License

[MIT](LICENSE)
