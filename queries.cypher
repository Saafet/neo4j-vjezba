Zadatak 2

// Dva nova čvora Osoba
CREATE (o6:Osoba {ime: 'Quentin Tarantino', dob: 61})
CREATE (o7:Osoba {ime: 'Natalie Portman', dob: 43})

// Jedan novi čvor Grad
CREATE (g4:Grad {naziv: 'New York'})

Provjera:
MATCH (n) RETURN count(n)

Zadatak 3 

// GLUMIO_U veze za oba nova čvora Osoba
MATCH (o:Osoba {ime: 'Quentin Tarantino'}), (f:Film {naslov: 'Pulp Fiction'})
CREATE (o)-[:GLUMIO_U]->(f)

MATCH (o:Osoba {ime: 'Natalie Portman'}), (f:Film {naslov: 'Inception'})
CREATE (o)-[:GLUMIO_U]->(f)

Provjera:
MATCH ()-[r]->() RETURN type(r) AS tip, count(*) AS broj ORDER BY broj DESC

Zadatak 4

// Filmovi žanra 'triler' sortirani po godini uzlazno
MATCH (f:Film)
WHERE f.zanr = 'triler'
RETURN f.naslov, f.godina, f.ocjena
ORDER BY f.godina ASC

// Ime redatelja i grad u kojem živi
MATCH (o:Osoba)-[:REZIRAO]->(f:Film)
MATCH (o)-[:ZIVI_U]->(g:Grad)
RETURN DISTINCT o.ime AS redatelj, g.naziv AS grad

// Filmovi snimljeni između 2008. i 2015.
MATCH (f:Film)
WHERE f.godina >= 2008 AND f.godina <= 2015
RETURN f.naslov, f.godina, f.ocjena
ORDER BY f.godina ASC

// Redatelji koji su snimili više od jednog filma
MATCH (o:Osoba)-[:REZIRAO]->(f:Film)
WITH o.ime AS redatelj, count(f) AS broj_filmova, collect(f.naslov) AS filmovi
WHERE broj_filmova > 1
RETURN redatelj, broj_filmova, filmovi
ORDER BY broj_filmova DESC

Zadatak 5

// Najkraći put između DiCaprija i Bong Joon-hoa
MATCH p = shortestPath(
  (a:Osoba {ime: 'Leonardo DiCaprio'})
  -[*]-
  (b:Osoba {ime: 'Bong Joon-ho'})
)
RETURN p, length(p) AS duljina_puta

// Svi čvorovi u najviše 2 veze od Londona
MATCH (g:Grad {naziv: 'London'})-[*1..2]-(n)
RETURN DISTINCT labels(n) AS tip, n.naziv AS naziv, n.ime AS ime

// Jesu li Coppola i DiCaprio povezani u najviše 4 koraka
MATCH p = shortestPath(
  (a:Osoba {ime: 'Francis Ford Coppola'})
  -[*..4]-
  (b:Osoba {ime: 'Leonardo DiCaprio'})
)
RETURN p, length(p) AS duljina_puta

Zadatak 6

// Ukupan broj filmova i prosječna ocjena (bez grupiranja)
MATCH (f:Film)
RETURN count(f) AS ukupno_filmova, round(avg(f.ocjena) * 10) / 10 AS prosjecna_ocjena

// Broj filmova po žanru i maksimalna ocjena
MATCH (f:Film)
WITH f.zanr AS zanr, count(f) AS broj_filmova, max(f.ocjena) AS max_ocjena
RETURN zanr, broj_filmova, max_ocjena
ORDER BY broj_filmova DESC

// Osoba koja živi u gradu s najviše osoba
MATCH (o:Osoba)-[:ZIVI_U]->(g:Grad)
WITH g, count(o) AS broj_osoba, collect(o.ime) AS osobe
ORDER BY broj_osoba DESC
LIMIT 1
RETURN g.naziv AS grad, broj_osoba, osobe

// Lista glumaca za svaki film
MATCH (o:Osoba)-[:GLUMIO_U]->(f:Film)
WITH f.naslov AS film, collect(o.ime) AS glumci
RETURN film, glumci
ORDER BY film

Zadatak 7

// Kreiranje RANGE indeksa za pretragu filmova po ocjeni:
CREATE INDEX film_ocjena FOR (f:Film) ON (f.ocjena)
CREATE INDEX film_naslov FOR (f:Film) ON (f.naslov)
CREATE INDEX osoba_ime FOR (o:Osoba) ON (o.ime)

// Kreiranje UNIQUENESS constraint-a — osigurava jedinstvenost naslova:
CREATE CONSTRAINT film_naslov_unique
FOR (f:Film) REQUIRE f.naslov IS UNIQUE

