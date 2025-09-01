POST https://fmg.m.foletta.xyz/jsonrpc
Authorization: Bearer {{FMG_API_KEY}}
[Options]
http1.1: true
insecure: true

# Append the policy block to our policy package
{
	"method": "add",
	"params": [
		{
			"data": {
				"_policy_block": "cust{{custid}}"
			},
			"revision note": "Inserted Policy Block {{custid}}",
			"url": "pm/config/adom/SecureEdge/pkg/SecureEdge/firewall/policy"
		}
	]
}
