# Navidrome with RClone on Fly.io

Hosts Navidrome on Fly.io with Rclone to get at remotely hosted files

Navidrome starts after both rclone mount services and waits until its library
directories (`/mnt/media/Music` and `/mnt/ftp/MP3`) are accessible before
launching. It keeps waiting and logs its status every 30 seconds if either
directory is delayed.
