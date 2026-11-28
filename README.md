# Project Cartoon City

Das **Hauptprojekt** ist jetzt ein Godot-4-Projekt. Die Quelldatei `project.godot` liegt im Repository-Hauptordner.

## Aktueller Meilenstein
Die erste Godot-Szene ist eine ruhige 3D-Graslandschaft mit einzelnen 3D-Grashalmen, blauem Himmel, Sonne und weichen Wolken. Noch keine Spielfigur, Häuser, Fahrzeuge oder Story-Missionen.

## Öffnen in Godot
1. Repository über **Code → Download ZIP** herunterladen oder mit Git klonen.
2. ZIP auf dem Gerät entpacken.
3. Godot-Projektmanager öffnen und **Importieren** wählen.
4. Die Datei `project.godot` im entpackten Ordner auswählen.
5. Projekt öffnen und mit **Play** starten.

## Technik
- Godot **4.7.2 Stable**, Standard-Version ohne .NET
- GDScript
- Compatibility Renderer für bessere Kompatibilität mit Mobilgeräten
- Keine kostenpflichtigen Plugins erforderlich

Wir verwenden 4.7.2 Stable und nicht die neuere 4.8 Release Candidate, damit das Projekt auf einer regulären stabilen Version basiert. <https://godotengine.org/download/archive/>

## Projektstruktur
- `scenes/` – Godot-Szenen
- `scripts/world/` – Gras und Himmel-Umgebung
- `scripts/player/` – vorbereitete Third-Person-Steuerung
- `scripts/core/` – Spielstatus und Speichern
- `scripts/systems/` – Wirtschaft und Missionen
- `docs/` – Game Design Document

## Browser-Link
`index.html` ist vorerst nur eine ältere Web-Vorschau. Das eigentliche Spiel ist das Godot-Projekt. Später kann Godot nach Bereitstellung der passenden Export-Vorlagen auch eine Browser-Version erzeugen.

## Story für später
Die Story-Idee **„Sunbay – Das verschwundene Signal“** ist im GDD festgehalten und wird noch nicht in den aktuellen Meadow-Test eingebaut.
