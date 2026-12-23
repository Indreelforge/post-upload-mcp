#!/bin/sh
# Adds the hosted Post-Upload MCP server to Claude Code. Replace YOUR_API_KEY.
claude mcp add --transport http post-upload https://api.post-upload.com/mcp \
  --header "Authorization: ApiKey YOUR_API_KEY"
