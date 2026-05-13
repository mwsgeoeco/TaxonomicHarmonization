### Übung 6
### Datum: 13.05.2026 
### Inhalt: Taxonomic harmonization




############# Verknüpfung von Artdaten mit Traits 

# Arbeitsverzeichnis auswählen und Daten einlesen
pflanzen <- read.csv("Arten.csv") # Rohdaten

# hier die mit OpenRefine überarbeitete Tabelle der Zeigerwerte aus https://www.ulmer.de/usd-1556187/vegetation-mitteleuropas-mit-den-alpen-.html
zeiger <- read.delim2("ellenberg-vascularplants.tsv") 

# beide Tabelle verknüpfen
pflanzen_mit_zeiger <- merge(pflanzen, zeiger, by.x="Art", by.y="Name", all.x = T)

# Wie viele konnten nicht verknüpft werden?
print(paste("Es konnten", table(is.na(pflanzen_mit_zeiger$L))[2], "Arten nicht verknüpft werden"))



############# Verknüpfung von Artdaten mit Traits mit den Taxonomisch überarbeiteten Daten

# Arbeitsverzeichnis auswählen und Daten einlesen, in der die aktuellen Artnamen stehen
pflanzen_matched <- read.delim2("Arten_matched.tsv")

# hier die mit OpenRefine überarbeitete Tabelle der Zeigerwerte aus https://www.ulmer.de/usd-1556187/vegetation-mitteleuropas-mit-den-alpen-.html einlesen, in der die aktuellen Artnamen stehen
zeiger_matched <- read.delim2("ellenberg-vascularplants_matched.tsv")

# beide Tabelle verknüpfen
pflanzen_mit_zeiger_matched <- merge(pflanzen_matched, zeiger_matched, by.x="CurrentName", by.y="CurrentName", all.x = T)

# Wie viele konnten nicht verknüpft werden?
print(paste("Es konnten", table(is.na(pflanzen_mit_zeiger_matched$L))[2], "Arten nicht verknüpft werden"))
