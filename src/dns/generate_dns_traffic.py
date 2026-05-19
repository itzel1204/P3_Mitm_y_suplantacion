from scapy.all import IP, UDP, DNS, DNSQR, send
import random
import string
import time

DNS_RESOLVER = "172.30.0.53"
DOMAIN = "example.local"

for i in range(20):
    sub = ''.join(random.choices(string.ascii_lowercase, k=10))
    qname = f"{sub}.{DOMAIN}"

    packet = IP(dst=DNS_RESOLVER)/UDP(dport=53)/DNS(rd=1, qd=DNSQR(qname=qname))
    send(packet, verbose=False)

    print(f"[{i+1}] Consulta enviada: {qname}")
    time.sleep(0.2)