// Kreiranje NOT NULL constraint-a — naslov filma mora uvijek postojati:
CREATE CONSTRAINT film_naslov_nn
FOR (f:Film) REQUIRE f.naslov IS NOT NULL

// Provjera svih indeksa i constraint-a u bazi:
SHOW INDEXES
SHOW CONSTRAINTS

Zavrsni zadatak 

// Kreiranje čvorova Izvodac
CREATE (i1:Izvodac {ime: 'Radiohead', drzava: 'UK', godina_osnivanja: 1985})
CREATE (i2:Izvodac {ime: 'Kendrick Lamar', drzava: 'USA', godina_osnivanja: 2003})
CREATE (i3:Izvodac {ime: 'Daft Punk', drzava: 'Francuska', godina_osnivanja: 1993})
CREATE (i4:Izvodac {ime: 'Arctic Monkeys', drzava: 'UK', godina_osnivanja: 2002})
CREATE (i5:Izvodac {ime: 'Kanye West', drzava: 'USA', godina_osnivanja: 1996})
CREATE (i6:Izvodac {ime: 'Massive Attack', drzava: 'UK', godina_osnivanja: 1988})

// Kreiranje čvorova Album
CREATE (a1:Album {naziv: 'OK Computer', godina: 1997, ocjena: 9.1})
CREATE (a2:Album {naziv: 'Kid A', godina: 2000, ocjena: 9.3})
CREATE (a3:Album {naziv: 'To Pimp a Butterfly', godina: 2015, ocjena: 9.2})
CREATE (a4:Album {naziv: 'DAMN.', godina: 2017, ocjena: 8.9})
CREATE (a5:Album {naziv: 'Random Access Memories', godina: 2013, ocjena: 8.7})
CREATE (a6:Album {naziv: 'Discovery', godina: 2001, ocjena: 8.5})
CREATE (a7:Album {naziv: 'AM', godina: 2013, ocjena: 8.6})
CREATE (a8:Album {naziv: 'Whatever People Say I Am', godina: 2006, ocjena: 8.2})
CREATE (a9:Album {naziv: 'My Beautiful Dark Twisted Fantasy', godina: 2010, ocjena: 9.0})
CREATE (a10:Album {naziv: 'Mezzanine', godina: 1998, ocjena: 8.8})

// Kreiranje čvorova Zanr
CREATE (z1:Zanr {naziv: 'Rock'})
CREATE (z2:Zanr {naziv: 'Hip-Hop'})
CREATE (z3:Zanr {naziv: 'Electronic'})
CREATE (z4:Zanr {naziv: 'Pop'})

// Veze OBJAVIO
MATCH (i:Izvodac {ime: 'Radiohead'}), (a:Album {naziv: 'OK Computer'})
CREATE (i)-[:OBJAVIO]->(a)
MATCH (i:Izvodac {ime: 'Radiohead'}), (a:Album {naziv: 'Kid A'})
CREATE (i)-[:OBJAVIO]->(a)
MATCH (i:Izvodac {ime: 'Kendrick Lamar'}), (a:Album {naziv: 'To Pimp a Butterfly'})
CREATE (i)-[:OBJAVIO]->(a)
MATCH (i:Izvodac {ime: 'Kendrick Lamar'}), (a:Album {naziv: 'DAMN.'})
CREATE (i)-[:OBJAVIO]->(a)
MATCH (i:Izvodac {ime: 'Daft Punk'}), (a:Album {naziv: 'Random Access Memories'})
CREATE (i)-[:OBJAVIO]->(a)
MATCH (i:Izvodac {ime: 'Daft Punk'}), (a:Album {naziv: 'Discovery'})
CREATE (i)-[:OBJAVIO]->(a)
MATCH (i:Izvodac {ime: 'Arctic Monkeys'}), (a:Album {naziv: 'AM'})
CREATE (i)-[:OBJAVIO]->(a)
MATCH (i:Izvodac {ime: 'Arctic Monkeys'}), (a:Album {naziv: 'Whatever People Say I Am'})
CREATE (i)-[:OBJAVIO]->(a)
MATCH (i:Izvodac {ime: 'Kanye West'}), (a:Album {naziv: 'My Beautiful Dark Twisted Fantasy'})
CREATE (i)-[:OBJAVIO]->(a)
MATCH (i:Izvodac {ime: 'Massive Attack'}), (a:Album {naziv: 'Mezzanine'})
CREATE (i)-[:OBJAVIO]->(a)

