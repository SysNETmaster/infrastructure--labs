# Windows Server and Active Directory Lab

**Status:** Planned
**Time estimate:** 2 to 3 weekends

## Goal
Build a small domain from scratch and manage it the way a real company does.

## Environment
VirtualBox or VMware Workstation Player, Windows Server 2022 evaluation ISO, one Windows 11 client VM.

## Architecture
_Add a diagram here (draw.io or Packet Tracer screenshot) and save it in an images folder._

## Steps
1. Create two VMs on an internal network.
2. Install Windows Server, set a static IP, and rename it.
3. Install AD DS and promote the server to a domain controller for lab.local.
4. Configure DNS zones and check records with nslookup.
5. Configure DHCP with a scope, exclusions, and a reservation.
6. Create OUs, users, and groups. Use the AGDLP model for a shared folder.
7. Create a file share with NTFS and share permissions.
8. Write and link GPOs: password policy, drive mapping, a desktop restriction.
9. Join the Windows 11 client to the domain and verify the GPOs with gpresult /r.
10. Break something on purpose (wrong DNS, wrong OU) and document how you fixed it.
11. Bonus: back up and restore AD system state.

## Evidence
_Screenshots of each major step and the final working result._

## Problems I faced and how I solved them
_Fill this in honestly while you work. It's the most valuable part for interviews._

## What I learned
_Three to five lines in your own words._
