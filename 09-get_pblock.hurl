POST https://fmg.m.foletta.xyz/jsonrpc
Authorization: Bearer {{FMG_API_KEY}}
[Options]
http1.1: true
insecure: true

{
	"method": "get",
	"filter": [
        	"_policy_block",
        	"==",
        	"cust{{custid}}"
	],
	"params": [
		{
			"url": "/pm/config/adom/SecureEdge/pkg/SecuredeEdge/firewall/policy"
		}
	]
}
