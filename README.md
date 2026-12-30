<div align="center">

# 🏔️ AC-Maps

**Echte Alpenstraßen für Assetto Corsa – frei befahrbar, aus Laserscan-Daten gebaut**

*Real Alpine roads for Assetto Corsa: free roam, built from laser scan data*

![Assetto Corsa](https://img.shields.io/badge/Assetto_Corsa-Freeroam-c00020)
![Straßen](https://img.shields.io/badge/Stra%C3%9Fen-395_km-2f855a)
![Startplätze](https://img.shields.io/badge/Startpl%C3%A4tze-30_je_Map-2b6cb0)
![Claude Code](https://img.shields.io/badge/gebaut_mit-Claude_Code-d97757)

![Furkajoch in Assetto Corsa](bilder/titel.jpg)

[Maps](#maps) · [Installieren](#installieren) · [Teleport](#teleport) · [Probleme lösen](#probleme-lösen) · [So entstehen die Maps](#so-entstehen-die-maps) · [Quellen](#quellen-und-lizenzen) · [English](#english)

</div>

---

## Maps

| Map | Straßen | Gebiet | Download |
|---|---|---|---|
| **Alberschwende** | **149 km** | Bregenzerwald: Alberschwende, Schwarzach, Bildstein mit Bildsteinerstraße, Grub – Vogelsang, Buch, Bödele, Lorena, Schwarzenberg, Egg, Schetteregg, Lingenau, Langenegg | [Zip, 1,2 GB](https://github.com/mathiask369/acmaps/releases/download/alberschwende/alberschwende.zip) |
| **Damüls** | **87 km** | Au, Damüls, Furkajoch, Laterns, Rankweil, Übersaxen, Großes Walsertal, Faschina | [Zip, 1,1 GB](https://github.com/mathiask369/acmaps/releases/download/damuels/damuels.zip) |
| **Tirol** | **84 km** | Lechtal: Steeg, Kaisers, Häselgehr, Gramais, Hahntennjoch, Imst | [Zip, 1,1 GB](https://github.com/mathiask369/acmaps/releases/download/tirol/tirol.zip) |
| **Hochtannberg** | **75 km** | Bezau, Au, Schoppernau, Hochtannbergpass, Warth, Lech, Oberlech, Schönenbach | [Zip, 1,0 GB](https://github.com/mathiask369/acmaps/releases/download/hochtannberg/hochtannberg.zip) |

Alle Maps haben 30 Startplätze, Tag und Nacht mit Straßenlaternen sowie echte Mauern, Tunnel, Galerien und Kreuzungen. KI-Verkehr gibt es nicht.

### Alberschwende – 149 km

![Alberschwende im Spiel](bilder/alberschwende_spiel.jpg)

<details><summary>Karte von Alberschwende</summary>

![Karte Alberschwende](bilder/alberschwende.png)

</details>

### Damüls – 87 km

![Damüls im Spiel](bilder/damuels_spiel.jpg)

<details><summary>Karte von Damüls</summary>

![Karte Damüls](bilder/damuels.png)

</details>

### Tirol – 84 km

![Tirol im Spiel](bilder/tirol_spiel.jpg)

<details><summary>Karte von Tirol</summary>

![Karte Tirol](bilder/tirol.png)

</details>

### Hochtannberg – 75 km

![Hochtannberg im Spiel](bilder/hochtannberg_spiel.jpg)

<details><summary>Karte von Hochtannberg</summary>

![Karte Hochtannberg](bilder/hochtannberg.png)

</details>

## Installieren

### Über unseren Server (am einfachsten)

1. **nightridersAT1** oder **nightridersAT2** in Content Manager öffnen. Welche Map gerade läuft, siehst du dort beim Map-Bild. Ist der Installieren-Knopf nach einem Map-Wechsel grau, Content Manager neu starten.
2. Auf **Install missing content** klicken und den Download abwarten. Bei einer älteren Version heißt der Knopf **Install updates**.
3. Mit **Strg+J** die Downloads öffnen und dort auf **Install** klicken.
4. Zurück zum Server, auf **Refresh** und dann auf **Join** klicken.

Geladen wird nur die Map. Die Autos des Servers stammen alle aus dem Spiel und seinen DLC-Paketen, siehe [Probleme lösen](#probleme-lösen).

### Von Hand

Die Zip-Datei aus der Tabelle herunterladen und auf das Fenster von Content Manager ziehen.

### Das brauchst du

- Assetto Corsa auf dem PC und [Content Manager](https://acstuff.ru/app/)
- [Custom Shaders Patch](https://acstuff.ru/patch/), für den Server mindestens Build 2144
- je Map ungefähr 2 GB freien Speicherplatz

## Teleport

Auf unseren Servern ist links im Bild der Knopf **Teleport**. Er öffnet eine Karte, und ein Klick auf einen orangen Punkt setzt dich dorthin. Die Punkte liegen an den Enden der schönsten Abschnitte. Du musst dafür nichts installieren, denn das Skript kommt beim Beitreten vom Server.

Du darfst überall in beide Richtungen fahren und wirst dafür nicht vom Server geworfen.

## Probleme lösen

Diese Punkte kann nur jeder auf seinem eigenen PC beheben:

| Problem | Lösung |
|---|---|
| **Es ruckelt alle paar Meter**, obwohl die FPS hoch sind | In Content Manager unter *Settings → Custom Shaders Patch* die Einstellung **Chunks optimization** auf **Disabled** stellen. Bei uns war das die Ursache für alle Hänger. |
| **„Join“ ist grau** | Es fehlt ein Auto oder die Map. Content Manager zeigt oben unter *Errors*, was fehlt. Auch ein einziges fehlendes Auto sperrt den Beitritt. |
| **Autos fehlen** | Alle Autos auf den Servern stammen von Kunos, also aus dem Spiel und seinen DLC-Paketen. Mods brauchst du keine. Fehlt ein Auto, fehlt dir das passende DLC-Paket. |
| **„Install missing content“ ist grau** | Meistens läuft der Download schon. Mit **Strg+J** nachsehen. |
| **Kein Knopf zum Installieren** | Content Manager neu starten und beim Server zweimal auf **Refresh** klicken. |
| **Kein Teleport-Knopf** | Map aktualisieren (*Install updates*) und Custom Shaders Patch aktualisieren. |
| **Niedrige FPS** | Die Maps sind groß. In Content Manager zuerst Schatten, Spiegelungen, Sichtweite und Gras verringern. Getestet haben wir mit einer GTX 1650 Ti (4 GB). |
| **Map lädt lange** | Beim ersten Start normal. Eine SSD hilft. |
| **Prüfsummen-Fehler (checksum)** beim Beitreten | Deine Version passt nicht zum Server. Das genannte Auto oder die Map neu installieren. |

Fehler in der Map gefunden, zum Beispiel eine Stufe in der Straße oder ein Schild auf der Fahrbahn? Bitte unter [Issues](https://github.com/mathiask369/acmaps/issues) melden, am besten mit Bild und dem Namen des nächsten Ortes.

## So entstehen die Maps

Dieses Projekt entsteht zusammen mit [**Claude Code**](https://claude.com/claude-code), einem KI-Assistenten von Anthropic. Ein Mensch gibt die Ziele vor, fährt Probe und kennt die Gegend. Claude Code schreibt die Programme, baut die Maps, prüft sie und richtet die Server ein. Die Grundlage ist das freie Programm [AssettoMapper](https://github.com/draulpozas/assettomapper), das wir dafür erweitert haben.

1. **Straßen** aus OpenStreetMap, die Lage nachgemessen im Laserscan
2. **Höhen** aus Laserscans der Länder, mit bis zu 50 cm Auflösung
3. **Linien und Kreuzungen** aus Luftbildern mit 10 cm Auflösung, wo es sie gibt
4. **Mauern, Hecken und Bäume** nach dem Laserscan
5. **Prüfung** nach jedem Bau: Ein Programm sucht jede Straße nach Hindernissen und Laternen auf der Fahrbahn ab, danach wird Probe gefahren

**Was nicht echt ist:** Häuser haben die richtige Lage, aber keine echten Fassaden. Wegweiser und Ortsschilder sind vereinfacht. Einzelne Stellen können von der Wirklichkeit abweichen.

> ⚠️ Die Maps sind zum Spielen gedacht und nicht zum Üben für echte Straßen. Bitte fahre in echt nach den Verkehrsregeln.

## Was in diesem Repository liegt

| Datei | Zweck |
|---|---|
| [Releases](https://github.com/mathiask369/acmaps/releases) | die fertigen Maps als Zip |
| `t.lua` | Teleport-Skript, das unsere Server an die Spieler schicken |

## Quellen und Lizenzen

- **Straßen, Gebäude, Landnutzung:** © [OpenStreetMap](https://www.openstreetmap.org/copyright) contributors (ODbL)
- **Gelände, Oberflächen und Luftbilder:** © Land Vorarlberg, © Land Tirol (data.tirol.gv.at), © Bayerische Vermessungsverwaltung (www.geodaten.bayern.de), jeweils [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)
- **Schweiz (Kulisse Damüls):** swissALTI3D und SWISSIMAGE © swisstopo, TINITALY/01 © INGV (CC BY 4.0)
- **Horizont:** Copernicus DEM GLO-30 © DLR e.V. 2010-2014 and © Airbus Defence and Space GmbH 2014-2018 provided under COPERNICUS by the European Union and ESA; all rights reserved
- **Texturen und Modelle:** ambientCG und Poly Haven (CC0)
- **Programm:** [AssettoMapper](https://github.com/draulpozas/assettomapper) (GPL-3.0)

Die Daten wurden für das Spiel vereinfacht und bearbeitet. Die genaue Liste liegt in jeder Map in `QUELLEN.txt`. Dieses Projekt gehört weder zu Kunos Simulazioni noch zu Anthropic oder den genannten Ländern.

---

## English

Free-roam tracks for Assetto Corsa, built from real roads in Vorarlberg and Tyrol (Austria) with laser scan elevation data. Every track has 30 start places and no AI traffic.

**Install:** open **nightridersAT1** or **nightridersAT2** in Content Manager (the server page shows the current track; restart Content Manager if the install button stays grey after a track change), press **Install missing content** (or **Install updates**), wait for the download, open the downloads with **Ctrl+J**, press **Install**, then **Refresh** and **Join**. You can also download a zip from the table above and drop it onto Content Manager. Custom Shaders Patch build 2144 or newer is required for the servers.

**Teleport:** press the **Teleport** button at the left edge of the screen and click an orange point on the map.

**Things only you can fix on your PC**

- **Stutter every few metres:** set **Chunks optimization** to **Disabled** in the Custom Shaders Patch settings.
- **Join is greyed out:** a car or the track is missing. One missing car is enough. All server cars are original Kunos cars from the game and its DLC packs, so no car mods are needed.
- **Install button is greyed out:** the download is probably running already, see **Ctrl+J**.
- **No Teleport button:** update the track and Custom Shaders Patch.
- **Checksum error:** reinstall the track or car that the message names.

**How it is made:** the project is made together with [Claude Code](https://claude.com/claude-code), an AI assistant by Anthropic, on top of the free program [AssettoMapper](https://github.com/draulpozas/assettomapper). A human sets the goals, test-drives and knows the area. Claude Code writes the tools, builds and checks the tracks and sets up the servers.
