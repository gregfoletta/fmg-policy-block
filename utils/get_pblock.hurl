POST https://fmg.m.foletta.xyz/jsonrpc
Authorization: Bearer {{FMG_API_KEY}}
[Options]
http1.1: true
insecure: true

{
  "id": 3,
  "method": "get",
  "params": [
    {
      "filter": [
        "_policy_block",
        "==",
        "cust200"
      ],
      "option": ["extra info", "loadsub", "devinfo"],
      "url": "/pm/config/adom/SecureEdge/pkg/SecureEdge/firewall/policy"
    }
  ]
}
