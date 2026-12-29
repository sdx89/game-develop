#!/usr/bin/env python3
import json, os, pathlib, shutil
root=pathlib.Path(os.environ['GAMEFORGE_CACHE'])
servers={}
def add(name, command, args=(), env=None):
    if command and pathlib.Path(command).is_file():
        servers[name]={'command':str(command),'args':list(map(str,args))}
        if env: servers[name]['env']=env
godot=shutil.which('godot')
if godot and (root/'src/Coding-Solo__godot-mcp/build/index.js').exists():
    add('godot',shutil.which('node'),[root/'src/Coding-Solo__godot-mcp/build/index.js'],{'GODOT_PATH':godot})
for name,exe in [('blender','mcp-for-blender'),('cad-pzfreo','build123d-mcp'),('cad-fingerskier','build123d-mcp'),('unity','mcp-for-unity')]:
    add(name,root/f'python/{name}/bin/{exe}', ['--transport','stdio'] if name=='unity' else [])
workspace=root/'asset-workspace'; workspace.mkdir(exist_ok=True)
add('geomeshy',root/'bin/geomeshy',['mcp','--workspace',workspace])
(root/'mcp.generated.json').write_text(json.dumps({'mcpServers':servers},indent=2)+'\n')
print('Generated server settings; import or configure in a supported MCP host if desired. Not globally registered.')
