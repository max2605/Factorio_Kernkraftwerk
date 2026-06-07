# Designanforderungen fuer eine realistischere Kernenergie-Mod

Quelle: `C:/Users/maxim/OneDrive/Desktop/PWR, BWR und Factorio-Kernenergie.docx`

Diese Datei ist die versionierte Mod-Designgrundlage. Sie beschreibt Zielarchitektur, Spielmechaniken und technische Leitplanken fuer den weiteren Ausbau von `Factorio_Kernkraftwerk`.

Hinweis: Quellenverweise aus dem Ursprungsdokument wurden als vorhandene Referenznummern uebernommen. Konkrete Balancewerte sind Designannahmen, sofern nicht ausdruecklich anders belegt.


### Executive Summary

Druckwasserreaktoren und Siedewasserreaktoren sind beide Leichtwasserreaktoren, unterscheiden sich aber in einem spielmechanisch sehr relevanten Punkt: Der PWR trennt Reaktorkühlkreislauf und Turbinenkreis strikt über Dampferzeuger, während der BWR das im Reaktordruckbehälter erzeugte Dampf-Wasser-Gemisch nach Feuchteabscheidung direkt zur Turbine schickt. Daraus folgen unterschiedliche Bauteile, Materialflüsse, Wartungsanforderungen und Sicherheitslogiken. Ein PWR braucht insbesondere Primärkreis, Pressurizer, Dampferzeuger und borierte Notkühlung; ein BWR spart Dampferzeuger und Pressurizer, braucht dafür aber stärker ausgeprägte Notkühl- und Depressurisierungslogik sowie radiologisch anspruchsvollere Turbinen- und Kondensatpfade. Beide Typen nutzen leicht angereicherten U-235-Brennstoff in Leichtwasserumgebung; moderne Wasserreaktoren können in Teilen des Bestands auch MOX einsetzen. [1]

Factorios aktuelles Kernenergiemodell ist bewusst stark abstrahiert. Der Reaktor verbrennt Uranbrennstoffzellen mit konstanter Rate, erzeugt direkt Wärme, speist Wärmerohre, Wärmetauscher und 500-°C-Dampf, kennt aber weder Moderatorchemie, Primär-/Sekundärkreislauf, Druckhalter, Feuchteabscheider, ECCS, Containment, echte Brennstoffabbrände noch radiologische Nebenströme. Die Nachbarschaftsboni erzeugen ein grid-basiertes Skalierungsgesetz, das physikalisch eher ein Basebuilding-Incentive als ein Reaktormodell ist. Selbst die in Space Age hinzugefügte Fusion ist zwar systemisch tiefer als Vanilla-Fission, aber ebenfalls kein Abbild realer Kerntechnik; sie zeigt nur, dass Wube bereits Nachfrage-skalierte Brennstoffnutzung und geschlossene Kühlmittelkreisläufe modellieren kann. [2]

Die aktuelle Modlandschaft deckt Teilaspekte ab, aber kein einzelner verbreiteter Factorio-Mod liefert derzeit ein vollständiges, konsistentes Abbild des nuklearen Front- und Back-Ends. Realistic Reactors bringt temperaturabhängige Leistung, Steuerung, ECCS, Kühltürme und Kernschmelzen; Plutonium Energy ergänzt Plutonium, MOX und Brutreaktoren; Nuclear Overhaul versucht einen realistischeren Prozess mit LWR/PHWR/LFTR, Thorium und Abfällen; Krastorio 2 erweitert das Spiel breit um Radioaktivität und differenziertere Energieträger, ohne den Detailgrad von Reaktorphysik in den Vordergrund zu stellen; Space Exploration verschiebt die Energiewirtschaft in Richtung orbitaler Netze, 5000-°C-Dampf, Energiebeaming und Antimaterie, statt Fission im Detail aufzubohren. NuclearCraft ist keine Factorio-, sondern eine Minecraft-Mod und eignet sich eher als Querreferenz für Systemtiefe. [3]

Für eine glaubwürdige Factorio-Mod sollte die Priorität deshalb nicht bei maximaler physikalischer Detailtreue pro Brennstab liegen, sondern bei einer robusten, deterministischen, UPS-freundlichen Systemarchitektur: Erzabbau → Yellowcake → Konversion zu UF6 → Anreicherung → Dekonversion → Pelletierung → Brennstab-/Brennelementfertigung → Reaktorbetrieb mit Start-up, stationärer Last, SCRAM und Nachzerfallswärme → Abklingbecken → Trockenlager → optional Wiederaufarbeitung/MOX → Endlager. Das Back-End muss dabei endlich und räumlich relevant sein, sonst bleibt Nuclear im Spiel nur „Solar mit anderen Parts“. Reale Vorbilder für Zwischenlagerung und Endlagerung sind trocken gelagerte CASTOR-artige Behälter, passive Wärmeabfuhr und mehrbarrierige, tiefengeologische Endlagerung; in Deutschland sind hochradioaktive Abfälle nur ein kleiner Volumenanteil, enthalten aber fast die gesamte Radioaktivität. [4]

Mein zentrales Designurteil lautet daher: Eine gute „realistische“ Factorio-Kernenergie-Mod sollte PWR als Standardpfad, BWR als günstigeren, aber wartungs- und kontaminationsintensiveren Alternativpfad, HTR als prozesswärmeorientierten Hochtemperaturpfad und LFTR/MSR als späten, chemisch komplexen Low-Pressure-Pfad anbieten. Optional können MOX und Wiederaufarbeitung als spät freischaltbare Endgame-Optimierung dienen. Alle numerischen Balancewerte unten sind, sofern nicht anders markiert, plausible Annahmen für ein spielbares Moddesign und keine realen Kraftwerkskennzahlen. [5]


