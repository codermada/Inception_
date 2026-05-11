*This project has been created as part of the 42 curriculum by toloandr.*
## introduction
This is the continuation of the main README.md the parent folder.
# REDIS
- Log in as tha administrator: https://toloandr.42.fr/wp-admin/
- **Plugins** -> **Add Plugins**
- type **redis** in the **Search Plugins** field
- install **Redis Object Cache**
- click **Activate**
- click **Enable Object Cache**
You should see something like

```ini
Status: Connected
Client: PhpRedis (v5.3.7)
```
# FTP
- Install lftp
```bash
apt update
apt install lftp
```
- Test if the ftp server is working
```bash
lftp -u FTP_USER,FTP_PASSWORD toloandr.42.fr
```
# STATIC SITE
- https://toloandr.42.fr:442/
# ADMINER
- https://toloandr.42.fr:443/
- Log in with database credentials in .env

| **Field**   | **Value**             |
|-------------|-----------------------|
| **System**  | MySQL/MariaDB         |
| **Server**  | mariadb:3306          |
| **Username**| DB_USER               |
| **Password**| DB_PASSWORD           |
| **Database**| DB_NAME               |
# WP-CLI

| Command                                                                                   | Description                                             |
|-------------------------------------------------------------------------------------------|---------------------------------------------------------|
| `wp user update admin --user_pass="newpassword"`                                            | Change admin user password                             |
| `wp plugin install plugin-name --activate`                                                  | Install and activate a plugin                          |
| `wp plugin activate plugin-name`                                                           | Activate a plugin                                      |
| `wp plugin deactivate plugin-name`                                                         | Deactivate a plugin                                    |
| `wp plugin list`                                                                            | List all installed plugins                             |
| `wp theme install theme-name --activate`                                                   | Install and activate a theme                           |
| `wp theme activate theme-name`                                                             | Activate a theme                                       |
| `wp theme list`                                                                              | List all installed themes                              |
| `wp user list`                                                                              | List all users                                         |
| `wp user create username email --role=role --user_pass="password"`                          | Create a new user                                      |
| `wp user delete username`                                                                  | Delete a user                                          |
| `wp db export`                                                                              | Export the database to a .sql file                     |
| `wp db import filename.sql`                                                                | Import a database from a .sql file                     |
| `wp db optimize`                                                                            | Optimize the database                                  |
| `wp cache flush`                                                                            | Clear the WordPress cache                              |
| `wp core update`                                                                            | Update WordPress core to the latest version            |
| `wp plugin update --all`                                                                    | Update all plugins                                     |
| `wp theme update --all`                                                                     | Update all themes                                      |
| `wp search-replace 'old-url' 'new-url'`                                                    | Search and replace URLs in the database                |
| `wp option update siteurl "https://new-site-url.com"`                                       | Set the WordPress site URL                             |
| `wp option update home "https://new-site-url.com"`                                          | Set the WordPress home URL                             |
| `wp rewrite flush`                                                                          | Flush rewrite rules (e.g., after changing permalinks)  |

