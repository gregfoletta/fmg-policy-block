POST https://fmg.m.foletta.xyz/jsonrpc
Authorization: Bearer {{FMG_API_KEY}}
[Options]
http1.1: true
insecure: true

# Add new normalised interfaces
{
	"method": "add",
	"params": [
		{
			"data": {
				"default-mapping": 1,
				"defmap-intf": "cust{{custid}}_in",
				"name": "cust{{custid}}_in",
				"platform_mapping": [],
				"single-intf": 1,
				"wildcard": 0,
				"zone-only": 0
			},
			"url": "pm/config/adom/SecureEdge/obj/dynamic/interface"
		},
		{
			"data": {
				"default-mapping": 1,
				"defmap-intf": "cust{{custid}}_out",
				"name": "cust{{custid}}_out",
				"platform_mapping": [],
				"single-intf": 1,
				"wildcard": 0,
				"zone-only": 0
			},
			"url": "pm/config/adom/SecureEdge/obj/dynamic/interface"
		}
	]
}