### Technische und betriebliche Unterschiede von DWR und SWR

Beide Reaktortypen sind Leichtwasserreaktoren: Wasser moderiert die Neutronen und führt die Wärme ab; benötigt wird dazu angereicherter U-235-Brennstoff. Der Unterschied liegt im thermohydraulischen Grundprinzip. Der PWR hält das Primärwasser unter so hohem Druck, dass es im Reaktordruckbehälter trotz Temperaturen von etwa 291 bis 326 °C nicht siedet; der Wärmeübergang zum Turbinenkreis erfolgt in getrennten Dampferzeugern. Der BWR arbeitet dagegen bei niedrigerem Druck im Reaktordruckbehälter, sodass Wasser dort direkt siedet; nach Feuchteabscheidung und Trocknung geht der Dampf zur Turbine. Für Spielsysteme bedeutet das: PWR = klare Trennung von „radioaktivem Primärkreis“ und „konventionellem Kraftwerksblock“; BWR = weniger Hauptkomponenten, aber mehr radiologische Kopplung von Reaktor und Turbinenhaus. [6]


| Vergleichsmerkmal | Druckwasserreaktor PWR | Siedewasserreaktor BWR | Factorio Vanilla |
| --- | --- | --- | --- |
| Kühlkreislauf | Zwei Kreisläufe: Primärkreis überträgt Wärme an sekundären Dampfkreis. [7] | Ein direkter Dampf-Wasser-Kreislauf; Dampf entsteht im Reaktordruckbehälter und geht nach Abscheidung direkt zur Turbine. [8] | Kein Primär-/Sekundärkreis; Reaktor erzeugt direkt Wärme für Wärmerohre und Wärmetauscher. [9] |
| Moderator | Leichtwasser. [10] | Leichtwasser. [11] | Nicht modelliert; es gibt keinen separaten Moderatorzustand. [12] |
| Brennstoff | Angereicherter U-235-Brennstoff; Wasserreaktoren benötigen enriched fuel, MOX ist in Teilen der Thermoreaktorflotte möglich. [13] | Gleiches Grundprinzip; leicht angereichertes Uran, teils auch MOX möglich. [14] | Uranbrennstoffzellen aus U-235/U-238; keine Assemblies, Pellets oder Cladding. [15] |
| Reaktorbedingungen | Ca. 157 bar, ca. 291–326 °C im Primärkreis. [16] | Ca. 70 bar, ca. 286 °C im Reaktordruckbehälter. [17] | 500–1000 °C als abstraktes Wärmefenster des Heat-Systems. [18] |
| Dampferzeugung | Indirekt im Dampferzeuger. [19] | Direkt im Kern, anschließend Wasserabscheidung/Trocknung. [20] | Im Wärmetauscher; exakt 500-°C-Dampf. [21] |
| Turbinenradiologie | Primärradioaktivität bleibt weitgehend im Reaktorbereich. [22] | Turbine und weitere Anlagenteile können radiologisch belastet sein, weil Reaktordampf direkt genutzt wird. [23] | Nicht modelliert. [12] |

Typische PWR-Komponenten sind Reaktordruckbehälter, Reaktorkühlmittelpumpen, Dampferzeuger und Pressurizer; typische BWR-Komponenten sind Reaktordruckbehälter, Rezirkulation, Dampfseparatoren/Feuchtetrockner, Hauptdampfleitungen, Turbine und Kondensat-/Speisewassersystem. In Factorio sind diese funktionalen Ebenen auf vier Objekte reduziert: Reaktor, Wärmerohr, Wärmetauscher, Dampfturbine. Dieser Reduktionsgrad ist spielerisch elegant, erklärt aber nahezu alle inhaltlichen Lücken gegenüber realer Kerntechnik. [24]

Für Moddesign ist besonders wichtig, dass PWR und BWR keine kosmetischen Reskins sein sollten. Ein PWR sollte im Spiel zusätzliche Gebäudestufen und Fluide für Primärwasser, Sekundärwasser, Borsäure und Dampferzeuger erzwingen. Ein BWR sollte dagegen Dampfleitungen, Feuchteabscheider, radiologisch belastetes Kondensat, Suppressionspool und eine ausgeprägtere Druck-/Depressurisierungsmechanik haben. Sonst bleiben die Unterschiede rein textlich. Diese Ableitung ist ein Designschluss aus den realen Systemunterschieden oben. [25]


### Sicherheit, Notkühlung und Entsorgung

Reale Kerntechnik beruht auf dem Mehrbarrierenprinzip: Brennstoffmatrix und Hüllrohre, druckführende Umschließung des Kühlmittels und schließlich das Containment sollen radioaktive Stoffe zurückhalten. Die zentrale Sicherheitsidee lautet nicht, dass Störungen unmöglich sind, sondern dass mehrere unabhängige oder diverse Ebenen einen Kernschaden verhindern oder seine Folgen begrenzen. Genau dieses abgestufte Denken fehlt dem Factorio-Standardmodell fast vollständig. [26]

Bei PWR-Systemen gehört die Notkühlung konzeptionell zur Einspeisung borierten Wassers in den Reaktorkühlkreislauf, um Kernkühlung und Unterkritikalität zu sichern. Die IAEA betont dafür ausreichend dimensionierte, teils diversitäre Kühlmöglichkeiten und ausreichende Borkonzentrationen. Bei BWR-Systemen muss die ECCS-Architektur sowohl Hochdruck- als auch Niederdruckeinspeisung, Core-Spray/Core-Cooling, Depressurisierung und Langzeitwärmeabfuhr berücksichtigen; zusätzlich spielen bei einigen BWR-Designs turbinegetriebene Wasserversorgungssysteme wie RCIC eine wichtige Rolle, gerade bei Station Blackout. [27]

