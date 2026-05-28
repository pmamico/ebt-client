# CHANGELOG

Ez a fajl a `doc/EBT_Kliens.14.docx` dokumentum git torteneten alapul. A `.docx` allomany egyes commitallapotait szovegge alakitva hasonlitottam ossze, es az alabbi osszefoglalas azt irja le, hogy az adott dokumentumverzio miben valtozott az elozohoz kepest.

## 1.0.0

Commit: `4779bc4`

Alapallapot. A dokumentum ebben a commitban tartalmazza az uj EBT kliens teljes leirasat, az ECC tanusitvanyok kezelesere vonatkozo alapinformaciokkal, valamint a kiindulo konfiguracios, uzemeltetesi es hibakeresesi fejezetekkel.

## 1.0.1

Commit: `0135632`

Valtozasok az `1.0.0` verziohoz kepest:

- A naplozasi leiras `log4j.properties` helyett `logback.xml` hasznalatra lett atvezetve.
- Megjelent a `PROXY_SCHEME` beallitas a proxy konfiguracio reszben es a mintakonfiguraciokban.
- A dokumentum kulon kiemeli, hogy javitva lett a proxy nelkuli mukodes, illetve proxy hasznalatakor meg kell adni, hogy `http` vagy `https` proxyrol van-e szo.
- A trace es hibakeresesi fejezetek az uj logfajlokra es logger-nevekre lettek atigazitva, peldaul `ebt-client.log`, `error.log`, `webservice.log`.
- Frissultek a hivatkozott interfesz-specifikacio verzioi.
- A dokumentum vegere bekerult egy uj, kifejezetten `v1.0.1`-hez tartozo valtozasnaplo-bejegyzes.

## 1.0.2

Commit: `2d0dbd9`

Valtozasok az `1.0.1` verziohoz kepest:

- A `doc/EBT_Kliens.14.docx` tartalma ebben a commitban nem valtozott, a dokumentum szovegesen azonos az `1.0.1` allapottal.
- A kesobbi dokumentumverzioban utolag megjelenik egy `v1.0.2` bejegyzes, amely szerint az idobelyegkeresnel a felhasznalonev/jelszo alapu authentikacio ismet mukodik.

## 1.0.3

Commit: `e4c44f5`

Valtozasok az `1.0.2` verziohoz kepest:

- A dokumentumtortenetbe bekerult a `2024.02.26. (14, v1.0.3)` bejegyzes.
- Uj konfiguracios alfejezet jelent meg az ugyfeli alairo komponens valasztasarol.
- Dokumentalva lett az `EBT_ASIC_SIGNER_TYPE` beallitas.
- A leiras ket alairo mod kozott kulonboztet meg: `EBT_DETACHED` es `DSS_BUILT_IN`.
- Kulon kiemelesre kerult a nagy meretu uzenetek kezelesenek tamogatasa, es hogy ehhez melyik alairo komponens javasolt.
- Ugyanebben a verzioban utolag rogzitettek a `v1.0.2` valtozasat is: az idobelyeges authentikacio helyreallitasat.

## 1.0.4

Commit: `fe2a175`

Valtozasok az `1.0.3` verziohoz kepest:

- A dokumentumtortenetbe bekerult a `2024.06.12. (14, v1.0.4)` bejegyzes.
- Uj konfiguracios beallitasok jelentek meg: `FILE_DELETE_NUM_RETRIES` es `FILE_DELETE_SECONDS_BETWEEN_RETRIES`.
- A dokumentum leirja, hogy ezek az ideiglenes allomanyok torlesenek ujraprobalasi logikajat szabalyzzak, peldaul viruskereso miatti fajlzarlas eseten.
- A verziohoz tartozo valtozaslista uj mukodesbeli javitasokat is rogzit: kulso alairo szoftverhez kapcsolodo javitas, alkalmazasverzio naplozasa indulasnal, Base64 EOF marker helyes kuldese, valamint szigorubb alairas-ellenorzes.

## 1.0.5

Commit: `9331955`

Valtozasok az `1.0.4` verziohoz kepest:

- A dokumentumtortenetbe bekerult a `2025.07.01. (14, v1.0.5)` bejegyzes.
- Uj konfiguracios tulajdonsag jelent meg: `EBT_SIGN_ENCRYPT_TEST_XML`.
- A dokumentum pontositja, hogy ez az alairasi es titkositasi tesztekhez hasznalt XML allomanyt adja meg.
- Rogzitesre kerult, hogy a titkositashoz hasznalhato tanusitvanyoknal a `KeyAgreement` kulcshasznalatot tartalmazo tanusitvany is elfogadhato.

## 1.0.6

Commit: `cda1141`

Valtozasok az `1.0.5` verziohoz kepest:

- A dokumentumtortenetbe bekerult a `2026.04.01. (14, v1.0.6)` bejegyzes.
- A dokumentum frissult a DSS `v5.13.1` verziora valo atallassal kapcsolatban.
- Kifejezetten leirja, hogy ez a 6-os verzioju bizalmi lista formatum tamogatasa miatt szukseges.
- Pontositas kerult be arrol, hogy az EBT kliens a `v5` es `v6` formatumu bizalmi listakat is kezelni tudja, es a frissitest egy hatarido elott telepiteni kell.
- Bekerult ket kulso hivatkozas a TLv6 atallassal kapcsolatos tajekoztatokhoz.
- Uj javitaskent dokumentalja, hogy a tanusitvanykiado AIA letolteseknel a kliens a bekonfiguralt proxy-t is figyelembe veszi, a CRL es OCSP eleresekhez hasonloan.
