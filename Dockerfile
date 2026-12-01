FROM node:20-alpine
LABEL io.modelcontextprotocol.server.name="io.github.apiserpent/apiserpent-mcp"
LABEL org.opencontainers.image.source="https://github.com/apiserpent/apiserpent-mcp"
LABEL org.opencontainers.image.description="MCP server for Serpent API (apiserpent.com): real-time Google search results for AI agents."
LABEL org.opencontainers.image.licenses="MIT"
WORKDIR /app
COPY package*.json ./
RUN npm install --omit=dev
COPY index.js ./
ENTRYPOINT ["node", "index.js"]