Damit ergeben sich für Gameplay vier sicherheitstechnische Klassen, die eine Mod abbilden sollte. Erstens reaktivitätsbezogene Systeme: Steuerstäbe, SCRAM, Boration oder Standby-Liquid-Control. Zweitens Wärmesenken: normaler Kühlbetrieb, Nachwärmeabfuhr, Residual Heat Removal, Kühltürme oder Ultimate Heat Sink. Drittens Inventarsicherung: Pumpen, Druckhalter/Depressurisierung, Notkühlung, Druckentlastung. Viertens Freisetzungsbegrenzung: Containment, Filterung, Isolationsarmaturen, Deluge/Spray, gegebenenfalls Wasserstoffmanagement. Ein reines „wenn Wasser fehlt, explodiert der Block“ wäre deshalb zwar simpel, aber fachlich zu flach. [28]

Für das Back-End ist die reale Kette klarer als in vielen Spielen: abgebrannte Brennelemente müssen zunächst weiter gekühlt werden; trockene Zwischenlagerung nutzt robust ausgelegte Behälter mit passiver Wärmeabfuhr; für Deutschland gilt zudem die tiefengeologische Endlagerung als Zielpfad, wobei Salz, Ton und Kristallin als Wirtsgesteine betrachtet werden. BGE betont, dass hochradioaktive Abfälle nur rund fünf Prozent des Abfallvolumens ausmachen, aber etwa 99 Prozent der Radioaktivität enthalten, und dass das Endlager in Deutschland die bestmögliche Sicherheit über eine Million Jahre gewährleisten soll. Alle deutschen Brennelement-Zwischenlager sind als Trockenlager mit passiver Naturzugkühlung konzipiert; die Brennelemente verbleiben im deutschen Konzept in der Regel standortnah, bis sie endlagergerecht konditioniert und endgelagert werden. [29]

Wiederaufarbeitung ist technisch vorhanden, aber nicht kostenlos und nicht „abfallfrei“. IAEA-Referenzen zur Wiederaufarbeitung beschreiben komplexe Anlagen mit Head-End, Auflösung des Brennstoffs in Säure, Lösungsmitteltrennung, U/Pu-Separation und anschließender Herstellung von UO₂- oder MOX-Brennstoff; gleichzeitig entstehen zusätzliche Prozessströme, konditionierungsbedürftige Lösungen und hochradioaktive Reststoffe. Für eine Factorio-Mod bedeutet das: Wiederaufarbeitung sollte im Spiel kein Gratis-Upgrade sein, sondern eine optionale Spätspieltechnologie mit eigener Gefahren-, Kosten- und Infrastrukturkurve. [30]


### Factorios Kernenergiemodell und die relevante Modlandschaft

Vanilla Factorio modelliert Kernenergie als linearen Wärme-zu-Dampf-Prozess. Ein Reaktor liefert 40 MW Wärme, kann bis 1000 °C aufheizen, hat 5 GJ thermischen Puffer über sein Arbeitsfenster, verbrennt Brennstoffzellen unabhängig von der aktuellen Last und erhält 100 Prozent Zusatzleistung pro Nachbarschaftsverbindung. Wärmetauscher machen daraus rund 103 Einheiten 500-°C-Dampf pro Sekunde bei 10 MW Durchsatz; Dampfturbinen liefern 5,82 MW bei 60 Einheiten 500-°C-Dampf pro Sekunde. Das ist hervorragend lesbar, aber physikalisch eher eine „Heat Network Economy“ als ein Reaktormodell. [31]

Auch der Brennstoffkreislauf ist im Standardspiel bewusst kurz. Uranerz wird probabilistisch im Zentrifugenprozess in U-235 und U-238 zerlegt; Kovarex wandelt U-238 in einem katalytischen Rezept effektiv im Nettoverhältnis 3:1 in U-235 um; Uranbrennstoffzellen laufen 200 Sekunden und hinterlassen abgereicherte Zellen, aus denen per Wiederaufbereitung U-238 zurückgewonnen wird. Yellowcake, UF6, Tailings, Cladding, Pellets, Assemblies, chemische Aufarbeitung und echte Abfallkonditionierung fehlen vollständig. [32]

Die wichtigsten Unterschiede und Lücken zur Realität lassen sich deshalb knapp benennen: kein Primär-/Sekundärkreislauf, kein Moderatorzustand, keine Druckabhängigkeit, keine Feuchteabscheider, keine Normal- vs. Notwärmesenken, keine Nachzerfallswärme, kein Containment, keine radiologische Kontamination von Sekundärsystemen, keine unterschiedlichen Brennelementgeometrien für PWR/BWR, keine Abklingbecken/Trockenlager/Endlagerlogik und kein echter Front-End-Fuel-Cycle. Das Vanilla-Design behandelt Kerntechnik vor allem als logistisches Puzzle um Heat Pipes, Wasser- und Dampfverhältnisse. [33]

Die Modlandschaft ergänzt Teilmuster:


