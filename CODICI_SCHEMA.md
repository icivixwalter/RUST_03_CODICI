# Catalogo dei codici - schema

Stato: **proposta** (2026-12-12), vedi `../PIANO_PROGETTO_RUST.md`, sezione 4.

Fonte in git: `CODICI.csv` (separatore `;`, UTF-8). Il database `03_CODICI.mdb` è una vista di lavoro: a ogni modifica si riesporta il csv. I `.mdb` non vanno in git.

## Regole dei codici
- Macro: livello a 2 cifre (`04`) più codice di 3 o 4 lettere (`CASA`); ai livelli di servizio 96-99 il nome ha da 3 a 6 lettere (`LIB`). Micro, anche annidati: 3 o 4 lettere (`AUTO`, `IMU`). Regola in `97_REGOLE\NOMI.md`.
- Il codice è **unico dentro il macroprogetto**, a qualsiasi profondità: l'identità completa è (`Livello`, `Codice`). `DF01` può esistere in più macro.
- Codici di tipo: `DFnn` definizioni, `TBnn` archivi, `UTnn` utilità (2 lettere + 2 cifre, numerati per macro). Le definizioni usate da più macro salgono al livello `02`.
- Cartella: `NN_CODICE`, con il `NN` del macro ripetuto per ogni micro annidato.
- Crate: `macro_micro[_sotto]` minuscolo. Database Access: `<CODICE>_<NOME>.mdb`.
- Oggetti Access: `P<NN>_<MICR>_TB<NN>_<NOME>` per le tabelle, `P<NN>_<MICR>_TB<NN>_<TIPO>_<NN>_<NOME>` per gli oggetti di servizio. Massimo 64 caratteri.
- Tipi ammessi: `QrySlc QryUpd QryIns QryDlt Frm Rpt Mdl Cls Srv`.
- Vietati nei nomi: spazi, accenti, `- . ! [ ]`, separatori decorativi (`}---@`, `{@@}`), date e `_OLD`.

## Tabelle
Tutte hanno `ID` (chiave primaria, contatore) e `ATTIVO` (Sì/No), `DATA_INS`, `DATA_MOD`, `NOTE` (memo).

### CODICI
| Campo | Tipo | Note |
|---|---|---|
| `NomeCartella` | Testo 20 | nome della cartella secondo le regole (`04_CASA`, `04_AUTO`), ricavato da `Cartella`; **indice unico**; chiave dell'albero |
| `CartellaPadre` | Testo 20 | `NomeCartella` del padre (`04_CASA` per `04_AUTO`); vuoto per i macro; **relazione** `FK_CODICI_PADRE` verso `NomeCartella` |
| `Codice` | Testo 4 | 3 o 4 caratteri; con `Livello` forma l'**indice unico** (`Livello`, `Codice`) |
| `Livello` | Testo 2 | `01`..`99` |
| `IdPadre` | Testo 4 | `Codice` del padre; vuoto per i macro (relazione con se stessa) |
| `Profondita` | Byte | 1 macro, 2 micro, 3 sotto-micro, 4 sotto-sotto-micro |
| `NomeEsteso` | Testo 100 | |
| `Cartella` | Testo 255 | relativa alla radice, con `\` |
| `Crate` | Testo 64 | unico in tutto il workspace (`cond_df01`, `lott_df01`) |
| `DatabaseAccess` | Testo 100 | vuoto se non c'è un `.mdb`; schema `<NN>_<MICR>_<NOME>.mdb`; il file sta nella cartella `MDB` del micro (`97_REGOLE\ACCESS.md`) |
| `Stato` | Testo 20 | `ATTIVO`, `PROPOSTO`, `DA_COSTRUIRE`, `DISMESSO` |

**Albero master-detail (2026-12-13, richiesta dell'utente):** il sottofoglio dati di `CODICI` è `CODICI` stessa (`CartellaPadre` → `NomeCartella`): ogni riga si apre con il `+` sui suoi figli. La query **`PROGETTI`** mostra solo i macro (`CartellaPadre` vuoto) con lo stesso sottofoglio: `04_CASA` → `04_AUTO` → `04_ASSI`. `NomeCartella` e `CartellaPadre` non stanno nel csv: si ricavano dalla colonna `Cartella` a ogni creazione (`BAT\CREA_CATALOGO_MDB.ps1`, che controlla anche che ogni padre esista).

### TABELLE (la tabella madre di ogni micro)
| Campo | Tipo | Note |
|---|---|---|
| `Livello` | Testo 2 | livello del macro proprietario |
| `Codice` | Testo 4 | proprietario (da `CODICI`) |
| `NumTab` | Byte | `1` per `TB01` |
| `NomeCompleto` | Testo 64 | `P04_AUTO_TB01_ARCHIVIO` |
| `Madre` | Sì/No | una sola `Madre` per micro |

Indice unico su (`Livello`, `Codice`, `NumTab`) e su `NomeCompleto`.

### COLLEGAMENTI
| Campo | Tipo | Note |
|---|---|---|
| `LivelloUsa` | Testo 2 | livello del micro che usa la tabella |
| `CodiceUsa` | Testo 4 | micro che usa la tabella |
| `Tabella` | Testo 64 | `NomeCompleto` di una riga di `TABELLE` |
| `Proprietario` | Testo 4 | ricavato da `TABELLE`, non si scrive a mano |

Indice unico su (`LivelloUsa`, `CodiceUsa`, `Tabella`). Un collegamento tra macro diversi è ammesso solo verso il livello `02`. `CodiceUsa` e proprietario non possono creare cicli (regola R2).

### OGGETTI (riempita dallo scanner)
| Campo | Tipo | Note |
|---|---|---|
| `NomeCompleto` | Testo 64 | **indice unico** |
| `Livello` | Testo 2 | macro proprietario |
| `Codice` | Testo 4 | micro proprietario |
| `NumTab` | Byte | tabella di origine |
| `Tipo` | Testo 10 | tipi dei nomi (`QrySlc`...`Srv`) e, solo per lo scanner, `Tbl`, `Lnk`, `Mcr` (vedi `97_REGOLE\ACCESS.md`) |
| `DatabaseAccess` | Testo 100 | dove si trova l'oggetto |
| `Conforme` | Sì/No | passa il controllo dei nomi |
| `Motivo` | Testo 255 | perché non è conforme |

### MENU_VOCI (ispirata a TB40)
| Campo | Tipo | Note |
|---|---|---|
| `Livello` | Testo 2 | |
| `Codice` | Testo 4 | macro o micro a cui appartiene il menu |
| `Numero` | Byte | ordine della voce (nel `TB40` erano `SottoForm_01..12`) |
| `Voce` | Testo 100 | testo mostrato |
| `Destinazione` | Testo 64 | oggetto o servizio da aprire (`NomeCompleto` di `OGGETTI`, oppure `Srv`) |
| `Visibile` | Sì/No | |

Indice unico su (`Livello`, `Codice`, `Numero`). Le modifiche si fanno in una transazione, non su tabelle `_TMP`.

## Controlli (collaudo)
1. `CODICI`: (livello, codice) unico, numero `DFnn`/`TBnn` unico nel macro, padre esistente, profondità coerente, cartella e crate esistenti.
2. `TABELLE`: una sola madre per micro, nome conforme allo schema.
3. `COLLEGAMENTI`: il proprietario esiste, nessun ciclo.
4. `OGGETTI`: nome conforme, `Codice` presente in `CODICI`, tabella collegata o propria.
5. Scanner: gli oggetti Access si leggono con **DAO** (`MSysObjects` non è leggibile via ODBC).
