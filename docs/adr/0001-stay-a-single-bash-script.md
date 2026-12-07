# Stay a single bash script, not a compiled rewrite

ws stays one bash script that users copy onto their PATH, the same model as tmux-sessionizer. We considered rewriting it in Rust or Go. That would have given us a single binary with no runtime dependencies, typed config parsing, generated completions and a built-in picker. We chose bash because ws is a small hobby tool whose value is being tiny, fast and readable, and the maintainer doesn't write Rust or Go.

## Consequences

- The script must run on bash 3.2 (the version macOS ships), so no `mapfile`, associative arrays or other bash 4+ features.
- Requirements are checked at runtime with `command -v`, not managed by a package manager. tmux and yq are checked on every run; fzf is checked only when the picker runs.
- No Homebrew formula and no GitHub releases. `install.sh` downloads the script straight from `main`, so `main` must always work.
- No automated test suite. Changes are checked by hand under `/bin/bash` against a throwaway tmux server.
