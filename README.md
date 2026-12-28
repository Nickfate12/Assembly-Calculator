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

Lavora solo con **numeri interi**.

| Tasto | Operazione | Come calcola il risultato |
|:---:|---|---|
| 1 | Addizione | somma dei due numeri |
| 2 | Sottrazione | differenza, anche negativa |
| 3 | Moltiplicazione | prodotto con segno (`IMUL`) |
| 4 | Divisione | quoziente intero, il resto viene scartato (`17 / 5 = 3`) |
| 5 | Radice quadrata | somma di numeri dispari; se non è esatta **arrotonda per eccesso** (`√10 → 4`) |
| 6 | Radice cubica | prova i cubi in ordine; arrotonda per difetto (`∛26 → 2`) |
| 7 | Logaritmo | divisioni ripetute per la base |
| 8 | Potenza | moltiplicazioni ripetute |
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

## ⚠️ Limiti noti

- **Numeri in ingresso da -255 a 255.** Oltre, il valore riparte da zero senza avvisi (`300` viene letto come `44`).
- Si possono digitare solo cifre, con un eventuale `-` iniziale: lettere e <kbd>Backspace</kbd> falsano il numero.
- I risultati stanno in 16 bit (da -32768 a 32767): oltre, sono sbagliati (`200 × 200 → -25536`).
- La divisione per zero non è gestita e interrompe il programma.
- La radice quadrata di un numero negativo dà `0`; la radice cubica di un negativo dà un valore senza senso.
- Il logaritmo con base maggiore di 2 può dare 1 in più (`log₁₀ 50 → 2`). Con argomenti non validi dà `0`.
- La potenza è sbagliata con esponente `1` o negativo.

## 📁 Struttura

```text
Assembly-Calculator/
├── Assembly Calculator.asm   # tutto il programma
└── README.md
```

Dentro il sorgente:

| Parte | Contenuto |
|---|---|
| `.DATA` | menu, messaggi, caratteri del riquadro e variabili |
| `MENU` e le etichette delle operazioni | ciclo principale: scelta, lettura dei numeri, calcolo |
| `READ_NUM` | legge un numero da tastiera |
| `CALC_SQRT`, `CALC_CBRT`, `CALC_LOG`, `CALC_POWER` | le operazioni che non hanno un'istruzione dedicata |
| `SHOW_RESULT`, `PRINT_NUM` | disegnano il riquadro e stampano il numero |
