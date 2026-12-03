# BLEN plugins for Claude Code

One marketplace for the Claude Code plugins that BLEN publishes. Add it once, then install the
plugins you want.

## Add the marketplace

```text
/plugin marketplace add blencorp/claude-plugins
```

## Plugins

| Plugin | What it does | Install | Source |
| --- | --- | --- | --- |
| `lisa` | Interviews you about a feature and writes a complete specification before the build | `/plugin install lisa@blencorp` | [blencorp/lisa](https://github.com/blencorp/lisa) |
| `dr-ralph` | AI-assisted medical diagnostics with symptom analysis and research-backed treatment plans | `/plugin install dr-ralph@blencorp` | [blencorp/dr-ralph](https://github.com/blencorp/dr-ralph) |
| `explainer-video` | Makes a narrated explainer video with motion graphics, on your machine | `/plugin install explainer-video@blencorp` | [blen-labs/explainer-video](https://github.com/blen-labs/explainer-video) |

Each plugin lives in its own repository and keeps its own license and documentation. This
repository holds only the list.

After the install, the video skill is `/explainer-video:make`.

From a shell, the same steps are:

```bash
claude plugin marketplace add blencorp/claude-plugins
claude plugin install explainer-video@blencorp
```

## Update

```bash
claude plugin marketplace update blencorp
```

## Each entry is pinned to a commit

An entry names the exact commit (`sha`) of its plugin. A change in a plugin's repository reaches
you only after someone changes the `sha` here, in a reviewed pull request. This matters because a
plugin can run code on your machine:

| Plugin | What it runs by itself |
| --- | --- |
| `lisa` | a hook at session start (one terminal reset) |
| `dr-ralph` | a script each time a session stops (`hooks/stop-hook.sh`) |
| `explainer-video` | nothing: one skill, no hooks |

To release a new version of a plugin, publish a GitHub release in its repository (explainer-video
does this when its release pull request merges). Once a day, a workflow here
([`update-pins.yml`](.github/workflows/update-pins.yml)) finds each release that is newer than the
pin and opens a pull request that moves the `sha` to the release's commit. Run it by hand from the
Actions tab to skip the wait. Nothing merges by itself: the reviewer reads what the new version runs
and updates the table above. A plugin without GitHub releases keeps a pin that someone changes by
hand, in a pull request.

## Add a plugin to the list

1. The plugin repository needs `.claude-plugin/plugin.json` at its root, with a `name`.
2. Add an entry to [`.claude-plugin/marketplace.json`](.claude-plugin/marketplace.json): the same
   `name`, a `source` with the repository and the commit `sha`, and a one-line `description`.
   Read what the plugin runs first: its `hooks/`, its scripts, and any MCP server.
3. Run `claude plugin validate .claude-plugin/marketplace.json`.
4. Add a row to the table above.

## Security

Report a problem in private: see [SECURITY.md](SECURITY.md).

## License

[MIT](LICENSE) for this list. Each plugin has its own license in its own repository.
