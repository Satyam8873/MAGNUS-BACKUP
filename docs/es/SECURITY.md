<!--
  ======================================================================
   MAGNUS BACKUP  ::  root backup & restore, no grant prompt
   Full app/data backup & restore as root: KernelSU/APatch/Magisk WebUI.

   Copyright (C) 2026  VD171
   SPDX-License-Identifier: AGPL-3.0-or-later

   Free software under the GNU AGPL v3 or later. NETWORK COPYLEFT: run a
   modified version, even as a service, and you MUST offer its source.

   Site           : https://vd171.ru
   Site           : https://vd.priv8.ru
   Site           : https://vd171.github.io/VD-Modules/
   Source         : https://github.com/VD171/VD-Backup
   GitHub         : @VD171 https://github.com/VD171
   XDA-Developers : @VD171 https://xdaforums.com/m/vd171.4699873/
   XDA thread     : https://xdaforums.com/t/VD-Backup.4807267/
   Telegram       : @VD_Priv8 https://t.me/VD_Priv8
   Channel        : @Priv8_VD https://t.me/Priv8_VD
   Discord        : @VD.Priv8 https://discord.com/users/1296831918989639721
   E-mail         : vd.priv8@pm.me
  ======================================================================
-->

> **Languages:** [English](../../SECURITY.md) · [العربية](../ar/SECURITY.md) · [Čeština](../cs/SECURITY.md) · [Deutsch](../de/SECURITY.md) · Español · [فارسی](../fa/SECURITY.md) · [Français](../fr/SECURITY.md) · [हिन्दी](../hi/SECURITY.md) · [Bahasa Indonesia](../id/SECURITY.md) · [Italiano](../it/SECURITY.md) · [日本語](../ja/SECURITY.md) · [한국어](../ko/SECURITY.md) · [Nederlands](../nl/SECURITY.md) · [Polski](../pl/SECURITY.md) · [Português](../pt/SECURITY.md) · [Русский](../ru/SECURITY.md) · [Svenska](../sv/SECURITY.md) · [ไทย](../th/SECURITY.md) · [Türkçe](../tr/SECURITY.md) · [Українська](../uk/SECURITY.md) · [Tiếng Việt](../vi/SECURITY.md) · [中文](../zh/SECURITY.md)

---

# Política de seguridad

Magnus Backup corre como root y maneja tus datos y (opcionalmente) tus credenciales y
frases de cifrado. Nos tomamos la seguridad en serio.

## Reportar una vulnerabilidad

- **Site:** https://vd171.ru
- **Site:** https://vd.priv8.ru
- **Issues:** https://github.com/Satyam8873/MAGNUS-BACKUP/issues
- **GitHub:** [@VD171](https://github.com/VD171)
- **XDA-Developers:** [@VD171](https://xdaforums.com/m/vd171.4699873/)
- **XDA thread:** https://xdaforums.com/t/VD-Backup.4807267/
- **Telegram:** [@VD_Priv8](https://t.me/VD_Priv8)
- **Channel:** [@Priv8_VD](https://t.me/Priv8_VD)
- **Discord:** [@VD.Priv8](https://discord.com/users/1296831918989639721)
- **E-mail:** vd.priv8@pm.me

Incluye una descripción clara y, si es posible, los pasos para reproducir. Responderemos tan
pronto como podamos y te daremos crédito si lo deseas.

## Notas de alcance

- Las credenciales y las frases de cifrado se almacenan cifradas en reposo y nunca se escriben en
  texto claro. Los backups nunca se atan a claves de hardware ligadas al dispositivo (así que se mantienen
  portables), lo que también significa que la frase de cifrado es lo que protege un backup cifrado -
  elige una fuerte.
- Esas credenciales se guardan en almacenamiento cifrado por credencial (`/data/misc_ce`), bloqueado hasta el primer desbloqueo tras reiniciar, así que nunca son legibles antes de ese desbloqueo, a diferencia de `/data/adb`. Una actualización del módulo mueve allí las copias antiguas de forma permanente (verificando cada una antes de borrar el original), y persisten entre reinstalaciones.
- Un destino de copia local debe permanecer cifrado en reposo: solo se permite almacenamiento interno y extraíble del usuario, nunca `/data/adb`, `/data/system` u otras rutas legibles antes del primer desbloqueo, ni un salto `..`. El medio extraíble SD/USB no está cifrado en reposo, por lo que se te avisa (no se bloquea) para activar el cifrado de la copia en él.
- La aplicación complementaria opcional de Google Drive siempre debe ocultarse con [HMA-OSS](https://github.com/frknkrc44/HMA-OSS) para que no
  revele root ni un bootloader desbloqueado.
- La restauración se ejecuta como root, así que cada archivo comprimido se verifica antes de
  escribir nada: un backup cuyo contenido apunte fuera de su destino (una ruta absoluta o un
  componente `..`) se rechaza, y no se extrae ningún fichero hasta que todo el archivo quede
  aprobado.
- Cada binario y biblioteca precompilados son rastreables hasta un upstream público fijado, con un
  SHA-256 registrado, y el manifiesto se incluye en el dispositivo, de modo que la carga empaquetada
  puede auditarse y reproducirse. Consulta [BINARIES.md](BINARIES.md).

<!-- doc-footer -->

---

> _Esta documentación se generó con Claude (Anthropic) y la mantiene VD171. Las correcciones y mejoras son bienvenidas, consulta [CONTRIBUTING.md](CONTRIBUTING.md)._
