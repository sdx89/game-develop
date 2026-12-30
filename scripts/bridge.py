import asyncio, json, os, pathlib, sys
from mcp import ClientSession, StdioServerParameters
from mcp.client.stdio import stdio_client
root = pathlib.Path(os.environ["GAMEFORGE_CACHE"])
name = sys.argv[1]
config = json.loads((root/"mcp.generated.json").read_text())["mcpServers"][name]
async def main():
    async with stdio_client(StdioServerParameters(**config)) as streams:
        async with ClientSession(*streams) as session:
            await session.initialize()
            tools = (await session.list_tools()).tools
            if not tools:
                raise RuntimeError("Empty tool list")
            print(name, len(tools), "tools advertised")
            if name == "godot":
                result = await session.call_tool("get_godot_version", {})
                if result.isError or not result.content:
                    raise RuntimeError("Godot version unavailable")
                print(result.content[0].text)
asyncio.run(main())
