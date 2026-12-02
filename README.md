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

From a shell, the same steps are:

```bash
claude plugin marketplace add blencorp/claude-plugins
claude plugin install explainer-video@blencorp
```

## Update

```bash
claude plugin marketplace update blencorp
```

## Add a plugin to the list

1. The plugin repository needs `.claude-plugin/plugin.json` at its root, with a `name`.
2. Add an entry to [`.claude-plugin/marketplace.json`](.claude-plugin/marketplace.json): the same
   `name`, a `source` that points to the repository, and a one-line `description`.
3. Run `claude plugin validate .claude-plugin/marketplace.json`.
4. Add a row to the table above.

## License

[MIT](LICENSE) for this list. Each plugin has its own license in its own repository.