| Mod | Stand 2026-06 | Nuklear relevante Stärken | Hauptlücken für dein Ziel |
| --- | --- | --- | --- |
| Krastorio 2 | Version 2.0.16, kompatibel mit Factorio 0.18–2.0; Quelle auf Codeberg. [34] | Breiter Overhaul, Radioaktivität, granularere Fuel-Trade-offs, viele neue Technologien und Ressourcen. [34] | Nuklearrealismus ist nicht der dokumentierte Hauptfokus; eher Systembreite als detaillierte Reaktorphysik. Inference auf Basis der Feature-Liste. [34] |
| Space Exploration | Version 0.7.56, kompatibel bis 2.0; Quellenangabe auf dem Portal: N/A. [35] | Energiebeaming, 5000-°C-Großturbinen, Wasser-Rückgewinnung, Antimaterie; verändert den Kontext, in dem Kernenergie konkurriert. [36] | Kein dokumentierter Fokus auf realistischere Fission-Bautechnik; eher Makroenergie und Raumlogistik. [37] |
| Plutonium Energy | Version 1.8.1, kompatibel bis 2.0; Quelle auf GitHub, GitLab-Mirror vorhanden. [38] | Fortgeschrittene Wiederaufarbeitung, Pu-238/Pu-239, MOX, MOX-Reaktor, Breeder-Reaktor. [38] | Stärker isotopen- und itemspezifisch als anlagen- und sicherheitssystemisch. [38] |
| Realistic Reactors | Deprecated; Portal weist ausdrücklich auf fehlendes Space-Age-Update hin. [39] | Dynamische Leistung nach Temperatur, Steuerungssignale, ECCS, Kühltürme, Kernschmelze, Strahlenruine, Sarcophagus. [39] | Alter Codepfad; kein vollständiges Front-/Back-End; Maintenance-/Waste-Loop begrenzt. [39] |
| Nuclear Overhaul | Version 3.1.2, nur Factorio 1.1; GitHub-Source vorhanden. [40] | Yellowcake, Thorium, Zerfallsketten, LWR/PHWR/LFTR, neue Nuklide, Waste-Fokus; Kompatibilitätshinweise für K2 und SE. [40] | Veraltet für 2.0/Space Age; Waste wird teils auch als Waffen- und Itempfad genutzt, nicht nur als Entsorgungsproblem. [40] |
| NuclearCraft | Minecraft-Mod auf CurseForge; kein Factorio-Mod. [41] | Nützliche Querreferenz für Systemtiefe, Multi-Reaktor-Typen und Heat-Management. [41] | Nicht Teil des Factorio-Ökosystems; nur als Designinspiration sinnvoll. [41] |

Der wichtigste Befund aus diesem Vergleich lautet: Es gibt bereits gute Einzelbausteine für deinen Zielraum, aber keine sauber integrierte „Nuclear Total Overhaul“, die gleichzeitig Front-End, Reaktorphysik, Sicherheit, Strahlungsökonomie, Waste-Back-End, Transport und Endlager glaubwürdig zusammenführt. Genau daraus entstehen die Mod-Design-Anforderungen im nächsten Abschnitt. [42]


### Designanforderungen für eine realistischere Kernenergie-Mod

Die Mod sollte zunächst drei Leitprinzipien einhalten. Erstens Systemwahrheit vor Mikrosimulation: Simuliere Anlagenteile und Stoffströme, nicht einzelne Brennstoffpellets. Zweitens Fehlerketten statt Zufallstode: Kernschäden nur als Folge nachvollziehbarer Ketten aus Last, Kühlverlust, fehlender Notkühlung, Blackout und Containment-Versagen. Drittens räumliche Relevanz: Nuklearenergie muss Platz, Isolationszonen und Transportachsen erzeugen; sonst bleibt sie im Vergleich zu Solar oder Fusion nur eine andere Craftingliste. Diese Prinzipien sind eine Designableitung aus den realen Sicherheits- und Entsorgungssystemen sowie aus den Stärken und Schwächen der vorhandenen Mods. [43]

Das Kernstück sollte ein mehrstufiger Brennstoffkreislauf sein. Ein plausibler Front-End-Loop besteht aus Uranerzabbau, Aufbereitung zu Yellowcake, chemischer Konversion zu UF6, isotopischer Anreicherung, Dekonversion zu UO₂, Pelletierung, Hüllrohr- und Brennstabfertigung sowie Assembly-Montage. Optional kommen Thorium, Lithium/Fluoride und TRISO-Linien hinzu. Das Back-End beginnt nicht erst beim Recycling, sondern bereits beim Austrag heißer Brennelemente in Abklingbecken, geht über Trockenlager, optional Wiederaufarbeitung/MOX und endet mit verglastem HLW, ILW/LLW-Paketen und tiefengeologischer Endlagerung. Das spiegelt reale Front- und Back-End-Architekturen deutlich besser als ein reines „depleted fuel cell → centrifuge“. [44]

Das folgende Schema übersetzt diesen realen Ablauf in একটি Factorio-taugliche Produktionslogik. Die konkreten Mengen im Diagramm sind Mod-Design, nicht Realanlagenwerte. Die Realgrundlage sind Front-End-Anreicherung, Brennstofffertigung, Zwischenlagerung, optionales Reprocessing und geologische Endlagerung. [45]


|  |
| --- |

Für die Reaktormodelle sollte die Mod keinen globalen Nachbarschaftsbonus wie Vanilla verwenden. Der aktuelle Bonus belohnt Quadratmathematik, nicht Anlagendesign. Realistischer und spielmechanisch ergiebiger ist eine Kombination aus Nennleistung, Rampenzeit, thermischem Puffer, Wirkungsgrad, Mindestkühlung und Wartungsintervallen. Das Vanilla-Fusionssystem zeigt bereits, dass Factorio Nachbarschaft auch anders modellieren kann – dort beeinflusst Adjazenz die Plasmatemperatur und die Brennstoffnutzung skaliert mit Last. Ein analoger Schritt für Fission wäre daher gut mit der bestehenden Spielsprache vereinbar. [46]


### Vollständiger Implementierungsvorschlag


#### Produktionsketten und Mod-Komponenten

Die folgende Tabelle beschreibt die Kernkomponenten der vorgeschlagenen Mod. Wo Zahlen nicht aus realen Referenzen stammen, sind sie ausdrücklich als Annahme markiert.


