# ws

Reusable tmux workspaces from one small bash script. Describe a project's windows once, then open it with `ws myapp`. If it's already running, `ws` just takes you there.

```
$ ws ls
NAME     ROOT                STATUS
myapp    ~/projects/myapp    ● running
notes    ~/notes             ○ stopped
```

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/jakescript/tmux-workspaces/main/install.sh | bash
```

This installs the latest release to `~/.local/bin/ws` (set `INSTALL_DIR` to change that) and doesn't need sudo. To update, run it again. To uninstall, delete `~/.local/bin/ws`.

Requirements:
- [tmux](https://github.com/tmux/tmux)
- [yq](https://github.com/mikefarah/yq) v4, by mikefarah. On Debian and Ubuntu, `apt install yq` installs a different tool, so use the link instead.
- [fzf](https://github.com/junegunn/fzf), needed only for the picker

## Usage

```
ws                          pick a workspace with fzf
ws <workspace> [--detach]   launch or attach (--detach: start in the background)
ws new [workspace]          create a workspace step by step
ws ls                       list workspaces and whether they're running
ws kill <workspace>         kill a workspace's session
ws restart <workspace>      kill and relaunch a workspace
ws edit                     open the config in $EDITOR
ws check                    validate the config
```

## Config

`~/.config/ws/config.yml` (it honors `XDG_CONFIG_HOME`; set `WS_CONFIG` to use another file). `ws new` and `ws edit` create it for you.

```yaml
workspaces:
  myapp:                        # workspace name, also the tmux session name
    root: ~/projects/myapp      # required
    startup_window: editor      # optional, defaults to the first window
    windows:
      - name: editor
        cmd: nvim
      - name: web
        dir: apps/web           # optional, relative to root
        cmd: [npm install, npm run dev]
      - name: shell             # no cmd: just a shell in root
```

- `root` and `dir` accept `~`, `$VARS` and `${VARS}`. An unset variable is an error.
- Each `cmd` is typed into the window's shell as if you typed it, so the window stays open when the command exits.
- Mistakes are reported with line numbers, plus a suggestion when one is close: `config.yml:14: unknown key "comand" in window "web" (workspace "myapp") — did you mean "cmd"?`

## Tab completion

The installer puts completion files in `~/.local/share/ws/`:

```bash
# zsh, in ~/.zshrc before compinit
fpath=(~/.local/share/ws $fpath)

# bash, in ~/.bashrc
source ~/.local/share/ws/ws.bash
```

If you cloned the repo, point at its `completions/` folder instead.

## Releasing

1. Bump `WS_VERSION` in `bin/ws` and commit.
2. Push, then publish the release. This creates the git tag and attaches the files that `install.sh` downloads:
   ```bash
   gh release create v0.1.0 bin/ws completions/_ws completions/ws.bash --generate-notes
   ```

## License

MIT