// Veze PRIPADA_ZANRU
MATCH (a:Album {naziv: 'OK Computer'}), (z:Zanr {naziv: 'Rock'})
CREATE (a)-[:PRIPADA_ZANRU]->(z)
MATCH (a:Album {naziv: 'Kid A'}), (z:Zanr {naziv: 'Electronic'})
CREATE (a)-[:PRIPADA_ZANRU]->(z)
MATCH (a:Album {naziv: 'To Pimp a Butterfly'}), (z:Zanr {naziv: 'Hip-Hop'})
CREATE (a)-[:PRIPADA_ZANRU]->(z)
MATCH (a:Album {naziv: 'DAMN.'}), (z:Zanr {naziv: 'Hip-Hop'})
CREATE (a)-[:PRIPADA_ZANRU]->(z)
MATCH (a:Album {naziv: 'Random Access Memories'}), (z:Zanr {naziv: 'Electronic'})
CREATE (a)-[:PRIPADA_ZANRU]->(z)
MATCH (a:Album {naziv: 'Discovery'}), (z:Zanr {naziv: 'Electronic'})
CREATE (a)-[:PRIPADA_ZANRU]->(z)
MATCH (a:Album {naziv: 'AM'}), (z:Zanr {naziv: 'Rock'})
CREATE (a)-[:PRIPADA_ZANRU]->(z)
MATCH (a:Album {naziv: 'Whatever People Say I Am'}), (z:Zanr {naziv: 'Rock'})
CREATE (a)-[:PRIPADA_ZANRU]->(z)
MATCH (a:Album {naziv: 'My Beautiful Dark Twisted Fantasy'}), (z:Zanr {naziv: 'Hip-Hop'})
CREATE (a)-[:PRIPADA_ZANRU]->(z)
MATCH (a:Album {naziv: 'Mezzanine'}), (z:Zanr {naziv: 'Electronic'})
CREATE (a)-[:PRIPADA_ZANRU]->(z)

// Veze SLICAN
MATCH (a:Izvodac {ime: 'Radiohead'}), (b:Izvodac {ime: 'Massive Attack'})
CREATE (a)-[:SLICAN]->(b)
MATCH (a:Izvodac {ime: 'Kendrick Lamar'}), (b:Izvodac {ime: 'Kanye West'})
CREATE (a)-[:SLICAN]->(b)
MATCH (a:Izvodac {ime: 'Daft Punk'}), (b:Izvodac {ime: 'Massive Attack'})
CREATE (a)-[:SLICAN]->(b)
MATCH (a:Izvodac {ime: 'Arctic Monkeys'}), (b:Izvodac {ime: 'Radiohead'})
CREATE (a)-[:SLICAN]->(b)

// Veze SURADIVAO_S
MATCH (a:Izvodac {ime: 'Daft Punk'}), (b:Izvodac {ime: 'Kanye West'})
CREATE (a)-[:SURADIVAO_S]->(b)
MATCH (a:Izvodac {ime: 'Kendrick Lamar'}), (b:Izvodac {ime: 'Kanye West'})
CREATE (a)-[:SURADIVAO_S]->(b)

// Albumi određenog izvođača sortirani po godini
MATCH (i:Izvodac {ime: 'Radiohead'})-[:OBJAVIO]->(a:Album)
RETURN a.naziv AS album, a.godina AS godina, a.ocjena AS ocjena
ORDER BY a.godina ASC

// Albumi s ocjenom > 8.0
MATCH (i:Izvodac)-[:OBJAVIO]->(a:Album)
WHERE a.ocjena > 8.0
RETURN i.ime AS izvodac, a.naziv AS album, a.ocjena AS ocjena
ORDER BY a.ocjena DESC

// OPTIONAL MATCH izvođači s brojem albuma
MATCH (i:Izvodac)
OPTIONAL MATCH (i)-[:OBJAVIO]->(a:Album)
RETURN i.ime AS izvodac, count(a) AS broj_albuma
ORDER BY broj_albuma DESC

// shortestPath između dva izvođača
MATCH p = shortestPath(
  (a:Izvodac {ime: 'Radiohead'})
  -[:SLICAN|SURADIVAO_S*..10]-
  (b:Izvodac {ime: 'Kendrick Lamar'})
)
RETURN p, length(p) AS duljina_puta

// Broj albuma i prosječna ocjena po žanru (samo > 7.5)
MATCH (a:Album)-[:PRIPADA_ZANRU]->(z:Zanr)
WITH z.naziv AS zanr, count(a) AS broj_albuma, avg(a.ocjena) AS prosjecna_ocjena
WHERE prosjecna_ocjena > 7.5
RETURN zanr, broj_albuma, round(prosjecna_ocjena * 10) / 10 AS ocjena
ORDER BY prosjecna_ocjena DESC

// Constraint i index
CREATE CONSTRAINT izvodac_ime_unique
FOR (i:Izvodac) REQUIRE i.ime IS UNIQUE

CREATE INDEX album_ocjena FOR (a:Album) ON (a.ocjena)