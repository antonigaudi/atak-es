<div align="center">

# atak-es

**ATAK en español: un plugin que traduce la interfaz de ATAK-CIV.<br>
Descripciones, ajustes, avisos y diálogos en español. Bloodhound, Geofence y compañía siguen llamándose igual.**

🇪🇸 Español · [🇬🇧 English](README.en.md)
<br>
También en: [Català](https://github.com/antonigaudi/atak-ca) · [Galego](https://github.com/antonigaudi/atak-gl) · [Euskara](https://github.com/antonigaudi/atak-eu) · [Italiano](https://github.com/antonigaudi/atak-it) · [Português](https://github.com/antonigaudi/atak-pt)

![Licencia: GPL-3.0](https://img.shields.io/badge/licencia-GPL--3.0--or--later-blue?style=for-the-badge)
![Estado: probado en ATAK 4.6](https://img.shields.io/badge/estado-probado_en_ATAK_4.6-2ea44f?style=for-the-badge)

![ATAK-CIV 4.6](https://img.shields.io/badge/ATAK--CIV-4.6-6b7d2b?style=flat-square)
![Textos traducidos](https://img.shields.io/badge/textos-3878-555?style=flat-square)
![Sin Gradle](https://img.shields.io/badge/compila-sin_Gradle-555?style=flat-square)

[Capturas](docs/CAPTURAS.md) · [Glosario](GLOSARIO.md) · [Cómo funciona](#cómo-funciona) · [Compilar](#compilar) · [Limitaciones](#limitaciones)

<img src="docs/img/capturas/ajustes-bloodhound.png" width="100%" alt="Ajustes de Bloodhound en ATAK-CIV traducidos al español por atak-es">

<img src="docs/img/capturas/menu-herramientas.jpg" width="100%" alt="Menú de herramientas de ATAK-CIV en español, con Geofence, Data Packages y Quick Pic en inglés">

</div>

## La idea

ATAK-CIV 4.6 ya trae una traducción al español, pero es automática y se nota: *"Preferencias de **sabueso**"*,
*"**Geo cerca**"*, *"la distancia entre el designador y el objetivo para **gastos generales**"* (por *overhead*).
Además, unos mil textos siguen en inglés.

**atak-es** sustituye esa traducción por una revisada a mano:

- **3878 textos y 39 listas de opciones** traducidos: ajustes, descripciones, avisos, diálogos y menús.
- **Los nombres de herramientas no se traducen**: Bloodhound, Geofence, GeoChat, Data Package, Point Dropper,
  Range & Bearing, Red X, Quick Pic, Lasso, 9-Line, CASEVAC… Los genéricos sí: *Contacts → Contactos*,
  *Routes → Rutas*, *Settings → Ajustes*. Los criterios están en el [glosario](GLOSARIO.md).
- **Funciona con Android en inglés o en español.** El plugin reconoce tanto el texto original como la traducción
  automática de ATAK y pone la suya en ambos casos.
- **No modifica ATAK.** Es un plugin normal; se carga o se descarga desde *Ajustes → Plugins*.

| Inglés | Traducción automática de ATAK | atak-es |
|---|---|---|
| Bloodhound Preferences | Preferencias de sabueso | Preferencias de Bloodhound |
| Geofence | Geo cerca | Geofence |
| Tap a map item to bloodhound to. | Toque un elemento del mapa al sabueso. | Toca el elemento del mapa al que hacer Bloodhound. |
| Export Items | Exportar artículos | Exportar elementos |
| Exporting '%s' to KMZ file… | *(sin traducir)* | Exportando '%s' a KMZ… |

## Cómo funciona

Un plugin de ATAK no puede sustituir los recursos de la aplicación, así que el plugin traduce lo que se ve en
pantalla:

1. Al cargarse, lee `assets/es.json` (nuestra traducción por nombre de recurso) y pregunta a ATAK qué texto tiene cada
   recurso en inglés y en el idioma del dispositivo. Con eso arma un diccionario *texto visible → español*.
2. Los textos con huecos (`Delete %s?`, `Downloading %1$s from %2$s`) se convierten en patrones, así que también se
   traducen los mensajes con nombres de archivo, indicativos o números dentro.
3. Recorre todas las ventanas de ATAK (la principal, los ajustes, los diálogos y los menús emergentes) y cambia cada
   texto que tenga traducción **justo antes de dibujarse**, así no se llega a ver en inglés. Lo que escribe el
   usuario (campos de texto) no se toca.

El código está en [`plugin/src/main/java/es/atakes/plugin/`](plugin/src/main/java/es/atakes/plugin/):
`Diccionario.java` hace las coincidencias y `Traductor.java` recorre las ventanas.

## Instalar

Hace falta una versión de ATAK que acepte plugins de terceros:

- **ATAK-CIV de desarrollo** (el `atak.apk` que viene en el SDK de ATAK-CIV 4.6): acepta el plugin tal cual.
- **ATAK-CIV de Google Play**: solo carga plugins firmados por el TAK Product Center, así que habría que pasar el
  plugin por su proceso de firma ([tak.gov](https://tak.gov/)).

### 1. Instalar el APK

El APK es `build/atak-es.apk` (ver [Compilar](#compilar)).

- **En el móvil:** pásale el archivo (cable, correo, mensajería…), ábrelo desde el gestor de archivos y pulsa
  *Instalar*. Si Android avisa de orígenes desconocidos, permite instalar desde esa app.
- **Con adb** (móvil con depuración USB, o Waydroid):

  ```bash
  adb install build/atak-es.apk
  ```

  En Waydroid, si falla con `INSTALL_FAILED_VERIFICATION_FAILURE`, desactiva antes la verificación de
  instalaciones por adb: `adb shell settings put global verifier_verify_adb_installs 0`.

### 2. Cargarlo en ATAK

1. Abre ATAK y toca **☰** (arriba a la derecha) → **Plugins**.
2. Si la lista está vacía, pulsa el botón de refrescar (flechas azules) y luego **OK**.
3. Marca la casilla de **ATAK en español** y pulsa **Load**.

La interfaz cambia a español en el momento, sin reiniciar ATAK. A veces ATAK lo detecta solo al arrancar y pregunta
*"Load plugin: ATAK en español"*: basta con pulsar **OK**.

Para que se cargue solo cada vez que abres ATAK, activa **Carga de plugins** en el engranaje de esa misma pantalla
(*Preferencias de gestión de paquetes TAK*). Si no, después de cerrar ATAK hay que volver a marcarlo.

### Actualizar o quitar

- **Actualizar:** instala el APK nuevo encima. ATAK descarga el plugin al actualizarse y pregunta si quieres volver a
  cargarlo: pulsa **OK**.
- **Desactivar:** quita la marca de su casilla en *Plugins*.
- **Desinstalar:** pulsa la papelera roja de su fila en *Plugins*, o desinstálalo desde Android.

## Compilar

Se compila sin Gradle, con las herramientas del Android SDK, para no depender de versiones antiguas de Gradle y Java.
Hace falta:

- Android SDK con `build-tools` y una plataforma (`ANDROID_HOME`, por defecto `~/Android/Sdk`).
- Un JDK 11 o superior (`JAVA_HOME`).
- `main.jar` del SDK de ATAK-CIV 4.6, copiado en `sdk/main.jar` (o indicado con `ATAK_MAIN_JAR`).

```bash
./compilar.sh              # genera build/atak-es.apk
herramientas/probar.sh     # valida la traducción y prueba el diccionario
```

La primera vez, `compilar.sh` crea una clave de depuración en `sdk/depuracion.keystore` para firmar el APK.

## Mejorar la traducción

Todo está en [`traduccion/es.json`](traduccion/es.json). Cada texto tiene el original (`en`) y la traducción (`es`):

```json
"bloodhoundPreferences": {
  "en": "Bloodhound Preferences",
  "es": "Preferencias de Bloodhound"
}
```

Cambia el `es`, ejecuta `herramientas/probar.sh` y vuelve a compilar. Las comprobaciones fallan si una traducción no
tiene los mismos huecos (`%s`, `%1$d`…) que el original, y avisan si se ha traducido un nombre del glosario que debe
quedarse en inglés.

Algunos textos no son recursos de ATAK sino que están escritos en su código (por ejemplo *"4 Items"* o *"9.1 MB
cached"*). Esos van en la sección `codigo` de `es.json`, con el texto original como clave: `"%d Items": "%d
elementos"`. Para encontrarlos, con el plugin cargado: `adb shell uiautomator dump` y buscar el texto en el XML.

Para otra versión de ATAK, `herramientas/extraer_textos.py atak.apk traduccion/fuente.json` saca todos sus textos.

## Limitaciones

- **Los avisos emergentes (toasts)** los dibuja Android a partir de la versión 11, fuera de ATAK, así que siguen en el
  idioma de ATAK.
- **Lo que se dibuja dentro del mapa** (etiquetas de widgets sobre el mapa) no son vistas de Android y no se traduce.
- **Textos con formato** (negritas en algunos diálogos) pierden el formato al traducirse.
- Si un marcador se llama exactamente igual que un texto de ATAK (por ejemplo *Cancel*), se verá traducido. El
  nombre real no cambia: solo cambia lo que se muestra.
- Probado solo con **ATAK-CIV 4.6.0.5**. Con otras versiones, los textos nuevos se quedan como estén.

## Créditos

- [ATAK-CIV](https://tak.gov/), del TAK Product Center, publicado bajo GPL-3.0. Este proyecto no está afiliado ni
  respaldado por ellos.

## Licencia

[GPL-3.0-or-later](LICENSE).
