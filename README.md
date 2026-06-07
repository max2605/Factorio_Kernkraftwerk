# Factorio Kernkraftwerk

Initialer Factorio-2.0-Mod fuer Wasserreaktoren und Strahlung.

## Inhalt

- Siedewasserreaktor (`fk-swr-reactor`) und Druckwasserreaktor (`fk-dwr-reactor`)
- Nuklearchemie-Fluide: Speisewasser, destilliertes Wasser, boriertes Wasser und schweres Wasser
- Brennstoffkreislauf: Uranerz -> Yellowcake -> UF6 -> UO2 -> Pellets -> Brennstaebe -> SWR-/DWR-Brennelemente
- DWR-Hilfssysteme: Dampferzeuger, Druckhalter, boriertes Primaerwasser und sauberer Sekundaerdampf
- SWR-Hilfssysteme: radioaktiver Nassdampf, Feuchteabscheider, kontaminiertes Kondensat und Suppressionspool
- Waste-Back-End: Abklingbecken, CASTOR-Beladung, Trockenlager, Wiederaufarbeitung, HLW/ILW und MOX
- Reaktorzustaende: ausgeschaltet, Start-up, kritisch/stabil, SCRAM, Nachzerfallswaerme und beschaedigt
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
- `/kk-test` gibt Testitems, setzt Cheatmode, erforscht Technologien und schaltet Partikeldebug ein.
- `/kk-test arena` baut ein kleines Testfeld mit befeuertem DWR, Hilfssystemen, Waste-Quelle, Steinmauer, Bleiwand und bleiverstaerkter Betonwand.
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
- Fehlende Pflichtsysteme verhindern stabilen Betrieb und bauen Reaktorschaden sowie Nachzerfallswaerme auf.
- Abklingbecken, Cask-Ladestation, Trockenlager und Hot Cell sind eigenstaendige Strahlungsquellen.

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
