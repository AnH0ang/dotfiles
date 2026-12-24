# 🏡 Dotfiles

My `~/.config`, managed with [punkt](https://github.com/AnH0ang/punkt): the
repo is the directory the programs read, and
[`punkt/config.yaml`](punkt/config.yaml) lists the exceptions.

## Installation

Run the bootstrap script. It installs Homebrew (on macOS) and punkt, clones
this repo to `~/.config`, asks for the profile of the machine and applies it:

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/AnH0ang/dotfiles/main/bootstrap.sh)"
```

## Profiles

One profile per machine, chosen with `punkt profile use <name>`:

| Profile       | Machine                      | What it changes                                                        |
| ------------- | ---------------------------- | ---------------------------------------------------------------------- |
| `macbook`     | MacBook                      | Nothing: it is the default.                                            |
| `macmini`     | Mac mini                     | Installs `homebrew/Brewfile.macmini` instead of `Brewfile.macbook`.    |
| `workstation` | Google Cloud Workstation     | Uses the `*.workstation` variants and the workstation-only tools.      |
| `window`      | Windows, with punkt in WSL   | Copies `vscode/*.windows.jsonc` to VS Code on the Windows side.        |

`workstation` and `window` need values in `punkt/local.yaml`: see below.

## Files that differ per machine

A file that is not the same everywhere is tracked once per variant, and punkt
links the right one to the path the program reads:

```text
tmux/tmux.conf.default       # macbook, macmini, window
tmux/tmux.conf.workstation   # workstation
tmux/tmux.conf               # link made by punkt, ignored by git
```

Edit `tmux/tmux.conf` as usual: the change lands in the variant of the machine
you are on. A file that only the workstation has is tracked as
`<file>.workstation` alone, for example `herdr/config.toml.workstation`.

fish is shared, apart from `fish/conf.d/profile.fish`, which holds the
environment of the machine.

## What is not in this repo

Nothing that belongs to an employer is tracked: no project ids, host names,
proxies or work email. The files that need such values are templates
(`*.tmpl`) that read them from `punkt/local.yaml`, which git ignores.
[`punkt/local.example.yaml`](punkt/local.example.yaml) lists every value.
A template whose value is missing stops `punkt apply` and names the file.

Two things are kept out as whole files: `kube/config`, which kubectl rewrites
and which holds nothing but cluster names, and the instructions about the
employer's repositories in `opencode/AGENTS.local.md`, which
`opencode/AGENTS.md.tmpl` includes when it exists.

`.gitignore` is an allow-list: a new directory in `~/.config` is ignored until
it is added there, so a tool that stores a token cannot end up in a commit by
accident.

## Usage

```sh
punkt                         # what would change
punkt apply                   # links, templates and hooks
punkt status --profile workstation --fact os=linux   # preview another machine
punkt run macos-defaults      # run one hook again
```

## License

[The MIT License](LICENSE)
