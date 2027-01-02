# InkQuest für den Xteink X4 Pro

InkQuest ist eine eigene, inoffizielle Fassung von [CrossInk](https://github.com/uxjulia/CrossInk) mit eigenem Logo und einem zusätzlichen Startbildschirm: aktuelles Buch, Lesezeit heute und in dieser Woche, 7-Tage-Schnitt, Serie, Wochendiagramm und die letzten drei Bücher. Dazu kommen Wetter, Zeitung, Eintracht-Seiten, Wikipedia-Suche und eine Bibliothek mit Covern. Alles Übrige stammt aus CrossInk. Was sich wann geändert hat, steht im [Log](CHANGELOG.md).

**Nur für den Xteink X4 Pro.** Nicht auf X3, X4 oder X4 Classic aufspielen.

## Erstinstallation

1. Dieses Repo muss **öffentlich** sein, solange der Reader nach Updates sucht.
2. Unter **Actions → Firmware bauen → Run workflow** den ersten Bau starten, falls er nicht schon läuft.
3. Unter **Releases** die Datei `firmware-x4-pro-v….bin` herunterladen und auf die SD-Karte kopieren. Vorher die Karte sichern, auch den versteckten Ordner `.crosspoint`.
4. Auf dem Reader in den Einstellungen **SD-Karten Firmware-Update** öffnen und die Datei auswählen.
5. Beim ersten Start stellt InkQuest sich einmalig selbst ein: Startbildschirm Lesestatistik, Deutsch, Datum wie 28.05.2027, 24-Stunden-Uhr und das Cover des aktuellen Buchs als Standby-Bild. Danach bleibt jede eigene Änderung erhalten.

Uhrzeit und Datum stellen sich beim Wetterabruf selbst, auch auf Sommer- und Winterzeit. Ohne Wetter: **Einstellungen → System → Gerät**.

Unten stehen nur Bibliothek, Dateien, Wikipedia-Suche, Zeitung, Spielplan und Einstellungen; Lesezeichen und Plugins kommen dazu, wenn es welche gibt. Die ausführliche Statistik öffnet sich per Tipp auf das Diagramm, die **Datenübertragung** liegt unter **Einstellungen → System**.

Bedienung: Der Pfeil oben links geht einen Schritt zurück, die Home-Taste direkt zum Startbildschirm. Die obere Leiste mit Akku, Netz, Datum, Uhrzeit und Wetter steht überall außer in Büchern. Zwei Pfeile neben dem Netzsymbol heißen, dass die Verbindung gerade steht; sonst ist das WLAN aus, um Strom zu sparen.

Wetter: oben rechts auf **Ort wählen** tippen und den Ort eingeben. Der Reader muss dafür ein WLAN gespeichert haben. Die Daten stammen von [Open-Meteo.com](https://open-meteo.com/) (CC BY 4.0). Der Ort bleibt auf der SD-Karte und wird nur für die Abfrage an Open-Meteo geschickt.

Ein Tipp auf das Wetter öffnet die Vorhersage: jetzt, die nächsten 24 Stunden und sieben Tage. Der Kreispfeil lädt neu, ein Tipp auf den Ortsnamen ändert den Ort.

Eintracht: Der **Fußball** zeigt das nächste Spiel von Eintracht Frankfurt, alle Spiele in Bundesliga, DFB-Pokal und Europapokal sowie die Reiter Spieltag (alle neun Partien), Tabelle und Torjäger. Der nächste Gegner steht mit Tabellenwerten und Form neben der Eintracht, das nächste Spiel auch auf dem Startbildschirm. Ein Tipp auf ein Spiel, auch auf fremde Partien im Spieltag, öffnet Torschützen und Statistik, vor dem Spiel den Vergleich beider Teams mit ihren letzten fünf Spielen; der Direktvergleich zeigt die letzten zehn Duelle. Zu gespielten Partien gibt es den Reiter **Spielbericht** mit den Texten von Sportschau, bundesliga.com, Sky Sport, hessenschau und SGE4EVER.de, soweit sie frei zugänglich sind; das Blattsymbol im Spielplan führt direkt dorthin und nennt ihre Anzahl. Die Seiten führen nur ihre neuesten Berichte auf, deshalb bleiben geladene bis zum Saisonwechsel auf der SD-Karte; die Adressen der früheren Berichte dieser Saison bringt InkQuest mit. Unter **News** stehen die Artikel von [SGE4EVER.de](https://www.sge4ever.de/) und hessenschau aus den Feeds der Seiten; die neuesten bleiben auf der SD-Karte und sind auch ohne WLAN lesbar. Spiele, Tore und Tabelle stammen von [OpenLigaDB](https://www.openligadb.de/) (ODbL), Torschüsse, erwartete Tore, Ecken, Fouls und Karten der Bundesliga-Spiele von [football-data.co.uk](https://www.football-data.co.uk/), Zuschauer und Schiedsrichter aus dem Saisonartikel der englischen Wikipedia (CC BY-SA 4.0). Ein eigenes Bild statt des Bierkrugs: als `spielvorschau.bmp` (BMP, 80 x 80 Pixel, größere werden verkleinert) in den Ordner `InkQuest` auf der SD-Karte legen. Für jeden Gegner kann ein eigenes Bild in `InkQuest/vereine/` liegen, benannt nach dem Vereinskürzel (zum Beispiel `S04.bmp`); alle Kürzel stehen in `InkQuest/LIESMICH.txt`. InkQuest enthält selbst keine Vereinswappen.

Zeitung: Das **Zeitungssymbol** öffnet die Meldungen des Tages mit den Schlagzeilen auf einer Seite und je einem Reiter pro Rubrik. Ist der letzte Abruf über eine Stunde her, fragt der Reader höchstens einmal pro Stunde, ob er neue Daten laden soll; dann holt er die Ausgabe und alle Artikel im Hintergrund, auch wenn die Seite verlassen wird, und zeigt unten, wie weit er ist. Ein Tipp auf eine Meldung öffnet den Artikel, nur als Text. Bleibt es beim Anriss, steht der Grund darunter; ein Schloss zeigt schon in der Liste, dass eine Seite Werbung oder ein Abo verlangt. Das Uhrsymbol öffnet die Ausgaben der letzten sieben Tage, das Lesezeichen am Ende der Reiter die gemerkten Artikel. Berichten mehrere Quellen über dasselbe Ereignis, kommt nur der Artikel der Quelle, die in der Liste weiter oben steht; verglichen werden nur die Wörter der Überschriften, das trifft nicht immer. Die Quellen stehen in `InkQuest/quellen.txt` auf der SD-Karte: je Zeile `Rubrik | Name | Adresse des RSS-Feeds | nur`, höchstens 4 Rubriken und 12 Quellen; `nur` ist freiwillig und lässt nur Meldungen mit diesem Teil der Adresse oder diesen Wörtern durch. Voreingestellt sind tagesschau, t-online, Euronews, Sportschau, n-tv und finanzmarktwelt. Die Rubrik Wissen mit dem Artikel des Tages der Wikipedia kommt immer dazu. **Alles laden** unten auf der Titelseite holt fehlende Artikel, Spiele, Berichte und Eintracht-News, für einen Tag ohne WLAN. InkQuest steht in keiner Verbindung zu diesen Anbietern; die Texte gehören ihnen und werden nur zum eigenen Lesen geladen.

Gelesene Artikel stehen in Zeitung und Eintracht-News grau. Gemerkt wird dafür nur eine Kennziffer je Artikel.

Artikel aus Zeitung, Eintracht-News und Wikipedia haben unter **Aa** eigene Einstellungen für Schriftart, Größe, Zeilenabstand und Licht. Bücher haben ihre eigenen, ebenfalls unter **Aa** im Buchmenü. Beide bleiben nach Neustart und Update erhalten. Die Zeit in einem Artikel zählt zur Lesezeit und zur Serie, nach denselben Regeln wie in Büchern, aber zu keinem Buch. Spielplan, Tabellen und Artikellisten zählen nicht.

Merkliste: Das Lesezeichen oben in einem Artikel speichert ihn auf der SD-Karte, höchstens 200. Die Liste öffnet sich über dasselbe Symbol in der Zeitung und im Wikipedia-Verlauf und ist ohne WLAN lesbar. Über das Funksymbol in der Merkliste nimmt der Reader einen Link vom Handy an: QR-Code scannen, Link einfügen, senden. Beide müssen im selben WLAN sein; die Seite ist nur erreichbar, solange sie auf dem Reader offen ist.

Lesejahr: In der Lesestatistik öffnet das Uhrsymbol den Rückblick auf das Jahr mit Monaten, Serie und beendeten Büchern.

Standby: Die Infoseite zeigt das Cover des aktuellen Buchs, darunter Lesefortschritt, das nächste Eintracht-Spiel und zwei Schlagzeilen vom Zeitpunkt des Einschlafens. **Einstellungen → Anzeige → Standby-Infos** schaltet auf eine schmale **Infozeile** oder auf **Nur Cover** um.

Wikipedia: **Globus** antippen, Begriff eingeben, Treffer wählen. Die letzten 15 Suchbegriffe stehen zum Antippen darunter. Das WLAN ist nur während des Ladens an. Die Texte stehen unter CC BY-SA 4.0.

WLAN und Hotspots: auf dem Startbildschirm das WLAN-Symbol antippen, von überall sonst von oben wischen. Die Seite zeigt, welche Netze gerade in Reichweite sind; der Kreispfeil sucht neu, der Stern setzt ein Netz als Favorit nach oben. Benutzt wird immer nur das aktive Netz; auf ein anderes, zum Beispiel den Handy-Hotspot, schaltet der Reader nur nach einem Tipp um. Netze lassen sich auch am Rechner eintragen: in `InkQuest/wlan.txt` auf der SD-Karte je Zeile `Name;Passwort`. Der Reader übernimmt sie beim nächsten Start und löscht sie danach aus der Datei.

Deutsch und Englisch sind fest eingebaut. Die Sprachpakete von CrossInk passen nicht zu InkQuest und werden deshalb nicht angeboten.

## Updates

Ein Update tauscht nur die Firmware. Bücher, Statistiken, Einstellungen und der Ordner `InkQuest` auf der SD-Karte bleiben unberührt.

Jeden Morgen wird geprüft, ob es eine neue CrossInk-Version gibt. Wenn ja, wird sie mit den Anpassungen gebaut und hier veröffentlicht. Der Reader findet sie über **Einstellungen → System → Nach Updates suchen**. GitHub legt dazu eine Meldung unter **Issues** an.

Passt die Anpassung nicht mehr zur neuen Version, schlägt der Lauf fehl, es erscheint kein Update und GitHub meldet auch das unter **Issues**. Der Reader behält dann die bisherige Version. In diesem Fall muss `patches/` überarbeitet werden.

Nach einer eigenen Änderung an `patches/` die Zahl in `REVISION` um eins erhöhen und den Eintrag in `CHANGELOG.md` ergänzen. Nach einem Update zeigt der Reader das Log einmal von selbst, später unter **Einstellungen → System → InkQuest-Log**.

## Zurück zum normalen CrossInk

Die offizielle Datei `firmware-x4-pro-v….bin` von CrossInk auf die SD-Karte kopieren und genauso installieren.

Lizenz: MIT, siehe `LICENSE`.