| Komponente | Funktion | Input | Output | UI und Visuals | Performance- und MP-Hinweise |
| --- | --- | --- | --- | --- | --- |
| Uranbergwerk | Gewinnung von Uranerz; kein direkter Säureeinsatz im Bergbau, Säure kommt erst in der Aufbereitung. Design angelehnt an Nuclear Overhaul. [40] | Uranvorkommen, Strom | Uranerz | Erztextur mit Gamma-Warnsymbol; Förderoverlay für Erzgehalt | Reines Mining, unkritisch |
| Yellowcake-Anlage | Chemische Aufbereitung des Erzes | Uranerz, Schwefelsäure, Wasser | Yellowcake, Abraum, kontaminierte Prozesslösung | Nasschemie-Animation, Becken, Filterpressen | Fluide bündeln, nicht pro Tick pro Batch einzeln visualisieren |
| Fluorierungsanlage | Konversion des Konzentrats zu UF6 | Yellowcake, Fluorchemie, Strom | UF6 | Gaszylinder, Korrosionswarnung | UF6 als komprimiertes Fluid oder Fass-Item; besser wenige Fluidtypen |
| Anreicherungszentrifuge | Trennung von LEU und Depleted Tails | UF6, Strom | LEU-UF6, DU-Tails | Drehzahlmeter, Assay-Anzeige | Deterministische Rezepte, kein RNG im MP |
| Dekonversionsanlage | Rückführung zu nutzbarem Pulver | LEU-UF6 | UO₂-Pulver, HF-Nebenstrom | Pulverförderung, Chemiefässer | Aggregierte Nebenprodukte |
| Pelletpresse und Sinterofen | Brennstoffpellets herstellen | UO₂-Pulver, Strom, Gas | UO₂-Pellets | Ofenglühen, Pellet-Hopper | Unkritisch |
| Zircaloy-/Cladding-Linie | Hüllrohre fertigen | Zirkoniumlegierung, seltene Metalle | Hüllrohre | Dünnwandige Rohr-Assets | Unkritisch |
| Brennstabfertigung | Pellets in Hüllrohre, Heliumfüllung | Pellets, Hüllrohre, Helium | Brennstäbe | Langes Montagetisch-Modell | Bündelung wichtig |
| Assembly-Fabrik PWR | PWR-Brennelemente montieren | Brennstäbe, Führungsrohre, Abstandshalter | PWR-Brennelement | 17×17-artige Iconographie | Assembly als einzelnes Item statt hunderte Rod-Instanzen |
| Assembly-Fabrik BWR | BWR-Brennelemente mit Kanalbox/Wasserrohr | Brennstäbe, Kanalbox, Strukturteile | BWR-Brennelement | BWR-spezifische Channel-Box-Optik | Wie oben |
| Reaktor PWR | Erzeugt Primärwärme, speist Dampferzeuger; Boration und Pressurizer nötig | PWR-Brennelement, Primärwasser, Borsäure | Wärme, abgebranntes Brennelement | Reaktordruckbehälter + Dampferzeuger + Pressurizer | Wärmenetz chunk-lokal puffern |
| Reaktor BWR | Direkter Dampfprozess, Turbinenkreis radiologisch belastbar | BWR-Brennelement, Reaktorwasser | Nassdampf, abgebranntes Brennelement | Reaktorgebäude mit Separatoren/Suppressionspool | Wenige Zustandsvariablen: Druck, Wasserstand, Void-Faktor |
| HTR/Kugelreaktor | Hochtemperatur-Helium, robuste Trägheit, Prozesswärme | TRISO-Kugeln, Helium | Hochtemperaturgas, verbrauchte Peebles | Kugelbett-Animation, Heißgasrohre | Pebble-Batches statt Einzelkugeln |
| LFTR/MSR | Flüssigsalzreaktor mit chemischem Salt-Cycle | Brennstoffsalz, Trägersalz, Startinventar | Heißsalz, Spaltsalz-Abfall, Offgas | Glowing-Salt-Pipes, Drain-Tank | Fluids statt Items reduziert UPS |
| Dampferzeuger/Separator | Sekundärsysteme je nach Reaktortyp | Wärme oder Nassdampf | Trockendampf, Kondensat | PWR: SG-Loop; BWR: Separator/Dryer | Nutzen vorhandener Boiler-/Generator-Prototypen |
| Abklingbecken | Zwangsschritt nach Entladung; Wärme- und Kritikalitätslogik | Abgebrannte Brennelemente, Wasser, Strom | Abgekühlte Brennelemente | Wasserbecken, bläuliches Cherenkov-artiges Leuchten stilisiert | Tick-Update grob rasterbar |
| Trockenlager/Cask-Ladestation | Passive Langzeitlagerung | Abgekühlte Brennelemente, Cask, Beton/Stahl | Gelagerte Behälter | CASTOR-artige Zylinder, Dosisring | Lagerstatus diskret, nicht permanent simulieren |
| Wiederaufarbeitung | Optionales Late-Game-Recycling | Abgekühlte Brennelemente, Säure, Lösungsmittel | U/Pu-Produkte, HLW-Lösung, ILW | Hot-Cells, Glasofen | Rezeptketten bündeln |
| Verglasung und Endlagerkonditionierung | HLW konditionieren | HLW-Lösung, Glas, Kanister | HLW-Glaskokille | Glaskanister, Heißzellen | Langsame Reserve-Rezepte, geringe Ticklast |
| Endlager-Schacht | Endgültige Senke, teuer und flächenwirksam | HLW-Glaskokillen, DU-Betonpakete, Fässer | „entsorgt“ / Endlagerfortschritt | Tiefbauschacht, Salz/Ton/Kristallin-Skins | Als progress-basierter Sink statt komplexem Untergrundsimulator |
| Schutz- und Wartungssysteme | Pumpenwartung, Filtertausch, Inspektionen | Schmierstoffe, Ersatzteile, Sensorik | Anlagenverfügbarkeit | Wartungsfenster, Alarmbanner | Deterministische Countdown-Systeme |


