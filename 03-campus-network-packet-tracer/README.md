# Campus Network in Packet Tracer

**Status:** Planned
**Time estimate:** 2 to 3 weeks

## Goal
Design and configure a small campus network with redundancy and security.

## Environment
Cisco Packet Tracer (free from Cisco Networking Academy).

## Architecture
_Add a diagram here (draw.io or Packet Tracer screenshot) and save it in an images folder._

## Steps
1. Draw the topology: 2 core/distribution Layer 3 switches, 2 access switches, 1 router, a server VLAN.
2. Create an IP plan with VLSM and document it in a table.
3. Configure VLANs, trunks, and EtherChannel between switches.
4. Configure STP: choose the root bridge and enable PortFast with BPDU Guard on access ports.
5. Configure inter-VLAN routing on the Layer 3 switch.
6. Configure DHCP with ip helper-address for each VLAN.
7. Configure OSPF and verify with show ip ospf neighbor.
8. Configure HSRP for gateway redundancy and test a failover.
9. Configure port security and extended ACLs (for example: guests cannot reach the server VLAN).
10. Configure NAT/PAT to the edge.
11. Save the .pkt file, the IP plan, and the configs in this folder.

## Evidence
_Screenshots of each major step and the final working result._

## Problems I faced and how I solved them
_Fill this in honestly while you work. It's the most valuable part for interviews._

## What I learned
_Three to five lines in your own words._
