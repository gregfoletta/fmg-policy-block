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
				"_gui_sdwan_flag": null,
				"description": null,
				"name": "FOO",
				"option": null,
				"position": 0,
				"provision": 0,
				"script": "{% set customers = [] %}",
				"variables": []
			},
			"url": "/pm/config/adom/SecureEdge/obj/cli/template"
		}
	]
}
