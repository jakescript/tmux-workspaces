# ws

A CLI that turns named, reusable tmux layouts defined in one config file into running tmux sessions.

## Language

**Config**:
The single file where the user defines all of their Workspaces.
_Avoid_: settings, workspaces file

**Workspace**:
A reusable definition, in the Config, of a set of Windows opened from a Root.
_Avoid_: project, profile, layout

**Workspace Name**:
The unique key that identifies a Workspace in the Config and on the command line; it is also its Session's tmux name.
_Avoid_: alias, id, key

**Session**:
The live tmux session created when a Workspace is launched, named after its Workspace Name; it exists only while tmux is running it.
_Avoid_: workspace (when meaning the running thing), instance

**Root**:
The directory a Workspace's Windows open in by default.
_Avoid_: path, dir, project dir

**Window**:
One named tmux window in a Workspace, optionally running one or more Startup Commands.
_Avoid_: tab

**Window Directory**:
The directory a single Window opens in when it should differ from the Root, usually a subdirectory of it.
_Avoid_: cwd, working dir, path

**Startup Command**:
A command typed into a Window automatically when its Session is first created.
_Avoid_: script, hook, run

**Startup Window**:
The Window that has focus when a Session is first created.
_Avoid_: default window, focus window
