POST https://fmg.m.foletta.xyz/jsonrpc
Authorization: Bearer {{FMG_API_KEY}}
[Options]
http1.1: true
insecure: true

# Add the new policy block based on the customer ID
{
	"method": "set",
	"params": [
		{
			"data": [
				{
					"name": "cust{{custid}}",
					"package settings": {
						"central-nat": 0,
						"ngfw-mode": 0,
						"policy-offload-level": 0
					},
					"type": "pkg"
				}
			],
			"url": "pm/pblock/adom/SecureEdge"
		}
	]
}
