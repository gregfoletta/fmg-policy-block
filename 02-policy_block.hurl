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
				"anti-replay": 1,
				"auth-path": 0,
				"auto-asic-offload": 1,
				"block-notification": 0,
				"captive-portal-exempt": 0,
				"capture-packet": 0,
				"cgn-eif": 0,
				"cgn-eim": 0,
				"cgn-resource-quota": 16,
				"cgn-session-quota": 16777215,
				"delay-tcp-npu-session": 0,
				"diffserv-copy": 0,
				"diffserv-forward": 0,
				"diffserv-reverse": 0,
				"diffservcode-forward": "000000",
				"diffservcode-rev": "000000",
				"disclaimer": 0,
				"dsri": 0,
				"dstaddr": [
					"all"
				],
				"dstaddr-negate": 0,
				"dstaddr6": null,
				"dstaddr6-negate": 0,
				"dstintf": [
					"cust{{custid}}_in",
					"cust{{custid}}_out"
				],
				"dynamic-shaping": 0,
				"email-collect": 0,
				"fec": 0,
				"firewall-session-dirty": 0,
				"fixedport": 0,
				"fsso-groups": null,
				"geoip-anycast": 0,
				"geoip-match": 0,
				"groups": null,
				"http-policy-redirect": 0,
				"inbound": 0,
				"inspection-mode": 1,
				"internet-service": 0,
				"internet-service-custom": null,
				"internet-service-custom-group": null,
				"internet-service-group": null,
				"internet-service-name": null,
				"internet-service-negate": 0,
				"internet-service-src": 0,
				"internet-service-src-custom": null,
				"internet-service-src-custom-group": null,
				"internet-service-src-group": null,
				"internet-service-src-name": null,
				"internet-service-src-negate": 0,
				"internet-service6": 0,
				"internet-service6-custom": null,
				"internet-service6-custom-group": null,
				"internet-service6-group": null,
				"internet-service6-name": null,
				"internet-service6-negate": 0,
				"internet-service6-src": 0,
				"internet-service6-src-custom": null,
				"internet-service6-src-custom-group": null,
				"internet-service6-src-group": null,
				"internet-service6-src-name": null,
				"internet-service6-src-negate": 0,
				"ip-version-type": "ipv4",
				"ippool": 0,
				"logtraffic": 2,
				"logtraffic-start": 0,
				"match-vip": 1,
				"match-vip-only": 0,
				"nat": 0,
				"nat46": 0,
				"nat64": 0,
				"natinbound": 0,
				"natip": [
					"0.0.0.0",
					"0.0.0.0"
				],
				"natoutbound": 0,
				"network-service-dynamic": null,
				"network-service-src-dynamic": null,
				"np-acceleration": 1,
				"ntlm": 0,
				"ntlm-guest": 0,
				"outbound": 1,
				"passive-wan-health-measurement": 0,
				"pcp-inbound": 0,
				"pcp-outbound": 0,
				"permit-any-host": 0,
				"permit-stun-host": 0,
				"policy-behaviour-type": "standard",
				"policy-expiry": 0,
				"policy-expiry-date": "0000-00-00 00:00:00",
				"policy-offload": 1,
				"policyid": 0,
				"port-preserve": 1,
				"profile-group": null,
				"profile-protocol-options": [
					"default"
				],
				"profile-type": 0,
				"radius-mac-auth-bypass": 0,
				"reputation-direction": 2,
				"reputation-direction6": 42,
				"reputation-minimum": 0,
				"reputation-minimum6": 0,
				"rtp-nat": 0,
				"schedule": [
					"always"
				],
				"schedule-timeout": 0,
				"send-deny-packet": 0,
				"service": [
					"ALL"
				],
				"service-negate": 0,
				"session-ttl": "0",
				"sgt-check": 0,
				"srcaddr": [
					"all"
				],
				"srcaddr-negate": 0,
				"srcaddr6": null,
				"srcaddr6-negate": 0,
				"srcintf": [
					"cust{{custid}}_in",
					"cust{{custid}}_out"
				],
				"ssh-policy-redirect": 0,
				"ssl-ssh-profile": [
					"no-inspection"
				],
				"status": 1,
				"tcp-mss-receiver": 0,
				"tcp-mss-sender": 0,
				"tcp-session-without-syn": 2,
				"timeout-send-rst": 0,
				"tos": "0x00",
				"tos-mask": "0x00",
				"tos-negate": 0,
				"users": null,
				"utm-status": 0,
				"uuid": "00000000-0000-0000-0000-000000000000",
				"vlan-cos-fwd": 255,
				"vlan-cos-rev": 255,
				"wanopt": 0,
				"wanopt-detection": 1,
				"wanopt-passive-opt": 0,
				"wccp": 0,
				"webcache": 0,
				"webcache-https": 0,
				"ztna-device-ownership": 0,
				"ztna-ems-tag": null,
				"ztna-ems-tag-secondary": null,
				"ztna-policy-redirect": 0,
				"ztna-status": 0,
				"ztna-tags-match-logic": 0
			},
			"url": "pm/config/adom/SecureEdge/pblock/cust{{custid}}/firewall/policy"
		}
  ],
  "id": 1025
}