#### Produktionsketten


| Produktionskette | Rezeptvorschlag | Bemerkung |
| --- | --- | --- |
| Front-End Uran | Annahme: 20 Uranerz + 50 Schwefelsäure + 10 Wasser → 5 Yellowcake + 3 Tailings | Erzeugt frühes Chemieproblem statt nur Zentrifuge |
| Konversion | Annahme: 5 Yellowcake + Fluorchemie → 5 UF6 | Schafft sinnvolle Fluor-Linie |
| Anreicherung | Annahme: 10 UF6 → 1 LEU-UF6 + 9 DU-Tails | Bewusst grobe Spielabstraktion statt realer Tausender-Trennarbeit |
| Dekonversion | Annahme: 1 LEU-UF6 → 1 UO₂-Pulver | Koppelung an Pelletfertigung |
| Pelletierung | Annahme: 10 UO₂-Pulver → 10 Pellets | Vorbereitung für Brennstäbe |
| Brennstab | Annahme: 10 Pellets + 1 Hüllrohr + Helium → 1 Brennstab | Hüllrohre als Materialsenke |
| PWR-Assembly | Annahme: 64 Brennstäbe + Strukturteile → 1 PWR-Brennelement | Große Chargen, geringe Inserterlast |
| BWR-Assembly | Annahme: 64 Brennstäbe + Channel Box + Strukturteile → 1 BWR-Brennelement | Etwas billiger, dafür mehr Sekundärkreiskosten |
| Wiederaufarbeitung | Annahme: 5 abgekühlte Brennelemente + Säure + Lösungsmittel → 1 Pu-Produkt + 2 U-Produkt + 1 HLW-Lösung + 1 ILW-Paket | Macht Recycling attraktiv, aber nicht gratis |
| Verglasung | Annahme: 5 HLW-Lösung + Glas → 1 HLW-Kanister | Endlagerfähige Senke |
| DU-Tails | Annahme: 10 DU-Tails → 1 DU-Paket oder 1 Abschirmbeton-Zusatz | Optionaler Nebenpfad, aber nicht zu profitabel |


#### Reaktorfamilien, Leistung und Balance

Die folgende Reaktortabelle ist komplett als Spielbalance-Annahme zu lesen. Die Leistungswerte sind nicht reale Kraftwerksdaten, sondern Vorschläge für ein modulares, Factorio-taugliches Verhältnis zwischen Kapitalaufwand, Komplexität, Stabilität und Abfall.


| Reaktortyp | Slot-/Brennstofflogik | Nennleistung elektrisch | Start- und Regelverhalten | Abfallrate | Spielrolle |
| --- | --- | --- | --- | --- | --- |
| PWR | 1 Brennelementensatz pro Kern; Offline-Wechsel nur bei Abschaltung | Annahme: 250 MW_e pro Block | Annahme: 120 s Anfahren, träge Lastfolge, stabiler Baseloader | Annahme: 1 spent assembly pro 3.600 s + wenig Betriebsabfall | Standardpfad, sicher, komplexes Wasserregime |
| BWR | Direkter Dampfpfad; niedrigerer Capex | Annahme: 280 MW_e pro Block | Annahme: 90 s Anfahren, bessere Lastfolge, empfindlicher auf Wasserstand/Druck | Annahme: 1 spent assembly pro 3.300 s + mehr kontaminiertes Kondensat/Filter | Billigerer, wartungsintensiver Alternativpfad |
| HTR/Kugelreaktor | Batch aus Pebbles; Online-Nachladung möglich | Annahme: 180 MW_e + 120 MW_th Prozesswärme | Annahme: sehr träge, hohe thermische Pufferung, robust bei Kühlverlust | Annahme: geringere Spent-Rate, dafür Graphitstaub/Module | Prozesswärme, Chemiefabriken, robuste Industrie |
| LFTR/MSR | Brennstoff als Fluid; Startinventar fissil | Annahme: 220 MW_e + 150 MW_th | Annahme: mittlere Rampenzeit, gute Teillast, keine klassische Kernschmelze aber Salz-/Drain-Tank-Notlogik | Annahme: geringe Feststoffabfälle, Offgas- und Salzaufbereitung | Spätes Endgame, hoher Chemieaufwand, effizient |
| MOX-PWR/BWR | Teilrecycling aus Wiederaufarbeitung | Annahme: +10 % Energieausbeute ggü. UOX, aber +20 % Nachwärme und Sicherheitskosten | wie Grundtyp, aber strenger | Annahme: höherer Lager- und Abschirmbedarf | Recycling-Endgame, nicht Frühspiel |
| Brutreaktor optional | Nur als Erweiterung | Annahme: 150 MW_e + Plutoniumerzeugung | träge, heikel | Annahme: hoher Komplexitätsaufschlag | Spezialpfad, nicht Standard |


#### Sicherheitsmechaniken

Ein realistisches, aber spielbares Sicherheitsmodell braucht Zustandsmaschinen statt permanenter Vollsimulation. Empfehlenswert sind fünf Kernzustände: Kalt, Anfahren, Nennlast, SCRAM/Nachwärme, Störfall. In der Realität entfernen Notkühlsysteme auch nach Abschaltung weiterhin Zerfallswärme; diese Logik sollte im Spiel zwingend bleiben, sonst wird SCRAM zu einer magischen Sofortkühlung. Für die Balance schlage ich dafür folgende Annahme vor: 6 Prozent Restwärme unmittelbar nach SCRAM, 2 Prozent nach 2 Minuten, 0,5 Prozent nach 15 Minuten, danach langsames Auslaufen. Das ist bewusst vereinfacht, aber spielmechanisch sinnvoll. Die reale Grundlage ist die Notwendigkeit langfristiger Restwärmeabfuhr in Unfall- und Shutdown-Zuständen. [47]


