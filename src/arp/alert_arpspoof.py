from scapy.all import sniff, ARP

arp_table = {}

def alert_arpspoof(packet):
    if packet.haslayer(ARP) and packet[ARP].op == 2:
        ip = packet[ARP].psrc
        mac = packet[ARP].hwsrc

        print(f"[ARP] {ip} -> {mac}")

        if ip in arp_table and arp_table[ip] != mac:
            print("\n[ALERTA] Posible ARP Spoofing")
            print(f"IP: {ip}")
            print(f"MAC original: {arp_table[ip]}")
            print(f"MAC nueva: {mac}")
        else:
            arp_table[ip] = mac

print("[*] Escuchando ARP en br-fb84df83b003...")

sniff(
    iface="br-fb84df83b003",
    filter="arp",
    prn=alert_arpspoof,
    store=False
)
