#set text(lang: "es")

= Resumen

En esta práctica se implementaron mecanismos de detección de ataques relacionados con técnicas MITM (Man In The Middle), concretamente ARP Spoofing y DNS Snooping/Kaminsky, utilizando Docker, Bettercap y Scapy.

Se desarrollaron sistemas de detección basados en firmas capaces de identificar anomalías en tráfico ARP y DNS dentro de un entorno controlado y aislado mediante contenedores Docker.

= Índice

#outline()

= Introducción

Los ataques MITM permiten interceptar tráfico de red mediante técnicas de suplantación de identidad. Uno de los métodos más utilizados en redes locales es el ARP Spoofing, donde un atacante manipula las tablas ARP de los equipos para asociar direcciones IP legítimas con direcciones MAC falsas.

Por otro lado, ataques relacionados con DNS, como DNS Snooping o el ataque de Kaminsky, permiten realizar reconocimiento de infraestructura o intentar comprometer la caché DNS mediante ráfagas de consultas a subdominios inexistentes.

El objetivo de esta práctica fue implementar mecanismos de detección IDS básicos mediante Scapy para identificar este tipo de comportamientos sospechosos en tiempo real.

= Desarrollo

== Parte 1: ARP Spoofing

Se diseñó un laboratorio Docker compuesto por:

- Víctima
- Router
- Atacante
- Servidor Web
- Resolver DNS

Todos los contenedores se conectaron mediante una red virtual privada.

Para la simulación del ataque se utilizó Bettercap realizando envenenamiento ARP contra la víctima.

La detección se implementó mediante una función denominada `alert_arpspoof`, desarrollada con Scapy.

La lógica de detección consiste en monitorizar respuestas ARP y detectar inconsistencias cuando una dirección IP cambia de dirección MAC durante la ejecución.

=== Funcionamiento de la firma IDS

La firma almacena relaciones IP-MAC válidas observadas previamente.

Cuando se detecta una respuesta ARP con una MAC distinta para una IP ya conocida, el sistema genera una alerta indicando posible ARP Spoofing.

== Parte 2: DNS Snooping / Kaminsky

Para la segunda parte se implementó un sistema de detección basado en umbrales.

La función `alert_dnssnooping` monitoriza tráfico DNS y contabiliza consultas dirigidas a subdominios inexistentes dentro de una ventana temporal.

El objetivo es detectar patrones similares a:

- DNS Snooping
- Enumeración DNS
- Kaminsky Attack
- Reconocimiento de infraestructura

El tráfico malicioso se generó mediante Scapy usando consultas DNS aleatorias hacia múltiples subdominios inexistentes.

=== Funcionamiento de la firma IDS

El sistema:

- Extrae dominios base
- Cuenta consultas en intervalos de tiempo
- Genera alerta cuando se supera un umbral definido

Este enfoque reduce falsos positivos y permite identificar comportamientos anómalos de reconocimiento DNS.

= Resultados

#table(
  columns: 4,
  [Prueba], [Entrada], [Resultado esperado], [Resultado obtenido],

  [ARP Spoofing],
  [Cambio IP-MAC],
  [Generación de alerta],
  [Detectado correctamente],

  [DNS Snooping],
  [20 consultas DNS aleatorias],
  [Superación de umbral],
  [Detectado correctamente],
)

Se obtuvieron alertas en tiempo real tanto para anomalías ARP como para consultas DNS sospechosas.

== Evidencia ARP Spoofing

#image("../evidence/arp_alerts.png", width: 95%)    

La figura anterior muestra cómo el sistema detecta inconsistencias IP-MAC provocadas durante el ataque ARP Spoofing realizado con Bettercap.

Se puede observar cómo distintas direcciones IP cambian de dirección MAC, comportamiento típico de ataques MITM basados en ARP.

== Evidencia DNS Snooping

#image("../evidence/dns_alerts.png", width: 95%)

La figura muestra múltiples consultas DNS dirigidas a subdominios aleatorios generados mediante Scapy.

El sistema detecta que el número de consultas supera el umbral configurado dentro de una ventana temporal reducida, generando alertas asociadas a DNS Snooping/Kaminsky.

= Conclusiones

La práctica permitió implementar mecanismos básicos de detección IDS utilizando análisis de tráfico con Scapy.

Los resultados obtenidos demuestran que es posible identificar comportamientos asociados a ataques MITM y anomalías DNS mediante reglas simples basadas en firmas y umbrales.

Además, Docker facilitó la creación de un entorno aislado y reproducible para la simulación segura de ataques de red.

El uso de herramientas como Bettercap y Scapy permitió comprender el funcionamiento interno de protocolos como ARP y DNS, así como las debilidades explotadas por distintos tipos de ataques de suplantación.

= Bibliografía

#bibliography("bibliography.bib", full: true)


