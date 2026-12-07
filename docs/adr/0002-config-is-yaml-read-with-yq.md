# The Config is YAML, read with yq

The Config stays YAML, and ws reads it with mikefarah/yq. That keeps yq as a requirement even though ws is otherwise only bash, tmux and fzf. We tried a config written as bash commands, which ws would `source`. It would have removed the yq requirement, made launches faster, and given us `~`/`$VAR` expansion for free. We rejected it because the YAML is easier to read: every value has a label, while the bash form relied on argument order and bash quoting, and the Config is the file users read and edit most.

## Consequences

- ws reads each Workspace with a single yq call rather than one call per value, so launching stays fast.
- On Debian/Ubuntu, `apt install yq` installs a different, incompatible yq. ws does not check the version; its "yq is not installed" message links to mikefarah/yq.
- The `ws new` wizard appends YAML text to the end of the file. This is safe because `workspaces:` is the only top-level key, and existing content is never rewritten.
