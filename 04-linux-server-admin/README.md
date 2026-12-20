# Linux Server Administration

**Status:** Planned
**Time estimate:** 1 to 2 weeks

## Goal
Set up and secure a Linux server and run it like production.

## Environment
Ubuntu Server or Rocky Linux VM.

## Architecture
_Add a diagram here (draw.io or Packet Tracer screenshot) and save it in an images folder._

## Steps
1. Install the server and create a non-root admin user.
2. Harden SSH: key login only, disable root login, change the default port (optional).
3. Configure the firewall (ufw or firewalld).
4. Install and configure nginx or Apache as a systemd service.
5. Write a bash backup script and schedule it with cron or a systemd timer.
6. Practice reading logs with journalctl and grep.
7. Create users, groups, and file permissions (chmod and chown) for a shared directory.
8. Document how you troubleshoot a failed service.

## Evidence
_Screenshots of each major step and the final working result._

## Problems I faced and how I solved them
_Fill this in honestly while you work. It's the most valuable part for interviews._

## What I learned
_Three to five lines in your own words._
