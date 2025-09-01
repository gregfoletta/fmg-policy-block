POST https://fmg.m.foletta.xyz/jsonrpc
Authorization: Bearer {{FMG_API_KEY}}
[Options]
http1.1: true
insecure: true

{
  "id": 1,
  "method": "exec",
  "params": [
    {
      "url": "/dvmdb/adom/SecureEdge/workspace/commit"
    }
  ]
}
