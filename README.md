# Navidrome with RClone on Fly.io

Hosts Navidrome on Fly.io with Rclone to get at remotely hosted files

Navidrome starts after both rclone mount services and waits until `/mnt/media`
and `/mnt/ftp` are mounted before launching. It keeps waiting and logs its status
every 30 seconds if a mount is delayed.
