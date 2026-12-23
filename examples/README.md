# Example client configs

| File | Client | Where it goes |
|---|---|---|
| [`cursor.json`](cursor.json) | Cursor, Windsurf, most `mcpServers` JSON clients | `~/.cursor/mcp.json`, `.cursor/mcp.json` or `~/.codeium/windsurf/mcp_config.json` |
| [`gemini-cli.json`](gemini-cli.json) | Gemini CLI | `~/.gemini/settings.json` |
| [`stdio-bridge.json`](stdio-bridge.json) | Clients that only support stdio | Runs the `post-upload` npm package as a local bridge to the hosted server (Node.js 18+) |
| [`claude-code.sh`](claude-code.sh) | Claude Code | Run once |

Replace `YOUR_API_KEY` with a key from **Dashboard → API Keys**. Don't commit real keys. claude.ai, Claude Desktop and ChatGPT use OAuth and need no key; see the main [README](../README.md).
