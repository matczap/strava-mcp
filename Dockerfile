FROM node:24-slim
RUN npm install -g supergateway
ENV PORT=8080 HOME=/data
EXPOSE 8080
CMD ["supergateway", "--stdio", "npx -y @r-huijts/strava-mcp-server", "--outputTransport", "streamable-http", "--port", "8080", "--cors"]
