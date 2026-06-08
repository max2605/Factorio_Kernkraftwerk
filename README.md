# Factorio Kernkraftwerk

Initialer Factorio-2.0-Mod fuer Wasserreaktoren und Strahlung.

## Inhalt

- Siedewasserreaktor (`fk-swr-reactor`) und Druckwasserreaktor (`fk-dwr-reactor`)
- Nuklearchemie-Fluide: Speisewasser, destilliertes Wasser, boriertes Wasser und schweres Wasser
- Brennstoffkreislauf: Uranerz -> Yellowcake -> UF6 -> UO2 -> Pellets -> Brennstaebe -> SWR-/DWR-Brennelemente
- DWR-Reaktor mit direktem Primaerwasser- und Borwasser-Eingang sowie heissem Primaerwasser-Ausgang
- DWR-Dampferzeuger trennt Primaerkreis und konventionellen Dampfkreis
- SWR-Reaktor mit direktem Speisewasser-Eingang und radioaktivem Dampfausgang
- Radioaktive SWR-Dampfturbine erweitert den Kontrollbereich auf den Turbinenpfad
- Waste-Back-End: Abklingbecken, CASTOR-Beladung, Trockenlager, Wiederaufarbeitung, HLW/ILW und MOX
- Reaktorzustaende: ausgeschaltet, Start-up, kritisch/stabil, SCRAM, Nachzerfallswaerme und beschaedigt
- Reaktor-Circuit-Interface (`fk-reactor-interface`) gibt Statussignale des naechsten Reaktors aus
- Reaktorstatus-UI per `/fk-ui` fuer ausgewaehlte Reaktoren oder Interfaces
- Strahlungsarten: Alpha, Beta, Gamma und Neutronen
- Mauern reduzieren Strahlung entlang der Linie zwischen Reaktor und Spieler
- Bleischutzmodule reduzieren Gamma-Schaden, kosten aber Laufgeschwindigkeit
- Bleiwand und bleiverstaerkte Betonwand bremsen Partikel je nach Strahlungsart
- Verstaerkter Strahlenschutzanzug schuetzt gegen Alpha/Beta und bietet ein Equipment-Grid
- Reaktoren strahlen erst, nachdem sie Brennstoff gebrannt haben
- Strahlungsinventar baut sich mit Laufzeit auf und zerfaellt nach Abschaltung je Strahlungsart
- Debug-Partikel fuer Alpha, Beta, Gamma und Neutronen per `/fk-radiation-debug`

## Debug-Farben

- `A` Magenta/Lila: Alpha, angelehnt an das magenta-gelbe Strahlenwarnsymbol.
- `B` Gruen: Beta/Elektronen, als wissenschaftliche Teilchenvisualisierung.
- `G` Gelb/Orange: Gamma/Fotonenenergie.
- `N` Cyan/Blau: Neutronen, als neutrale Teilchenvisualisierung.

## Debug-Befehle

- `/fk-radiation-debug` schaltet sichtbare A/B/G/N-Partikel um.
- `/fk-radiation-status` zeigt Aktivierung, Laufzeit und Strahlungsinventar des ausgewaehlten Reaktors.
- `/fk-radiation-clear` entfernt simulierte Partikel.
- `/fk-reactor-scram` setzt SCRAM fuer den ausgewaehlten Reaktor.
- `/fk-reactor-start` hebt SCRAM fuer den ausgewaehlten Reaktor auf.
- `/fk-reactor-power 0..100` setzt das Leistungsziel des ausgewaehlten Reaktors.
- `/fk-interface-status` zeigt die Kopplung des ausgewaehlten Reaktor-Circuit-Interface.
- `/fk-ui` schaltet eine kleine Ingame-Statusanzeige fuer den ausgewaehlten Reaktor oder das ausgewaehlte Interface um.
- `/kk-test` gibt Testitems, setzt Cheatmode, erforscht Technologien und schaltet Partikeldebug ein.
- `/kk-test arena` baut ein beschriftetes Testfeld mit betriebsbereitem DWR-Block oben, betriebsbereitem SWR-Block unten, Interfaces, Teststrom, Dampferzeuger/Turbine und Abschirmwaenden.
- `/kk-test clear` loescht simulierte Partikel und Debug-Renderings.
- `/fk-test` ist ein Alias fuer `/kk-test`.

## Abschirmung

- Steinmauern bremsen Alpha/Beta stark, Gamma/Neutronen nur begrenzt.
- Bleiwaende bremsen Gamma stark, sind gegen Neutronen aber nicht optimal.
- Bleiverstaerkte Betonwaende kombinieren Masse und Beton/Borcarbid und bremsen Gamma sowie Neutronen besser.
- Partikelschaden basiert auf deponierter Energie, Naehe und Restgeschwindigkeit.
- Wandmaterialien koennen Partikelenergie verlieren lassen, Partikel absorbieren oder die Flugbahn streuen.
- Baeume wirken als organisches Material, Felsen/Ressourcen als mineralisches Material und Maschinen/Gebaeude als Metall.
- Wasser-Tiles und wasserhaltige Rohr-/Tankentitaeten moderieren Neutronen; boriertes Wasser und schweres Wasser haben eigene Profile.
- Biter, Spitter, Wuermer und Spawner nehmen Strahlungsschaden, blockieren aber keine Partikel wie eine Wand.

