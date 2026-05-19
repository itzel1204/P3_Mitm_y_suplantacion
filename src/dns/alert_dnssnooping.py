from scapy.all import sniff, DNSQR
from collections import defaultdict
import time

THRESHOLD = 10
WINDOW = 5
queries = defaultdict(list)

def alert_dnssnooping(packet):
    if packet.haslayer(DNSQR):
        domain = packet[DNSQR].qname.decode(errors="ignore").rstrip(".")
        now = time.time()

        base_domain = ".".join(domain.split(".")[-2:])
        queries[base_domain].append(now)
        queries[base_domain] = [t for t in queries[base_domain] if now - t <= WINDOW]

        print(f"[DNS] Consulta: {domain}")

        if len(queries[base_domain]) >= THRESHOLD:
            print(f"\n[ALERTA] Posible DNS Snooping/Kaminsky")
            print(f"Dominio base: {base_domain}")
            print(f"Consultas en {WINDOW}s: {len(queries[base_domain])}\n")

print("[*] Monitorizando DNS...")
sniff(iface="br-fb84df83b003", filter="udp port 53", prn=alert_dnssnooping, store=False)
