# 8BitDo Ultimate 2.4G (81HA): Bluetooth diretto con Nintendo Switch

Modifica non ufficiale che collega l'**8BitDo Ultimate 2.4G Wireless** direttamente alla Nintendo Switch via Bluetooth, **senza il dongle USB**.

> **Sperimentale, a tuo rischio.** Provata su **un solo controller e una sola Nintendo Switch 1**. Un firmware modificato può rendere inutilizzabile il controller e far decadere la garanzia. Progetto non affiliato a 8BitDo o Nintendo.

**Solo per il modello 81HA con selettore X/D e firmware ufficiale 2.04.** Non usarla su altri modelli.

## Installazione

Servono Windows, il programma ufficiale *8BitDo Firmware Updater* e un cavo USB. **Qui non c'è nessun firmware**, solo i byte modificati.

### Passo 1: installa una volta la 2.04 ufficiale

1. Spegni il controller (tieni **Home** per circa 8 secondi).
2. Tieni premuti **solo L1 + R1**, collega il cavo e rilascia dopo 2 secondi.
3. Nel programma 8BitDo scegli **Ultimate 2.4g**, poi **V2.04**, e aggiorna.

Così il file ufficiale viene scaricato, e impari anche come tornare all'originale.

Poi [scarica il progetto](https://github.com/Pizza4Free97/8bitdo-ultimate-24g-switch-bluetooth/archive/refs/heads/main.zip), **estrai tutto lo ZIP** e scegli **uno** dei due metodi.

### Passo 2: metodo manuale (serve Python 3)

1. Chiudi il programma. Nella sua cartella `updateFile` copia il file `.dat` (356.380 byte) al sicuro come `official.dat`.
2. Crea il file modificato. Se il file di partenza non è quello giusto, lo script si ferma:

   ```
   python patch.py official.dat patched.dat
   ```
3. Sostituisci il `.dat` in `updateFile` con `patched.dat`, mantenendo il nome originale.
4. Ripeti l'aggiornamento con L1 + R1 del passo 1. Il programma mostra sempre 2.04.
5. Rimetti `official.dat` in `updateFile` con il nome originale, così un eventuale ripristino installa davvero il firmware ufficiale.

### Passo 2, alternativa: installatore guidato (senza Python)

Fai doppio clic su **`install.bat`** e segui la finestra. L'aggiornamento con L1 + R1 lo ripeti tu; l'installatore controlla e salva il file ufficiale, mette al suo posto quello modificato e alla fine rimette l'originale.

Non scarica nulla, non richiede diritti di amministratore e non scrive direttamente sul controller. Windows può mostrare un avviso perché il file arriva da Internet: il codice è leggibile in [install.ps1](install.ps1). Se chiudi la finestra a metà, riaprila: per prima cosa rimette il file ufficiale.

L'installatore è più recente della modifica: la gestione dei file è stata provata su copie, non ancora con un aggiornamento completo su un controller.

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
