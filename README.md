<p align="center">
  <img src="assets/logo.svg" width="96" height="96" alt="Post-Upload logo">
</p>

<h1 align="center">Post-Upload MCP server</h1>

<p align="center">
  Publish, schedule and analyse posts on 22 social networks from Claude, ChatGPT, Cursor or any MCP client.
</p>

<p align="center">
  <a href="https://claude.ai/directory/post-upload-api">Claude directory</a> ·
  <a href="https://docs.post-upload.com/guides/mcp-server">Docs</a> ·
  <a href="https://glama.ai/mcp/connectors/com.post-upload/post-upload">Glama</a> ·
  <a href="https://registry.modelcontextprotocol.io/v0/servers?search=com.post-upload">MCP Registry</a> ·
  <a href="https://post-upload.com">post-upload.com</a>
</p>

<p align="center">
  <a href="https://glama.ai/mcp/connectors/com.post-upload/post-upload"><img src="https://glama.ai/mcp/connectors/com.post-upload/post-upload/badges/score.svg" alt="Post-Upload MCP connector on Glama"></a>
</p>

---

Post-Upload is a **hosted** MCP server: there's nothing to install or run. Point your assistant at the URL below, sign in, and ask it to post.

```
https://api.post-upload.com/mcp
```

| | |
|---|---|
| **Transport** | Streamable HTTP |
| **Auth** | OAuth 2.1 (sign in and approve), or an API key header |
| **Plans** | Every plan, including Free. Plan limits apply: the Free plan has 10 uploads a month and no TikTok. See [pricing](https://post-upload.com/pricing). |
| **Rate limit** | Same as the REST API, plus 60 tool calls a minute per connection |

This repository holds the public listing material: this README, the [`server.json`](server.json) registry manifest, a [Claude Code plugin](.claude-plugin/plugin.json) and [example client configs](examples/). The server itself is operated by Post-Upload and is not open source.

## Supported networks

Instagram, YouTube, TikTok, Facebook, X, LinkedIn, Threads, Pinterest, Reddit, Bluesky, Google Business Profile, Discord, Telegram, Slack, Mastodon, WordPress, Dev.to, Hashnode, Lemmy, Nostr, Whop and Listmonk.

## Connect

### Claude (claude.ai and Claude Desktop)

Add Post-Upload from the [Claude directory](https://claude.ai/directory/post-upload-api), or add it by hand:

1. Open **Settings → Connectors → Add custom connector**.
2. Name it `Post-Upload` and paste `https://api.post-upload.com/mcp`.
3. Click **Connect**, sign in to Post-Upload, tick **Also allow publishing** if Claude should post, and click **Allow**.

### ChatGPT

1. Open **Settings → Apps & Connectors → Advanced** and turn on **Developer mode**.
2. In **Apps & Connectors**, click **Create**, enter `Post-Upload` and `https://api.post-upload.com/mcp`, and set **Authentication** to **OAuth**.
3. Sign in, tick **Also allow publishing** if ChatGPT should post, and click **Allow**.

### Claude Code

Install the plugin (Claude Code 2.1.275 or later), then run `/mcp` and sign in to Post-Upload:

```
/plugin install post-upload --marketplace Indreelforge/post-upload-mcp
```

On older versions, run `/plugin marketplace add Indreelforge/post-upload-mcp` and then `/plugin install post-upload@post-upload`.

Or add the server with an API key instead:

```bash
claude mcp add --transport http post-upload https://api.post-upload.com/mcp \
  --header "Authorization: ApiKey YOUR_API_KEY"
```

### Cursor, Windsurf and other JSON-configured clients

```json
{
  "mcpServers": {
    "post-upload": {
      "url": "https://api.post-upload.com/mcp",
      "headers": { "Authorization": "ApiKey YOUR_API_KEY" }
    }
  }
}
```

More configs (Gemini CLI, and a local stdio bridge for clients without HTTP support) are in [`examples/`](examples/). Create an API key in **Dashboard → API Keys** at [post-upload.com](https://post-upload.com). Keys need two-factor authentication on the account.

## Permissions

OAuth apps start **read-only**. Publishing tools are granted only if you tick **Also allow publishing** on the consent screen, and the destructive tools (`cancel_scheduled`, `delete_upload`) stay off until you turn them on per app in **Dashboard → Connected Apps**. You can also revoke an app there at any time. API-key clients get every tool.

Every tool declares `readOnlyHint`, `destructiveHint` and `openWorldHint` annotations.

## Tools

| Tool | Kind | What it does |
|---|---|---|
| `list_profiles` | Read | List profiles and their connected platforms. |
| `get_account_info` | Read | Read plan, usage and limits. |
| `upload_video` | Write | Publish or schedule a video (by public URL, or a staged file from a chunked upload). |
| `upload_photos` | Write | Publish or schedule photos/carousels (by public URL). |
| `upload_text` | Write | Publish or schedule a text post. |
| `get_upload_status` | Read | Check overall and per-platform delivery status. |
| `get_history` | Read | List recent uploads. |
| `retry_upload` | Write | Retry a failed upload. |
| `list_scheduled` | Read | List scheduled posts. |
| `edit_scheduled` | Write | Change the time, title or caption of a scheduled post. |
| `get_analytics` | Read | Read account posting analytics. |
| `get_profile_analytics` | Read | Read live follower/engagement metrics for a profile. |
| `get_post_analytics` | Read | Read metrics for a published post. |
| `get_platform_targets` | Read | List Facebook Pages, LinkedIn pages, Pinterest boards or Google Business locations. |
| `get_queue` | Read | Read queue slots and the next free slot. |
| `update_queue_settings` | Write | Change queue time slots, days, timezone and automatic posting times. |
| `get_platform_limits` | Read | Read per-platform daily posting limits and usage. |
| `get_ffmpeg_usage` | Read | Read FFmpeg minutes used and remaining. |
| `create_upload_session` | Write | Start a chunked upload of a local video (up to 500 MB); the parts are sent with an API key. |
| `complete_upload_session` | Write | Finish a chunked upload and get the staged_file_id to post. |
| `get_upload_session` | Read | Read which parts of a chunked upload have arrived. |
| `cancel_scheduled` | Destructive | Cancel a scheduled post. |
| `delete_upload` | Destructive | Delete an upload record. |

Full arguments and examples: [docs.post-upload.com/guides/mcp-server](https://docs.post-upload.com/guides/mcp-server).

## Example prompts

- "List my Post-Upload profiles and which networks each one has connected."
- "Post this video to TikTok, Instagram Reels and YouTube Shorts tomorrow at 9am: https://example.com/clip.mp4"
- "Which of this week's posts failed? Retry them."
- "How did my LinkedIn posts do last month?"

## Support

- Docs: https://docs.post-upload.com
- Contact: https://post-upload.com/contact
- Issues with this listing: open an issue in this repository.

## License

The contents of this repository are [MIT licensed](LICENSE). The Post-Upload service is subject to its [terms](https://post-upload.com/terms).
