# Policy Block API Calls

This repository contains a number of [hurl files](https://hurl.dev/) which demonstrate how to add/remove/change policy blocks in order to manage FortiGate security policy.

# Description of Files

- [00-lock.hurl](00-lock.hurl) - [locks](https://docs.fortinet.com/document/fortimanager/7.6.3/administration-guide/357486/locking-an-adom)  an administrative domain (ADOM) on the FortiManager
- [01-normalised_interfaces.hurl](01-normalised_interfaces.hurl) - creates normalised interfaces which will be used in the policy.
- [02-create_policy_block.hurl](02-create_policy_block.hurl) - creates a policy block
- [03-apppend_policy_block.hurl](03-apppend_policy_block.hurl) - appends the policy block to a policy package.
- [04-apply_default_policy.hurl](04-apply_default_policy.hurl) - applies a default policy to the policy block.
- [05-add_default_profiles.hurl](05-add_default_profiles.hurl) - 
- [16.1-commit.hurl](16.1-commit.hurl) - commits the changes made
- [16.2-unlock.hurl](16.2-unlock.hurl) - unlocks the ADOM.

# Usage

```
hurl --variable custid=1112 00-lock.hurl 01-normalised_interfaces.hurl 02-create_policy_block.hurl 03-apppend_policy_block.hurl 04-apply_default_policy.hurl 16.1-commit.hurl 16.2-unlock.hurl
```





