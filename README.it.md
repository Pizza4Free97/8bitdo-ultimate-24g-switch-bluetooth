# 8BitDo Ultimate 2.4G su Nintendo Switch: collegarlo in Bluetooth senza dongle

L'**8BitDo Ultimate 2.4G Wireless** (modello **81HA**) è venduto per PC e, così com'è, non si abbina alla Nintendo Switch in Bluetooth. Questa modifica non ufficiale del firmware aggiunge la funzione: il controller si collega **direttamente alla Switch, senza dongle USB**, e continua a funzionare sul PC con il suo dongle.

🇬🇧 [English instructions](README.md)

**Ti basta usarlo sulla Switch, anche con il dongle?** Forse questa modifica non ti serve: vedi [Usarlo sulla Switch con il dongle](#usarlo-sulla-switch-con-il-dongle-senza-modifiche).

> **Sperimentale, a tuo rischio.** Provata su **un solo controller e una sola Nintendo Switch 1**. Un firmware modificato può rendere inutilizzabile il controller e far decadere la garanzia. Progetto non affiliato a 8BitDo o Nintendo.

## Quale controller hai? Guarda prima il selettore

8BitDo ha venduto due controller quasi identici, che vengono spesso confusi. **Guarda il selettore della modalità:**

| Posizioni del selettore | Il tuo controller | Nintendo Switch con firmware originale | Questa modifica |
|---|---|---|---|
| **X / D** | **Ultimate 2.4G** (versione PC) | solo con il suo dongle, [vedi sotto](#usarlo-sulla-switch-con-il-dongle-senza-modifiche) | **Sì, è fatta per questo** |
| **Bluetooth / 2.4G** | **Ultimate Bluetooth** (versione Switch) | si abbina già in Bluetooth | **No, non installarla** |

Il punto che confonde: anche l'**Ultimate Bluetooth** ha "2.4G" sul selettore, perché può usare anche un dongle. Questo non lo rende l'"Ultimate 2.4G". Sul vero Ultimate 2.4G il selettore riporta **X** e **D**, cioè due modalità per PC (XInput e DInput), non due tipi di collegamento.

Se hai il selettore **Bluetooth / 2.4G** non ti serve nessuna modifica: mettilo su Bluetooth e tieni premuto il pulsante di abbinamento per circa 3 secondi, come nel [manuale ufficiale](https://manual.8bitdo.com/ultimate-bluetooth-controller/ultimate-switch-bluetooth.html). Le FAQ 8BitDo chiamano quella posizione "S".

Fonti: FAQ 8BitDo per [Ultimate 2.4G](https://support.8bitdo.com/faq/ultimate-2-4g-controller.html) e [Ultimate Bluetooth](https://support.8bitdo.com/faq/ultimate-bluetooth-controller.html).

## Compatibilità

| | |
|---|---|
| Controller | Ultimate 2.4G Wireless, modello **81HA**, con selettore **X/D** |
| Firmware di partenza | solo **2.04** ufficiale (controllato con SHA-256) |
| Console | provato su Switch 1; Switch 2 non provata |

**Non usarla** su Ultimate Bluetooth, Ultimate 2C, Ultimate C, 3-mode o altri modelli: l'hardware è diverso.

## Stato

- Funzionano: abbinamento, collegamento stabile, riconnessione automatica dopo la sospensione della console, tasti (A/B e X/Y disposti come con il dongle).
- Non verificati: sessioni molto lunghe, risveglio della console, vibrazione, sensori di movimento.
- Il dongle continua a funzionare sul PC dopo la modifica.

## Usarlo sulla Switch con il dongle, senza modifiche

È una funzione ufficiale 8BitDo del **firmware originale**, descritta nelle [FAQ 8BitDo](https://support.8bitdo.com/faq/ultimate-2-4g-controller.html):

1. Sulla Switch apri *Impostazioni di sistema > Controller e sensori* e attiva la **comunicazione via cavo del Pro Controller**.
2. Inserisci il dongle nella base della Switch e accendi il controller, con il selettore su **X** o **D**.
3. Tieni premuti **solo L1 (LB) + Select (-)** per circa 5 secondi, fino a una breve vibrazione. Sul nostro controller li abbiamo tenuti per circa 10 secondi.

Secondo 8BitDo, così non funzionano sensori di movimento, vibrazione HD, amiibo e risveglio della console. La stessa combinazione azzera anche le personalizzazioni dei tasti, e potresti doverla ripetere dopo aver spento il controller.

**Hai già una Switch modificata?** [MissionControl](https://github.com/ndeadly/MissionControl) elenca questo controller tra quelli supportati e modifica la console invece del controller. Richiede il custom firmware Atmosphère. Non l'abbiamo provato. La modifica di questo progetto è per una Switch **non modificata**.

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
3. Sulla Switch apri *Controller > Cambia impugnatura/ordine* e tieni la **stella** per circa 3 secondi.
4. Non tenere premuta la stella mentre giochi: interrompe il collegamento.

Per tornare al dongle: selettore su **D**, **Profile** per circa 5 secondi, fino a due vibrazioni.

## Recupero

Controller spento, **solo L1 + R1** premuti, collega il cavo, rilascia dopo 2 secondi e installa la 2.04 ufficiale. Se non viene riconosciuto, prova un'altra porta USB. La modifica non tocca la parte di avvio (bootloader) del file. Il recupero è stato provato da controller spento, non da uno bloccato mentre è acceso.

## Domande frequenti

**L'8BitDo Ultimate 2.4G funziona sulla Nintendo Switch?**
Sì. Con il firmware originale funziona tramite il dongle, dopo aver tenuto premuti L1 + Select. Con questa modifica si collega anche in Bluetooth, senza dongle.

**Perché non si abbina alla Switch in Bluetooth?**
Il firmware originale non si presenta come un controller accettato dalla Switch. La modifica aggiunge proprio questo.

**Che differenza c'è tra Ultimate 2.4G e Ultimate Bluetooth?**
L'Ultimate 2.4G ha il selettore **X/D** ed è la versione PC. L'Ultimate Bluetooth ha il selettore **Bluetooth/2.4G** ed è la versione Switch. Vedi [la tabella sopra](#quale-controller-hai-guarda-prima-il-selettore).

**Posso ancora usarlo sul PC?**
Sì, con il dongle: selettore su **D**, tieni **Profile** per circa 5 secondi, fino a due vibrazioni.

**Posso tornare al firmware ufficiale?**
Sì, reinstallando la 2.04 ufficiale come descritto in [Recupero](#recupero).

**Funziona con Ultimate Bluetooth, Ultimate 2C, Ultimate C o altri controller 8BitDo?**
No. È solo per l'Ultimate 2.4G, modello 81HA, con selettore X/D.

**Funziona su Switch 2 o Switch Lite?**
Non provato. Se provi, [apri una segnalazione](https://github.com/Pizza4Free97/8bitdo-ultimate-24g-switch-bluetooth/issues) e racconta com'è andata.

**Può danneggiare il controller?**
Installare un firmware modificato comporta sempre un rischio. La modifica non tocca la parte di avvio (bootloader) e il recupero è stato provato, ma non c'è alcuna garanzia.

## Curiosità: codice per la Switch lasciato a metà nel firmware ufficiale

Analizzando i file ufficiali abbiamo scoperto che il supporto alla Switch c'era già, in parte:

- **Nel controller (2.04):** c'è del codice che risponde ai comandi Pro Controller della Switch in Bluetooth, ma è dormiente. Il firmware sceglie sempre un altro tipo di controller, quindi quel codice non viene mai usato.
- **Cosa mancava:** l'identità da Pro Controller mostrata durante l'abbinamento e la parte che invia tasti e levette alla Switch in Bluetooth.
- **C'è anche una modalità Switch via cavo USB**, inutilizzabile per giocare. La modifica riusa il suo spazio per il codice nuovo.
- **Nel dongle (1.1):** la modalità Pro Controller è completa. È la funzione ufficiale L1 + Select descritta sopra.

In pratica la modifica risveglia e completa qualcosa che era già nel chip. Non sappiamo perché quel codice sia rimasto lì: potrebbe essere condiviso con altri prodotti, oppure una funzione mai finita. Sono conclusioni tratte dalla lettura del codice, non informazioni di 8BitDo.

## Come funziona

Il controller usa un chip JieLi AC695x/BR23. Il suo firmware contiene già del codice dormiente che risponde ai comandi della Switch. I dettagli sono in [TECHNICAL.md](TECHNICAL.md) (in inglese).

## Crediti

- [yoyicue/chitu-pro2-cfw](https://github.com/yoyicue/chitu-pro2-cfw): le sue note sugli intervalli di sniff brevi, sulla stessa famiglia di chip, hanno suggerito la correzione per la stabilità.
- L'analisi e la modifica sono state realizzate con l'aiuto di Claude (Anthropic).

## Licenza

Gli script e la documentazione sono distribuiti con [licenza MIT](LICENSE). Il firmware ufficiale appartiene a 8BitDo e non viene distribuito qui.
