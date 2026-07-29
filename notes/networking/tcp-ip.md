---
title: TCP/IP Fundamentals
section: Networking
order: 10
keywords: tcp, ip, networking, protocol, packets, osi, layers, udp, handshake, ports
description: How data actually travels across the internet — the TCP/IP layers, and how TCP differs from UDP. (DEMO note — safe to delete.)
---

# TCP/IP Fundamentals

> **DEMO note** — here to test search & styling. Delete it anytime.

**TCP/IP** is the set of rules (a *protocol suite*) that lets computers talk over
the internet. Think of it as a stack of **layers**, each with one job.

## The four layers

| Layer | Job | Example |
|-------|-----|---------|
| Application | The app's language | HTTP, DNS, SMTP |
| Transport | Reliable delivery + ports | **TCP**, **UDP** |
| Internet | Addressing + routing | **IP** |
| Link | Physical wires/wifi | Ethernet |

## TCP vs UDP

- **TCP** — reliable. Does a *handshake*, guarantees order, resends lost packets. Slower.
- **UDP** — fire-and-forget. No handshake, no guarantees. Fast (used for video/games).

```bash
# see active TCP connections
ss -t
```

The key idea: **IP gets the packet to the right machine; TCP makes sure it arrives
correctly and in order.**
