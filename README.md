# apiserpent-mcp

[![Indexed on TensorBlock MCP Index](https://mcp-index.tensorblock.co/v1/servers/github-apiserpent-apiserpent-mcp-24368641/badge.svg)](https://www.tensorblock.co/mcp/servers/github-apiserpent-apiserpent-mcp-24368641)

[![apiserpent/apiserpent-mcp MCP server](https://glama.ai/mcp/servers/apiserpent/apiserpent-mcp/badges/score.svg)](https://glama.ai/mcp/servers/apiserpent/apiserpent-mcp)

An [MCP](https://modelcontextprotocol.io) server for the [Serpent API](https://apiserpent.com) that gives AI agents real-time Google search results as structured JSON.

## Hosted server (all five engines)

Serpent API also runs a hosted MCP server at `https://api.apiserpent.com/mcp` (Streamable HTTP). It has one tool per endpoint: Google, Bing, Yahoo, DuckDuckGo and Brave search, plus news, images, shopping, maps, YouTube, Amazon, job and app review lookups.

```bash
claude mcp add --transport http serpent https://api.apiserpent.com/mcp \
  --header "X-API-Key: YOUR_API_KEY"
```

Get a key at https://apiserpent.com. The package described below is the local (stdio) version with the `google_search` tool.

## Tools

| Tool | Description | Parameters |
| --- | --- | --- |
| `google_search` | Search Google through the Serpent API and return real-time web results. | `query` (string, required) — the web search query. |

## Requirements

- Node.js 18 or newer
- A Serpent API key — get one at [apiserpent.com](https://apiserpent.com)

## Installation

```bash
git clone https://github.com/apiserpent/apiserpent-mcp.git
cd apiserpent-mcp
npm install
```

## Configuration

The server reads your API key from the `APISERPENT_API_KEY` environment variable:

```bash
export APISERPENT_API_KEY="your-api-key"
```

The key is sent to the Serpent API in the `X-API-Key` header.

## Usage

Run the server over stdio:

```bash
npm start
```

### Claude Desktop

Add the following to your `claude_desktop_config.json`:

```json
{
  "mcpServers": {
    "apiserpent": {
      "command": "node",
      "args": ["/absolute/path/to/apiserpent-mcp/index.js"],
      "env": {
        "APISERPENT_API_KEY": "your-api-key"
      }
    }
  }
}
```

### Docker

The server is also published as a container image and listed on the [Official MCP Registry](https://registry.modelcontextprotocol.io) as `io.github.apiserpent/apiserpent-mcp`.

```json
{
  "mcpServers": {
    "apiserpent": {
      "command": "docker",
      "args": ["run", "-i", "--rm", "-e", "APISERPENT_API_KEY", "ghcr.io/apiserpent/apiserpent-mcp:1.0.1"],
      "env": {
        "APISERPENT_API_KEY": "your-api-key"
      }
    }
  }
}
```

## License

Released under the [MIT License](LICENSE).