|  |
| --- |

Konkrete Mechaniken:


| Sicherheitsmechanik | Umsetzungsvorschlag | Spielzweck |
| --- | --- | --- |
| Notabschaltung | SCRAM-Signal über Circuit Network oder automatischen Schutz | Fördert Automatisierung statt Handarbeit |
| Kühlmittelverlust | Pipeline-/Pumpenausfälle, Kampfschaden, Stromausfall | Reaktorlayout wird verteidigungsrelevant |
| ECCS | Dedizierte Tanks, Notpumpen, passive Einspeisebehälter, RCIC-äquivalente Turbinenpumpe beim BWR | Belohnt redundante Auslegung |
| Containment | Zweite Gebäudehülle mit Integritätswert; bei Versagen Kontaminationszone | Räumliche Konsequenz statt bloßer Explosion |
| Suppressionspool/BWR-Deluge | eigener Behälter mit Temperatur- und Füllstandslimits | BWR fühlt sich anders an als PWR |
| Wasserchemie | Bor, Leitfähigkeit, Filterharze, Korrosion als Wartungsdebuffs | Langfristige Anlagenpflege |
| Wartung | Pumpenausfallrisiko, Dichtungspakete, Inspektionen, Turbinenservice | Zwingt zu Service-Logistik |
| Blackout | Dieselgenerator, Inselnetz, Dampfturbinen-Notversorgung, Akkus | Macht Stromnetz-Resilienz relevant |
| Kernschaden | Selten, aber teuer: Sperrzone, Abriss, Sarcophagus, Strahlenkontamination | Endgame-Konsequenz, nicht Zufallstrafe |


#### Forschungslinien


| Forschungsstrang | Freischaltungen | Designziel |
| --- | --- | --- |
| Uranchemie | Yellowcake, UF6, Tailings | Nuklear beginnt als Chemieproblem |
| Isotopentechnik | Anreicherung, Assay-Kontrolle, Safeguards | Schritt vom Erz zum Brennstoff |
| Brennstofffertigung | Pellets, Cladding, Assemblies | Materialtiefe |
| Wasserreaktoren | PWR, BWR, SG, Separatoren, Kondensat | Realistische Hauptpfade |
| Reaktorsicherheit | SCRAM, ECCS, Containment, Diesel | Sicherheit als eigener Techbaum |
| Brennstoff-Back-End | Abklingbecken, Casks, Dry Storage | Entsorgung wird Pflicht |
| Wiederaufarbeitung | PUREX-artige Linie, MOX | Spätspieloptimierung |
| Hochtemperaturpfade | HTR, Helium, TRISO | Alternative Wärme-Ökonomie |
| Salzchemie | LiF/BeF₂/ThF₄, Drain Tanks, LFTR | chemisch komplexes Endgame |
| Endlagertechnik | Konditionierung, Repository, Monitoring | endgültige Senke statt endloser Halde |


#### UI, Visuals, Transport und Multiplayer

Die UI sollte anlagenzentriert sein: Kernstatus, Restwärme, Kühlmittelinventar, Containment-Integrität, Dosisniveau, Wartungsfälligkeit, Abbrandfortschritt und Waste-Backlog. Für BWR sollten zusätzlich Dampfnässe, Suppressionspool-Temperatur und Turbinenkontamination sichtbar sein; für PWR Borgehalt, Druckhalterstand und SG-Reserve. Für HTR und LFTR braucht es Temperatur- und Chemieanzeigen statt klassischer Druckdynamik. Das lässt sich glaubwürdig über ein kombiniertes Anlagenfenster plus Circuit-Signale lösen. Die Inspiration dafür liefern Realistic Reactors’ Circuit-Interface und der differenzierte UI-Ansatz von Space Exploration/Informatron. [48]

Transport sollte auf zwei Ebenen stattfinden. Erstens reguläre Logistik für Yellowcake, UF6-Zylinder, Chemikalien und Hüllrohre. Zweitens spezialisierte Nukleartransporte für frische und abgebrannte Assemblies in Casks: langsame, teure, stark abgeschirmte Rail-Wagons oder spezielle Logistic Pods. Das schafft Angriffspunkte, Prioritätslogistik und räumliche Trennung von Reaktorpark, Aufarbeitung und Endlager. Deutschland nutzt in der Zwischenlagerung genau solche robusten Transport- und Lagerbehälter. [49]

Für UPS und Multiplayer ist entscheidend, nicht pro Brennstab oder pro Fluidpaket zu simulieren. Der Reaktor sollte pro Tick nur wenige deterministische Zustandsgrößen fortschreiben: Kernenergie, Restwärme, Kühlmittelinventar, Druck, Containment, Abbrand. Brennstoffwechsel, Wartung und Waste sollten als diskrete Batches passieren. Ereignisse wie Leckagen oder Pumpenausfälle dürfen niemals auf unsynchronisierte Zufallszahlen pro Client beruhen; sie müssen seed- oder eventbasiert deterministisch ausgelöst werden. Strahlenzonen sollten chunkweise statt tileweise berechnet werden. Das ist die wichtigste technische Voraussetzung dafür, dass ein solcher Mod in Megabases und Multiplayer überhaupt praktikabel bleibt. Diese Empfehlung folgt aus der großen Systembreite bestehender Overhaul-Mods und der bekannten Bedeutung deterministischer Simulation in Factorio. [50]


### Offene Fragen und Grenzen