## Transportmodell

- Partikel fuehren `energy`; die Debug-Helligkeit und Groesse folgen dieser Energie.
- Luft/Flugzeit reduziert Energie langsam je nach Strahlungsart.
- Waende besitzen Materialprofile mit Energieverlust, Absorption, Streuung und Geschwindigkeitsverlust.
- Treffer am Spieler deponieren einen Teil der Partikelenergie und senken die Restenergie des Partikels.
- Alpha wird an Waenden fast immer absorbiert, Gamma wird vor allem durch Blei absorbiert, Neutronen werden durch Beton/Borcarbid staerker moderiert.

## Reaktorlogik

- DWR-Reaktoren erwarten im Umkreis Dampferzeuger und Druckhalter; ECCS-Pumpen reduzieren Schaden bei Stoerfaellen.
- SWR-Reaktoren erwarten im Umkreis Feuchteabscheider und Suppressionspool; ECCS-Pumpen wirken auch dort als Notkuehlung.
- DWR und SWR sind pipebare Nuklear-Prozessmaschinen; Temperatur, Wasserstand, Druck und Nachwaerme bleiben die zentralen Zustandswerte.
- Reaktor- und Dampferzeuger-Ausgangstemperaturen werden scriptseitig dynamisch aus Eingangstemperatur, Leistung, Nachwaerme und Fluidmenge als Durchflussproxy berechnet.
- Pflichtsysteme zaehlen nur als gekoppelt, wenn sie passende Rezepte fahren oder passende Fluide enthalten.
- Fehlende oder nicht gekoppelte Pflichtsysteme verhindern stabilen Betrieb und bauen Reaktorschaden sowie Nachzerfallswaerme auf.
- Leere Abklingbecken, Cask-Ladestationen, Trockenlager und Hot Cells strahlen nicht pauschal; sie werden erst mit radioaktivem Inhalt oder aktivem radioaktivem Prozess zur Strahlungsquelle.

## Circuit-Signale

Ein `fk-reactor-interface` koppelt sich an den naechsten SWR/DWR im Umkreis von 18 Tiles und schreibt Statussignale:

- `T`: Kerntemperatur in Grad C
- `P`: Druck in bar
- `W`: Wasserstand in Prozent
- `L`: Leistung in Prozent
- `H`: Nachzerfallswaerme
- `C`: Containment-Integritaet in Prozent
- `D`: Reaktorschaden
- `B`: Abbrand/Laufzeit in Sekunden
- `R`: Gesamt-Strahlungsinventar
- `S`: Zustandscode, 0 offline, 1 Start-up, 2 kritisch, 3 SCRAM, 4 Nachwaerme, 5 beschaedigt
- `A`, `E`, `G`, `N`: Alpha-, Beta-, Gamma- und Neutroneninventar
- `I`: Kuehlmittel-Eingangstemperatur in Grad C
- `O`: Kuehlmittel-Ausgangstemperatur in Grad C
- `U`: Dampf-/Siedetemperatur in Grad C
- `F`: Kuehlmittelmenge als Durchflussproxy
- `X`: Kuehlungsdefizit

## Ingame-UI

`/fk-ui` zeigt ein kompaktes Statuspanel oben im Spiel. Wenn ein Reaktor ausgewaehlt ist, zeigt es dessen Zustand direkt. Wenn ein `fk-reactor-interface` ausgewaehlt ist, zeigt es den gekoppelten Reaktor im Umkreis. Aktuell ist die UI nur lesend: Leistung, Leistungsziel, Temperatur, Druck, Wasserstand, Nachwaerme, Kuehlmittel-Ein/Ausgang, Dampftemperatur, Durchflussproxy, Kuehlungsdefizit, Containment, Schaden, fehlende Hilfssysteme und Strahlungsinventar. Steuerbefehle per UI oder Circuit-Eingang kommen im naechsten Schritt.

## Materialtreffer

- `ABS`: Partikel wurde absorbiert.
- `STR`: Partikel wurde gestreut und fliegt mit geaenderter Richtung weiter.
- `SLOW`: Partikel wurde vor allem abgebremst bzw. hat Energie verloren.
- `CAP->G`: Neutron wurde eingefangen und erzeugt ein schwaches Gamma-Sekundaerpartikel.

## Entwicklungsumgebung

Zielumgebung: Windows.

Zum lokalen Testen den Ordner in den Factorio-Modordner kopieren oder als ZIP mit dem Namen `Factorio_Kernkraftwerk_0.1.0.zip` packen.

## Designanforderungen

Die weitere Mod-Architektur basiert auf [docs/design-requirements.md](docs/design-requirements.md). Diese Spezifikation wurde aus dem DOCX-Konzept `PWR, BWR und Factorio-Kernenergie.docx` uebernommen und dient als Grundlage fuer kommende Implementierungs-Issues.

## Issue-Referenz

Initiale Nutzeranforderung: <https://github.com/max2605/Factorio_Kernkraftwerk/issues/1>
