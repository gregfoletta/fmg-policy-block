POST https://fmg.m.foletta.xyz/jsonrpc
Authorization: Bearer {{FMG_API_KEY}}
[Options]
http1.1: true
insecure: true

# Add the new policy block based on the customer ID
{
  "method": "add",
  "params": [
    {
      "data": [
        {
          "name": "cust{{custid}}",
          "package settings": {
            "central-nat": "disable",
            "consolidated-firewall-mode": "disable",
            "fwpolicy-implicit-log": "disable",
            "fwpolicy6-implicit-log": "disable",
            "inspection-mode": "flow",
            "ngfw-mode": "profile-based",
            "policy-offload-level": "disable"
          },
          "type": "pblock"
        }
      ],
      "url": "/pm/pblock/adom/SecureEdge"
    }
  ],
  "id": 1024
}