Einige Punkte bleiben trotz der belastbaren Quellenlage bewusst als Annahmen markiert. Dazu gehören insbesondere die vorgeschlagenen MW-Werte, Brenndauern, Waste-Raten, Wartungsintervalle und Rezeptmengen; der Nutzer hat dafür keine Zielbalance vorgegeben, und ein gutes Moddesign hängt stark von gewünschter Spielgeschwindigkeit, Komplexität und Kompatibilität mit 2.0/Space Age, K2 oder SE ab.

Nicht vollständig aufgelöst habe ich außerdem die aktuellen Code-Details einzelner Mods jenseits ihrer öffentlich dokumentierten Mod-Portal-Seiten, weil nicht jede Quelle gleich gut zugänglich war. Für Krastorio 2 und Space Exploration ist die generelle Systemrolle gut belegbar; feingranulare nukleare Rezeptzahlen oder interne Balancingkonstanten habe ich deshalb absichtlich nicht als harte Tatsachen behauptet.

Wenn du aus diesem Bericht eine konkrete Spezifikation ableitest, wäre der nächste logische Schritt ein separates, tabellarisches Prototype- und Recipe-Design für Factorio 2.0 mit konkreten Lua-Prototypen, Tech-Costs und Entity-Stats. Dieser Bericht liefert dafür die Architektur, die Abgrenzung zu Realität und Vanilla sowie die plausiblen Balanceachsen.

[1] [10] https://www.grs.de/de/glossar/druckwasserreaktor-dwr

https://www.grs.de/de/glossar/druckwasserreaktor-dwr

[2] [9] [12] [18] [31] [33] [46] https://wiki.factorio.com/Nuclear_reactor

https://wiki.factorio.com/Nuclear_reactor

[3] [39] [42] [48] https://mods.factorio.com/mod/RealisticReactors

https://mods.factorio.com/mod/RealisticReactors

[4] [49] https://www.bundesumweltministerium.de/themen/nukleare-sicherheit/zwischenlagerung/zwischenlager-fuer-bestrahlte-brennelemente-und-hochradioaktive-abfaelle

https://www.bundesumweltministerium.de/themen/nukleare-sicherheit/zwischenlagerung/zwischenlager-fuer-bestrahlte-brennelemente-und-hochradioaktive-abfaelle

[5] https://www.iaea.org/topics/molten-salt-reactors

https://www.iaea.org/topics/molten-salt-reactors

[6] [7] [16] [25] https://www.nuklearesicherheit.de/wissen/funktionsweise-von-kernreaktoren/druckwasserreaktor-dwr/

https://www.nuklearesicherheit.de/wissen/funktionsweise-von-kernreaktoren/druckwasserreaktor-dwr/

[8] [17] https://www.nuklearesicherheit.de/wissen/funktionsweise-von-kernreaktoren/siedewasserreaktor-swr/

https://www.nuklearesicherheit.de/wissen/funktionsweise-von-kernreaktoren/siedewasserreaktor-swr/

[11] [14] https://www.grs.de/de/glossar/siedewasserreaktor-swr

https://www.grs.de/de/glossar/siedewasserreaktor-swr

[13] https://www.iaea.org/topics/water-cooled-reactors

https://www.iaea.org/topics/water-cooled-reactors

[15] https://wiki.factorio.com/Uranium_fuel_cell

https://wiki.factorio.com/Uranium_fuel_cell

[19] https://www.nrc.gov/reactors/power/pwrs

https://www.nrc.gov/reactors/power/pwrs

[20] https://www.nrc.gov/reactors/power/bwrs

https://www.nrc.gov/reactors/power/bwrs

[21] https://wiki.factorio.com/Heat_exchanger

https://wiki.factorio.com/Heat_exchanger

[22] https://www.nrc.gov/reading-rm/basic-ref/students/animated-pwr

https://www.nrc.gov/reading-rm/basic-ref/students/animated-pwr

[23] https://ensi.admin.ch/de/faq-und-serien/druckwasserreaktor-und-siedewasserreaktor-stark-vereinfacht/

https://ensi.admin.ch/de/faq-und-serien/druckwasserreaktor-und-siedewasserreaktor-stark-vereinfacht/

[24] https://www.mhi.com/business/products-services/energy-environment/nuclear-power-generation/pressurized-water-reactor-pwr/major-systems

https://www.mhi.com/business/products-services/energy-environment/nuclear-power-generation/pressurized-water-reactor-pwr/major-systems

[26] [43] https://www.grs.de/de/glossar/barrierenprinzip

https://www.grs.de/de/glossar/barrierenprinzip

[27] [28] [47] https://www-pub.iaea.org/MTCD/Publications/PDF/PUB1878_web.pdf

https://www-pub.iaea.org/MTCD/Publications/PDF/PUB1878_web.pdf

[29] https://www.bge.de/de/endlagersuche/

https://www.bge.de/de/endlagersuche/

[30] [44] [45] https://www.iaea.org/publications/8143/spent-fuel-reprocessing-options

https://www.iaea.org/publications/8143/spent-fuel-reprocessing-options

[32] https://wiki.factorio.com/Uranium_processing

https://wiki.factorio.com/Uranium_processing

[34] [50] https://mods.factorio.com/mod/Krastorio2

https://mods.factorio.com/mod/Krastorio2

[35] [36] [37] https://mods.factorio.com/mod/space-exploration

https://mods.factorio.com/mod/space-exploration

[38] https://mods.factorio.com/mod/PlutoniumEnergy

https://mods.factorio.com/mod/PlutoniumEnergy

[40] https://mods.factorio.com/mod/nuclear-overhaul

https://mods.factorio.com/mod/nuclear-overhaul

[41] https://www.curseforge.com/minecraft/mc-mods/nuclearcraft-mod

https://www.curseforge.com/minecraft/mc-mods/nuclearcraft-mod
