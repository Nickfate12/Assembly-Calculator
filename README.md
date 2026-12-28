# 🧮 Calcolatrice in Assembly 8086

![Assembly](https://img.shields.io/badge/Assembly-8086-6E4C13?style=flat-square)
![emu8086](https://img.shields.io/badge/provata_con-emu8086-1f2937?style=flat-square)
![Modalità](https://img.shields.io/badge/modo-testo_DOS-0d1117?style=flat-square)

Una calcolatrice a menu scritta in Assembly 8086, che gira in modalità testo e mostra il risultato dentro un riquadro.

```text
=== Calcolatrice Avanzata ===
1. Addizione
2. Sottrazione
3. Moltiplicazione
4. Divisione
5. Radice Quadrata
6. Radice Cubica
7. Logaritmo
8. Potenza
9. Esci
Scelta: 1
Inserisci il primo addendo: 12
Inserisci il secondo addendo: 30
Risultato:
╔══════════╗
║ 42       ║
╚══════════╝
```

## ✨ Cosa fa

Lavora solo con **numeri interi**: in ingresso da -32767 a 32767.

| Tasto | Operazione | Come calcola il risultato |
|:---:|---|---|
| 1 | Addizione | somma dei due numeri |
| 2 | Sottrazione | differenza, anche negativa |
| 3 | Moltiplicazione | prodotto con segno (`IMUL`) |
| 4 | Divisione | quoziente intero, il resto viene scartato (`17 / 5 = 3`) |
| 5 | Radice quadrata | somma di numeri dispari; arrotonda per difetto (`√10 → 3`) |
| 6 | Radice cubica | prova i cubi in ordine; arrotonda per difetto (`∛26 → 2`) |
| 7 | Logaritmo | divisioni ripetute per la base; arrotonda per difetto (`log₁₀ 50 → 1`) |
| 8 | Potenza | moltiplicazioni ripetute; l'esponente non può essere negativo |
| 9 | Esci | termina il programma |

Dopo il risultato, premi un tasto qualsiasi per tornare al menu.

## 🚀 Come si compila e si avvia

Il programma è stato provato con [emu8086](https://emu8086.org/).

1. Scarica o clona la repo:
   ```bash
   git clone https://github.com/Nickfate12/Assembly-Calculator.git
   ```
2. Apri `Assembly Calculator.asm` in emu8086.
3. Premi **emulate** (oppure *assembler → compile and load in the emulator*).
4. Nella finestra dell'emulatore premi **run**.
5. Scrivi nella finestra *emulator screen*: scegli l'operazione, poi inserisci ogni numero seguito da <kbd>Invio</kbd>.

## ⌨️ Inserimento dei numeri

Si possono digitare solo le cifre e un `-` iniziale; <kbd>Backspace</kbd> cancella, gli altri tasti vengono ignorati. Le cifre che porterebbero il numero oltre 32767 non vengono accettate.

## 🛡️ Controlli sugli errori

I risultati stanno in 16 bit, da -32768 a 32767. Il programma controlla i casi non validi e avvisa con un messaggio:

- risultato troppo grande (`200 × 200`)
- divisione per zero
- radice quadrata di un numero negativo
- logaritmo con numero minore o uguale a 0, o base minore di 2
- potenza con esponente negativo

## 📁 Struttura

```text
Assembly-Calculator/
├── Assembly Calculator.asm   # tutto il programma
└── README.md
```

Dentro il sorgente:

| Parte | Contenuto |
|---|---|
| `.DATA` | menu, messaggi (anche di errore), caratteri del riquadro e variabili |
| `MENU` e le etichette delle operazioni | ciclo principale: scelta, lettura dei numeri, calcolo |
| `ERR_OVERFLOW`, `ERR_DIV_ZERO`, `ERR_DOMAIN` | messaggi di errore |
| `READ_NUM` | legge e controlla un numero da tastiera |
| `CALC_SQRT`, `CALC_CBRT`, `CALC_LOG`, `CALC_POWER` | le operazioni che non hanno un'istruzione dedicata |
| `SHOW_RESULT`, `PRINT_NUM` | disegnano il riquadro e stampano il numero |
