POST https://fmg.m.foletta.xyz/jsonrpc
Authorization: Bearer {{FMG_API_KEY}}
[Options]
http1.1: true
insecure: true

# Remove the policy block from the policy package
{
	"method": "delete",
	"params": [
		{
			"confirm": 1,
			"filter": [
				"_policy_block",
				"in",
				"cust{{custid}}"	
			],
			"revision note": "Deleted Policy Block: cust{{custid}}",
			"url": "pm/config/adom/SecureEdge/pkg/SecuredeEdge/firewall/policy"
		}
	]
}

# Delete the policy block
POST https://fmg.m.foletta.xyz/jsonrpc
Authorization: Bearer {{FMG_API_KEY}}
[Options]
http1.1: true
insecure: true

{
	"method": "delete",
	"params": [
		{
			"url": "pm/pblock/adom/SecureEdge/cust{{custid}}"
		}
	]
}

# Delete the normalised interfaces
# Delete the policy block
POST https://fmg.m.foletta.xyz/jsonrpc
Authorization: Bearer {{FMG_API_KEY}}
[Options]
http1.1: true
insecure: true
{
	"method": "delete",
	"params": [
		{
			"confirm": 1,
			"filter": [
				"name",
				"in",
				"cust{{custid}}_in"
			],
			"url": "pm/config/adom/SecureEdge/obj/dynamic/interface"
		},
		{
			"confirm": 1,
			"filter": [
				"name",
				"in",
				"cust{{custid}}_out"
			],
			"url": "pm/config/adom/SecureEdge/obj/dynamic/interface"
		}
	]
}
