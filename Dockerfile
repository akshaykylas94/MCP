# Kylas CRM MCP Server - Lead Only
FROM python:3.11-slim

WORKDIR /app

# Install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Application
COPY main.py .

# MCP servers typically run in stdio mode
ENV PYTHONUNBUFFERED=1

# Run the MCP server (stdio transport)
CMD ["python", "-u", "main.py"]
