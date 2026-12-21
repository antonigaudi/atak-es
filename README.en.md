<div align="center">

# atak-es

**ATAK in Spanish: a plugin that translates the ATAK-CIV user interface.<br>
Descriptions, settings, alerts and dialogs in Spanish. Bloodhound, Geofence and friends keep their names.**

[🇪🇸 Español](README.md) · 🇬🇧 English
<br>
Also in: [Català](https://github.com/antonigaudi/atak-ca) · [Galego](https://github.com/antonigaudi/atak-gl) · [Euskara](https://github.com/antonigaudi/atak-eu) · [Italiano](https://github.com/antonigaudi/atak-it) · [Português](https://github.com/antonigaudi/atak-pt)

![License: GPL-3.0](https://img.shields.io/badge/license-GPL--3.0--or--later-blue?style=for-the-badge)
![Status: tested in ATAK 4.6](https://img.shields.io/badge/status-tested_in_ATAK_4.6-2ea44f?style=for-the-badge)

![ATAK-CIV 4.6](https://img.shields.io/badge/ATAK--CIV-4.6-6b7d2b?style=flat-square)
![Translated strings](https://img.shields.io/badge/strings-3878-555?style=flat-square)
![No Gradle](https://img.shields.io/badge/builds-without_Gradle-555?style=flat-square)

<img src="docs/img/capturas/ajustes-bloodhound.png" width="100%" alt="ATAK-CIV Bloodhound settings translated into Spanish by atak-es">

</div>

## Why

ATAK-CIV 4.6 already ships a Spanish translation, but it is machine translated: Bloodhound becomes *"sabueso"*
(hound), Geofence becomes *"Geo cerca"*, and *overhead* becomes *"gastos generales"* (overhead costs). About a
thousand strings are still in English.

**atak-es** replaces it with a hand-reviewed translation:

- **3878 strings and 39 option lists**: settings, descriptions, alerts, dialogs and menus.
- **Tool names stay in English** (Bloodhound, Geofence, GeoChat, Data Package, Point Dropper, Range & Bearing, Red X,
  Quick Pic, Lasso, 9-Line, CASEVAC…). Generic names are translated. See the [glossary](GLOSARIO.md).
- **Works with Android set to English or Spanish.** It recognises both the original text and ATAK's machine
  translation.
- **ATAK is not modified.** It is a regular plugin.

## How it works

A plugin cannot replace ATAK's resources, so it translates what is on screen. On load it reads `assets/es.json`
(translation by resource name), asks ATAK for the English and current-locale text of each resource and builds a
*visible text → Spanish* map. Strings with placeholders (`Delete %s?`) become patterns. It then walks every ATAK window
(main activity, settings, dialogs, popup menus) and replaces each known text right before it is drawn. User input
fields are never touched.

## Install

It needs an ATAK build that accepts third-party plugins: the developer `atak.apk` from the ATAK-CIV 4.6 SDK accepts it
as is; the Google Play build only loads plugins signed through the TAK Product Center ([tak.gov](https://tak.gov/)).

1. Install `build/atak-es.apk` on the device: open the file on the phone, or run `adb install build/atak-es.apk`.
2. In ATAK, open **☰** (top right) → **Plugins**. If the list is empty, tap the refresh button and **OK**.
3. Tick **ATAK en español** and tap **Load**. The interface switches to Spanish right away.

To load it automatically every time ATAK starts, enable **Plugin loading** (*Carga de plugins*) under the gear icon
of that same screen. More screenshots in [docs/CAPTURAS.md](docs/CAPTURAS.md).

After installing an update, ATAK unloads the plugin and asks to load it again: tap **OK**. To remove it, untick it or
tap the red bin in its row.

## Build

No Gradle: Android SDK build tools, a JDK 11+ (`JAVA_HOME`) and `main.jar` from the ATAK-CIV 4.6 SDK in `sdk/main.jar`.

```bash
./compilar.sh              # builds build/atak-es.apk
herramientas/probar.sh     # validates the translation and tests the dictionary
```

## Limitations

- Toasts are drawn by Android 11+ outside ATAK and keep ATAK's language.
- Text rendered inside the map (map widgets) is not translated.
- Styled text (bold in some dialogs) loses its styling.
- A marker named exactly like an ATAK string (e.g. *Cancel*) is displayed translated; its real name does not change.
- Tested only with ATAK-CIV 4.6.0.5.

## License

[GPL-3.0-or-later](LICENSE). ATAK-CIV is by the TAK Product Center; this project is not affiliated with or endorsed by
them.
