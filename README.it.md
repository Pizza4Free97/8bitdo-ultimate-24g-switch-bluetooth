# 8BitDo Ultimate 2.4G (81HA): Bluetooth diretto con Nintendo Switch

Modifica non ufficiale che collega l'**8BitDo Ultimate 2.4G Wireless** direttamente alla Nintendo Switch via Bluetooth, **senza il dongle USB**.

> **Sperimentale, a tuo rischio.** Provata su **un solo controller e una sola Nintendo Switch 1**. Un firmware modificato può rendere inutilizzabile il controller e far decadere la garanzia. Progetto non affiliato a 8BitDo o Nintendo.

**Solo per il modello 81HA con selettore X/D e firmware ufficiale 2.04.** Non usarla su altri modelli.

## Installazione

1. Con il programma ufficiale 8BitDo per Windows installa una volta la 2.04 originale e impara la procedura di recupero qui sotto.
2. Nella cartella `updateFile` del programma trovi il `.dat` scaricato (356.380 byte). Copialo al sicuro come `official.dat`.
3. Crea il file modificato (serve Python 3): `python patch.py official.dat patched.dat`. Se il file di partenza non è quello giusto, lo script si ferma.
4. Chiudi il programma e sostituisci il `.dat` in `updateFile` con `patched.dat`, mantenendo il nome originale.
5. Spegni il controller (**Home** per circa 8 secondi). Tieni premuti **solo L1 + R1**, collega il cavo e rilascia dopo 2 secondi.
6. Nel programma scegli **Ultimate 2.4g**, poi **V2.04**, e aggiorna.
7. Rimetti `official.dat` in `updateFile` con lo stesso nome.

## Uso

1. Selettore su **D**: tieni **Profile** per circa 5 secondi, fino a **una** vibrazione (due vibrazioni = 2.4G).
2. Selettore su **X**.
3. Sulla Switch apri *Controller > Cambia impugnatura/ordine* e tieni la **stella** per circa 3 secondi. Non tenerla premuta mentre giochi.

Per tornare al dongle: selettore su **D**, **Profile** per circa 5 secondi, fino a due vibrazioni.

## Recupero

Controller spento, **solo L1 + R1** premuti, collega il cavo, rilascia dopo 2 secondi e installa la 2.04 ufficiale. Se non viene riconosciuto, prova un'altra porta USB. Non è stato provato il recupero da un controller bloccato da acceso.

## Stato

**Funzionano:** abbinamento, collegamento stabile, riconnessione automatica dopo la sospensione della console, tasti (A/B e X/Y disposti come con il dongle).

**Non ancora verificati:** sessioni molto lunghe, risveglio della console, vibrazione, sensori di movimento, Switch 2.
