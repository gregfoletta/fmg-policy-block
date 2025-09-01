POST https://fmg.m.foletta.xyz/jsonrpc
Authorization: Bearer {{FMG_API_KEY}}
[Options]
http1.1: true
insecure: true

{
  "method": "add",
	"params": [
		{
			"data": {
				"action": 1,
				"name": "Default Policy: cust{{custid}}",
				"dstaddr": [
					"all"
				],
				"dstintf": [
					"cust{{custid}}_in",
					"cust{{custid}}_out"
				],
				"ip-version-type": "ipv4",
				"logtraffic": 2,
				"np-acceleration": 1,
				"profile-protocol-options": [
					"default"
				],
				"schedule": [
					"always"
				],
				"service": [
					"ALL"
				],
				"srcaddr": [
					"all"
				],
				"srcintf": [
					"cust{{custid}}_in",
					"cust{{custid}}_out"
				],
				"ssl-ssh-profile": [
					"no-inspection"
				],
				"status": 1
			},
			"url": "pm/config/adom/SecureEdge/pblock/cust{{custid}}/firewall/policy"
		}
  ],
  "id": 999
}


