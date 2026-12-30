# AppPersona privacy
 
How our [privacy policy](https://apppersona.com/privacy-policy/) looks in practice.
 
| What we say | See |
|---|---|
| The users table has no column for IP addresses. Profile fields are optional. | [users-schema.sql](users-schema.sql) |
| Install counts are only numbers. A keyed IP hash is cached for 2 days to avoid counting twice. | [install-count.php](install-count.php), [ip-hashing.php](https://github.com/AppPersona/security/blob/main/ip-hashing.php) |
| The web server access log has no IP addresses. Error and rate-limit entries do. | [nginx-logging.conf](nginx-logging.conf) |
| Web server logs are kept for about 14 days. | [logrotate.conf](logrotate.conf) |
 
These are excerpts from production, with the sync date noted in each file. The AppPersona platform itself is closed source.
 
Questions? Use our [contact page](https://apppersona.com/contact/).
 
These excerpts are published for transparency only. All rights reserved.
 
