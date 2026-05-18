## Zadatak 1 — Provjera okruženja

U ovom zadatku sam provjerio kako Neo4j radi i na koji nacin se pristupa bazi. Neo4j koristi dva porta koja imaju razlicitu namjenu.

1. Prvi port je 7474 i koristi se za HTTP pristup. Preko njega se otvara Neo4j Browser u pregledniku na adresi http://localhost:7474. Tu sam pisao Cypher upite i pregledavao rezultate. Moguce je vidjeti podatke kao tabelu ili kao graf, sto mi je pomoglo da bolje razumijem strukturu baze.

2. Drugi port je 7687 koji koristi Bolt protokol. Taj port se koristi kada zelimo pristupiti bazi preko nekog programskog jezika kao sto su Python ili JavaScript. Bolt je brzi i efikasniji za komunikaciju izmedju aplikacije i baze i koristi se u stvarnim aplikacijama.

## Zadatak 2 — Kreiranje čvorova

U ovom zadatku sam radio sa CREATE i MERGE komandama.
1. CREATE komanda uvijek pravi novi cvor ili vezu bez obzira da li vec postoji isti takav u bazi. To znaci da ako pokrenem istu komandu vise puta dobit cu vise istih cvorova.

2. MERGE radi drugacije. Prvo pokusava pronaci da li vec postoji cvor ili veza sa tim podacima. Ako postoji, koristi taj postojeci, a ako ne postoji onda ga napravi. Zbog toga se MERGE koristi kada zelimo izbjeći duplikate.

Zakljucio sam da CREATE koristim kada sam siguran da podaci ne postoje, a MERGE kada zelim da baza ostane uredna i bez ponavljanja istih elemenata.

## Zadatak 4 — MATCH upiti

U ovom zadatku sam radio sa MATCH i OPTIONAL MATCH upitima.

1. MATCH vraca samo one rezultate gdje postoji potpuno poklapanje sa zadanim uzorkom. Ako neki cvor nema trazenu vezu ili svojstvo, on se uopste ne pojavljuje u rezultatu. To znaci da MATCH filtrira podatke i prikazuje samo one koji u potpunosti odgovaraju uslovu, slicno kao INNER JOIN u SQL-u.

2. OPTIONAL MATCH radi malo drugacije. On vraca sve rezultate iz prethodnog dijela upita, cak i ako ne postoji trazena veza. U tom slucaju, dijelovi koji nisu pronadjeni dobijaju vrijednost null. Ovo je slicno kao LEFT JOIN u SQL-u.

Na primjer, ako koristim OPTIONAL MATCH za povezivanje osoba i filmova koje su rezirale, dobit cu sve osobe, ukljucujuci i one koje nisu rezirale nijedan film. Za te osobe ce vrijednost za film biti null, a broj filmova ce biti 0.

## Zadatak 5 — Putovi i traversal

U ovom zadatku sam radio sa funkcijom shortestPath i istrazivao sta se desava kada ne postoji put izmedju dva cvora.

Ako izmedju dva cvora ne postoji nikakva veza, odnosno ako nisu povezani kroz graf, funkcija shortestPath ne moze pronaci put. U tom slucaju rezultat za put bude null, odnosno varijabla p nema vrijednost i takav red se ne prikazuje u rezultatu.

To znaci da ako nema povezanosti izmedju cvorova, ne dobijem nikakav rezultat iz upita.

## Zavrsni zadatak 

Kada bih koristio Neo4j umjesto PostgreSQL-a za glazbenu bazu podataka?

Neo4j bi bio bolji izbor od PostgreSQL-a u svim situacijama gdje su veze izmedu entiteta jednako vazne ili vaznije od samih podataka. U glazbenoj bazi, tipican primjer je sustav preporuka: ako korisnik slusa odredenog izvodaca, sustav bi trebao pronaci slicne izvodace kroz lanac SLICAN i SURADIVAO_S veza, a zatim preporuciti njihove albume. U relacijskoj bazi ovo zahtijeva rekurzivne JOIN operacije ili Common Table Expressions koje su slozene za pisanje i spore na velikim skupovima podataka.

Drugi problem koji je tesko rijesiti relacijskim pristupom je pronalazak najkraceg puta izmedu dva izvodaca, npr. kako su povezani Radiohead i Kendrick Lamar kroz suradnje. Neo4j to rjesava jednom linijom Cyphera (shortestPath), dok bi PostgreSQL zahtijevao rekurzivni CTE s eksplicitnim pracenjem posjecenih cvorova, sto je i kompleksno i neefikasno kada se dubina povecava.

Graf pristup je takoder prirodniji za otkrivanje klastera, npr. izvodaci koji dijele zanr i suradnike, te za analizu centralnosti, odnosno koji izvodac je "cvoriste" scene s najvise suradnji. Ove analize SQL moze obaviti, ali uz puno vecu kompleksnost upita i losije performanse jer relacijska baza veze simulira kroz JOIN-ove, dok ih Neo4j pohranjuje direktno kao veze izmedu cvorova. Ukratko, kada model podataka prirodno izgleda kao mreza, Neo4j je puno bolji izbor.