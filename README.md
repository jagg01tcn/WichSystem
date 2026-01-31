# WichSystem

## Propósito: 
Identificar si un host remoto utiliza Linux o Windows estimando el sistema operativo a partir de su valor TTL.

Problema que resuelve: Permite una primera clasificación del sistema remoto cuando no hay escaneo profundo disponible. Útil para reconocimiento rápido durante auditorías o pruebas de red.

## Casos de uso:

Reconocimiento previo en evaluaciones de seguridad.

Comprobaciones rápidas antes de un escaneo más profundo.

Verificar comportamiento de TTL en hosts internos.

Es ideal para guardarlo en Path del sistema y usarlo como cualquier otro programa sin necesidad de introducir la ruta.

## Entradas:

 $1: dirección IP o dominio.

## Salidas:

Mensaje único con la IP, el valor TTL y la clasificación del sistema.
<img width="687" height="208" alt="image" src="https://github.com/user-attachments/assets/0b92316e-3012-4019-b578-4d85bf52997d" />



Efectos en el sistema: Ninguno. Solo envía un ping de un paquete.

## Dependencias:

`bash`

`ping`

`grep`

`awk`

`timeout`

`tr`

## Pasos básicos de ejecución:

`chmod` +x detectar_sistema_ttl.sh

./detectar_sistema_ttl.sh <IP_o_URL>


## Consideraciones de seguridad:

El valor TTL no es un método definitivo; algunos sistemas modifican su TTL en routers o firewalls.

.<img width="1301" height="663" alt="image" src="https://github.com/user-attachments/assets/7212466b-4178-4f49-b05e-fad0de3994b3" />


