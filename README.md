# Práctica 3: MITM y Suplantación

## Objetivo

Implementar mecanismos de detección de:

- ARP Spoofing
- DNS Snooping / Kaminsky

mediante Scapy y Docker.

---

## Estructura

- `src/arp` → detección ARP
- `src/dns` → detección DNS
- `evidence/` → capturas
- `report/` → memoria académica

---

## Instalación

```bash
uv sync
cd src
uv sync
docker compose up -d
