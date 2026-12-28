## Access

Open https://__DOMAIN__ and register a Dory account. YunoHost controls access to the site. Dory has its own sign-in and does not use LDAP or single sign-on.

Only grant access to trusted users. Anyone with access can register without email verification and connect to database servers reachable from this host. Use database accounts with limited privileges.

## Storage and recovery

The package runs the upstream Node.js server as a dedicated system user. It extracts the application and Node.js from the official image at install time. No Docker daemon is required. Dory Apps is disabled.

Data lives in `__DATA_DIR__`. A backup briefly stops a running service to snapshot PGlite. Protect backups because they include the authentication secret and connection encryption key. Databases you connect to need their own backups.
