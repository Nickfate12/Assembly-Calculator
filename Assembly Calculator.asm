.MODEL SMALL       
.STACK 100H        
.DATA              
    ;Interfaccia utente
    title_msg   DB '=== Calcolatrice Avanzata ===', 0DH, 0AH, '$'    
    menu_msg    DB '1. Addizione', 0DH, 0AH
                DB '2. Sottrazione', 0DH, 0AH
                DB '3. Moltiplicazione', 0DH, 0AH
                DB '4. Divisione', 0DH, 0AH
                DB '5. Radice Quadrata', 0DH, 0AH
                DB '6. Radice Cubica', 0DH, 0AH    
                DB '7. Logaritmo', 0DH, 0AH        
                DB '8. Potenza', 0DH, 0AH          
                DB '9. Esci', 0DH, 0AH
                DB 'Scelta: $'


    ; Messaggi specifici per ogni operazione
    add_msg1    DB 0DH, 0AH, 'Inserisci il primo addendo: $'     
    add_msg2    DB 0DH, 0AH, 'Inserisci il secondo addendo: $'   
    sub_msg1    DB 0DH, 0AH, 'Inserisci il minuendo: $'         
    sub_msg2    DB 0DH, 0AH, 'Inserisci il sottraendo: $'       
    mul_msg1    DB 0DH, 0AH, 'Inserisci il moltiplicando: $'    
    mul_msg2    DB 0DH, 0AH, 'Inserisci il moltiplicatore: $'   
    div_msg1    DB 0DH, 0AH, 'Inserisci il dividendo: $'        
    div_msg2    DB 0DH, 0AH, 'Inserisci il divisore: $'         
    sqrt_msg    DB 0DH, 0AH, 'Inserisci il numero per la radice quadrata: $'  
    cbrt_msg    DB 0DH, 0AH, 'Inserisci il numero per la radice cubica: $'
    log_msg1    DB 0DH, 0AH, 'Inserisci la base del logaritmo: $'           
    log_msg2    DB 0DH, 0AH, 'Inserisci il numero da calcolare: $'         
    pow_msg1    DB 0DH, 0AH, 'Inserisci la base: $'                         
    pow_msg2    DB 0DH, 0AH, 'Inserisci l''esponente: $'                    

    ; Messaggi per il risultato e bordi
    result_msg  DB 0DH, 0AH, 'Risultato: $'                                           
    box_top     DB 201, 205, 205, 205, 205, 205, 205, 205, 205, 205, 205, 187, '$'     
    box_middle  DB 186, ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', ' ', 186, '$'     
    box_bottom  DB 200, 205, 205, 205, 205, 205, 205, 205, 205, 205, 205, 188, '$'    

    ; Messaggi di errore
    ovf_msg     DB 0DH, 0AH, 'Errore: risultato troppo grande$'
    zero_msg    DB 0DH, 0AH, 'Errore: divisione per zero$'
    dom_msg     DB 0DH, 0AH, 'Errore: valore non valido per questa operazione$'

    ; Variabili per memorizzare i numeri
    num1        DW ?    ; Prima variabile per calcoli
    num2        DW ?    ; Seconda variabile per calcoli
    result      DW ?    ; Variabile per il risultato
    
    ; Negativo
    is_negative DB 0    ; Flag per numeri negativi
    digits      DB 0    ; Cifre digitate finora

.CODE           
MAIN PROC      
    MOV AX, @DATA       
    MOV DS, AX          

MENU:                   
    MOV AX, 3           
    INT 10H             ; Pulisce lo schermo
    
    LEA DX, title_msg   
    MOV AH, 9           
    INT 21H             ; Stampa il titolo
    
    LEA DX, menu_msg    
    MOV AH, 9           
    INT 21H             ; Stampa il menu

    ; Lettura della scelta dell'utente
    MOV AH, 1           
    INT 21H             ; Legge la scelta
    SUB AL, '0'         ; Converte da ASCII a numero
    
    ; Controllo della scelta utente
    CMP AL, 9           ; Uscita
    JE EXIT
    
    CMP AL, 1           ; Addizione
    JE ADDITION
    
    CMP AL, 2           ; Sottrazione
    JE SUBTRACTION
    
    CMP AL, 3           ; Moltiplicazione
    JE MULTIPLICATION
    
    CMP AL, 4           ; Divisione
    JE DIVISION
    
    CMP AL, 5           ; Radice quadrata
    JE SQUARE_ROOT
    
    CMP AL, 6           ; Radice cubica
    JE CUBIC_ROOT
    
    CMP AL, 7           ; Logaritmo
    JE LOGARITHM
    
    CMP AL, 8           ; Potenza
    JE POWER
    
    JMP MENU            ; Se scelta non valida, torna al menu

ADDITION:               
    LEA DX, add_msg1    
    MOV AH, 9           
    INT 21H             ; Stampa il messaggio
    CALL READ_NUM       ; Legge il primo numero
    MOV num1, AX        ; Salva il primo numero
    
    LEA DX, add_msg2    
    MOV AH, 9           
    INT 21H             ; Stampa il messaggio
    CALL READ_NUM       ; Legge il secondo numero
    MOV num2, AX        ; Salva il secondo numero
    
    MOV AX, num1        ; Carica il primo numero
    ADD AX, num2        ; Aggiunge il secondo numero (gestisce automaticamente i segni)
    JO ERR_OVERFLOW     ; Fuori dai 16 bit con segno
MOV result, AX      ; Salva il risultato
    CALL SHOW_RESULT    
    JMP WAIT_KEY        

SUBTRACTION:            
    LEA DX, sub_msg1    
    MOV AH, 9           
    INT 21H             ; Stampa il messaggio
    CALL READ_NUM       ; Legge il primo numero
    MOV num1, AX        ; Salva il primo numero
    
    LEA DX, sub_msg2    
    MOV AH, 9           
    INT 21H             ; Stampa il messaggio
    CALL READ_NUM       ; Legge il secondo numero
    MOV num2, AX        ; Salva il secondo numero
    
    MOV AX, num1        ; Carica il primo numero
    SUB AX, num2        ; Sottrae il secondo numero (gestisce automaticamente i segni)
    JO ERR_OVERFLOW     ; Fuori dai 16 bit con segno
MOV result, AX      ; Salva il risultato
    CALL SHOW_RESULT    
    JMP WAIT_KEY        

MULTIPLICATION:         
    LEA DX, mul_msg1    
    MOV AH, 9           
    INT 21H             ; Stampa il messaggio
    CALL READ_NUM       ; Legge il primo numero
    MOV num1, AX        ; Salva il primo numero
    
    LEA DX, mul_msg2    
    MOV AH, 9           
    INT 21H             ; Stampa il messaggio
    CALL READ_NUM       ; Legge il secondo numero
    MOV num2, AX        ; Salva il secondo numero
    
    MOV AX, num1        ; Carica il primo numero
    IMUL num2           ; Moltiplica per il secondo numero (IMUL gestisce i segni)
    JO ERR_OVERFLOW     ; Il prodotto non sta in AX
MOV result, AX      ; Salva il risultato
    CALL SHOW_RESULT    
    JMP WAIT_KEY        

DIVISION:               
    LEA DX, div_msg1    
    MOV AH, 9           
    INT 21H             ; Stampa il messaggio
    CALL READ_NUM       ; Legge il dividendo
    MOV num1, AX        ; Salva il dividendo
    
    LEA DX, div_msg2    
    MOV AH, 9           
    INT 21H             ; Stampa il messaggio
    CALL READ_NUM       ; Legge il divisore
    MOV num2, AX        ; Salva il divisore
    
    CMP num2, 0         ; Il divisore non puo' essere zero
    JE ERR_DIV_ZERO

    MOV AX, num1        ; Carica il dividendo
CWD                 ; Estende il segno in DX:AX per numeri negativi
    IDIV num2           ; Divide per il divisore (IDIV gestisce i segni)
    MOV result, AX      ; Salva il risultato
    CALL SHOW_RESULT    
    JMP WAIT_KEY        
    
SQUARE_ROOT:            
    LEA DX, sqrt_msg    
    MOV AH, 9           
    INT 21H             ; Stampa il messaggio
    
    CALL READ_NUM       ; Legge il numero
    MOV num1, AX        ; Salva il numero
    
    MOV AX, num1        ; Carica il numero
    CALL CALC_SQRT      ; Calcola la radice quadrata
    JC ERR_DOMAIN       ; CF=1: argomento non valido
MOV result, AX      ; Salva il risultato
    CALL SHOW_RESULT    
    JMP WAIT_KEY        

CUBIC_ROOT:             
    LEA DX, cbrt_msg    
    MOV AH, 9           
    INT 21H             ; Stampa il messaggio
    
    CALL READ_NUM       ; Legge il numero
    MOV num1, AX        ; Salva il numero
    
    MOV AX, num1        ; Carica il numero
    CALL CALC_CBRT      ; Calcola la radice cubica
    MOV result, AX      ; Salva il risultato
    CALL SHOW_RESULT    
    JMP WAIT_KEY        

LOGARITHM:              
    LEA DX, log_msg1    
    MOV AH, 9           
    INT 21H             
    CALL READ_NUM       ; Legge la base
    MOV num1, AX        ; Salva la base
    
    LEA DX, log_msg2    
    MOV AH, 9           
    INT 21H             
    CALL READ_NUM       ; Legge il numero
    MOV num2, AX        ; Salva il numero
    
    MOV AX, num2        ; Carica il numero
    MOV BX, num1        ; Carica la base
    CALL CALC_LOG       ; Calcola il logaritmo
    JC ERR_DOMAIN       ; CF=1: argomento non valido
MOV result, AX      ; Salva il risultato
    CALL SHOW_RESULT    
    JMP WAIT_KEY        

POWER:                  
    LEA DX, pow_msg1    
    MOV AH, 9           
    INT 21H             
    CALL READ_NUM       ; Legge la base
    MOV num1, AX        ; Salva la base
    
    LEA DX, pow_msg2    
    MOV AH, 9           
    INT 21H             
    CALL READ_NUM       ; Legge l'esponente
    MOV num2, AX        ; Salva l'esponente
    
    MOV AX, num1        ; Carica la base
    MOV CX, num2        ; Carica l'esponente
    CMP CX, 0           ; Solo esponenti interi non negativi
    JL ERR_DOMAIN
    CALL CALC_POWER     ; Calcola la potenza
    JC ERR_OVERFLOW     ; CF=1: risultato troppo grande
MOV result, AX      ; Salva il risultato
    CALL SHOW_RESULT    
    JMP WAIT_KEY        

ERR_OVERFLOW:
    LEA DX, ovf_msg
    JMP SHOW_ERROR
ERR_DIV_ZERO:
    LEA DX, zero_msg
    JMP SHOW_ERROR
ERR_DOMAIN:
    LEA DX, dom_msg
SHOW_ERROR:
    MOV AH, 9
    INT 21H             ; Stampa il messaggio di errore
    JMP WAIT_KEY

; Legge un numero da -32767 a 32767 e lo restituisce in AX.
; Accetta solo cifre, il '-' iniziale, Backspace e Invio.
READ_NUM PROC
    XOR BX, BX          ; Azzera BX per il risultato
    MOV is_negative, 0  ; Resetta flag negativo
    MOV digits, 0       ; Nessuna cifra digitata

READ_KEY:
    MOV AH, 7           ; Legge un tasto senza mostrarlo
    INT 21H

    CMP AL, 0DH         ; Invio: fine del numero
    JE END_READ
    CMP AL, 08H         ; Backspace: cancella
    JE ERASE
    CMP AL, '-'         ; Segno meno
    JE MINUS
    CMP AL, '0'         ; Tutto quello che non e' una cifra viene ignorato
    JB READ_KEY
    CMP AL, '9'
    JA READ_KEY
    CMP digits, 5       ; Al massimo 5 cifre
    JAE READ_KEY

    MOV CL, AL
    SUB CL, '0'         ; Converte da ASCII a numero
    XOR CH, CH          ; CX = cifra
    MOV AX, 10
    MUL BX              ; DX:AX = numero precedente * 10
    CMP DX, 0
    JNE READ_KEY        ; Troppo grande: cifra ignorata
    ADD AX, CX          ; Aggiunge la nuova cifra
    JC READ_KEY
    CMP AX, 32767
    JA READ_KEY
    MOV BX, AX          ; Salva il nuovo numero (tutti i 16 bit)
    INC digits

    MOV DL, CL
    ADD DL, '0'
    MOV AH, 2           ; Mostra la cifra accettata
    INT 21H
    JMP READ_KEY

MINUS:
    CMP digits, 0       ; Il segno vale solo all'inizio
    JNE READ_KEY
    CMP is_negative, 1
    JE READ_KEY
    MOV is_negative, 1
    MOV DL, '-'
    MOV AH, 2
    INT 21H
    JMP READ_KEY

ERASE:
    CMP digits, 0
    JE ERASE_SIGN
    DEC digits
    MOV AX, BX
    XOR DX, DX
    MOV CX, 10
    DIV CX              ; Toglie l'ultima cifra
    MOV BX, AX
    JMP ERASE_CHAR
ERASE_SIGN:
    CMP is_negative, 1
    JNE READ_KEY        ; Niente da cancellare
    MOV is_negative, 0
ERASE_CHAR:
    MOV DL, 08H         ; Indietro, spazio, indietro
    MOV AH, 2
    INT 21H
    MOV DL, ' '
    INT 21H
    MOV DL, 08H
    INT 21H
    JMP READ_KEY

END_READ:
    MOV AX, BX          ; Sposta il risultato in AX
    CMP is_negative, 1  ; Controlla se negativo
    JNE FINISH
    NEG AX              ; Nega il numero se necessario
FINISH:
    RET
READ_NUM ENDP

CALC_SQRT PROC
    CMP AX, 0           ; Niente radice quadrata di un negativo
    JL SQRT_ERROR
    PUSH BX             ; Salva lo stato di BX
    PUSH CX             ; Salva lo stato di CX
    PUSH DX             ; Salva lo stato di DX

    MOV BX, AX          ; Salva il numero in BX
    MOV AX, 0           ; Inizializza il risultato a 0
    MOV CX, 1           ; Inizializza il contatore dispari

SQRT_LOOP:
    CMP BX, CX          ; Resta abbastanza per il prossimo dispari?
    JB END_SQRT         ; Se no, termina (arrotonda per difetto)

    SUB BX, CX          ; Sottrae il numero dispari
    ADD CX, 2           ; Passa al prossimo numero dispari
    INC AX              ; Incrementa il risultato
    JMP SQRT_LOOP       ; Continua il loop

END_SQRT:
    POP DX              ; Ripristina DX
    POP CX              ; Ripristina CX
    POP BX              ; Ripristina BX
    CLC                 ; Nessun errore
    RET
SQRT_ERROR:
    STC                 ; Segnala l'errore
    RET
CALC_SQRT ENDP

CALC_CBRT PROC
    PUSH BX             ; Salva lo stato di BX
    PUSH CX             ; Salva lo stato di CX
    PUSH DX             ; Salva lo stato di DX
    
    MOV BX, AX          ; Salva il numero in BX
    XOR SI, SI          ; SI = 1 se il numero e' negativo
    CMP BX, 0
    JGE CBRT_START
    NEG BX              ; Calcola sul valore assoluto
    MOV SI, 1
CBRT_START:
    MOV AX, 1           ; Inizia da 1 invece che da 0

CBRT_LOOP:
    PUSH AX             ; Salva il valore corrente
    MOV CX, AX          ; CX = n
    MUL CX              ; AX = n^2
    MUL CX              ; AX = n^3
    
    CMP AX, BX          ; Confronta con il numero originale
    JA END_CBRT         ; Se maggiore, abbiamo trovato il risultato
    POP AX              ; Recupera il valore corrente
    INC AX              ; Prova il prossimo numero
    JMP CBRT_LOOP
    
END_CBRT:
    POP AX              ; Recupera l'ultimo valore valido
    DEC AX              ; Sottrai 1 per ottenere il risultato corretto
    CMP SI, 1
    JNE CBRT_DONE
    NEG AX              ; La radice di un negativo e' negativa
CBRT_DONE:

    POP DX
    POP CX
    POP BX
    RET
CALC_CBRT ENDP

CALC_LOG PROC
    CMP AX, 0           ; Il numero deve essere positivo
    JLE LOG_ERROR
    CMP BX, 1           ; La base deve essere maggiore di 1
    JLE LOG_ERROR
    PUSH CX             ; Salva lo stato di CX
    PUSH DX             ; Salva lo stato di DX

    MOV CX, 0

LOG_LOOP:
    CMP AX, BX          ; Ci sta ancora la base?
    JB END_LOG          ; Se no, termina

    XOR DX, DX          ; Azzera DX per la divisione
    DIV BX              ; Divide per la base
    INC CX              ; Incrementa il contatore
    JMP LOG_LOOP        ; Continua il loop

END_LOG:
    MOV AX, CX          ; Sposta il risultato in AX
    POP DX              ; Ripristina DX
    POP CX              ; Ripristina CX
    CLC                 ; Nessun errore
    RET
LOG_ERROR:              ; Gestione errore
    STC
    RET
CALC_LOG ENDP

CALC_POWER PROC
    PUSH BX             ; Salva lo stato di BX
    PUSH CX             ; Salva lo stato di CX
    PUSH DX             ; Salva lo stato di DX

    MOV BX, AX          ; Salva la base in BX
    MOV AX, 1           ; Parte da 1 (vale anche per esponente 0)
    CMP CX, 0
    JE END_POWER

POWER_LOOP:             ; Loop per calcolare la potenza
    IMUL BX             ; Moltiplica per la base, con segno
    JO POWER_ERROR      ; Il risultato non sta in 16 bit
    LOOP POWER_LOOP     ; Continua fino a CX > 0

END_POWER:
    POP DX
    POP CX
    POP BX              ; Ripristina BX
    CLC                 ; Nessun errore
    RET
POWER_ERROR:
    POP DX
    POP CX
    POP BX
    STC
    RET
CALC_POWER ENDP

SHOW_RESULT PROC        
    LEA DX, result_msg  
    MOV AH, 9           
    INT 21H             
    
    ; Nuova riga
    MOV DL, 0DH
    MOV AH, 2
    INT 21H
    MOV DL, 0AH
    INT 21H
    
    
    LEA DX, box_top     
    MOV AH, 9           
    INT 21H             
    
    ; Nuova riga
    MOV DL, 0DH
    MOV AH, 2
    INT 21H
    MOV DL, 0AH
    INT 21H
    
    
    LEA DX, box_middle
    MOV AH, 9
    INT 21H
    
    ; Torna indietro di un carattere per stampare il risultato
    MOV DL, 08H
    MOV AH, 2
    INT 21H
    MOV DL, 08H
    INT 21H
    MOV DL, 08H
    INT 21H
    MOV DL, 08H
    INT 21H
    MOV DL, 08H
    INT 21H
    MOV DL, 08H
    INT 21H
    MOV DL, 08H
    INT 21H
    MOV DL, 08H
    INT 21H
    MOV DL, 08H
    INT 21H
    MOV DL, 08H
    INT 21H
    
    ; Stampa il risultato
    MOV AX, result
    CALL PRINT_NUM
    
    ; Nuova riga
    MOV DL, 0DH
    MOV AH, 2
    INT 21H
    MOV DL, 0AH
    INT 21H    
    
    LEA DX, box_bottom  
    MOV AH, 9           
    INT 21H             
    
    RET                 ; Ritorna dalla procedura
SHOW_RESULT ENDP        


PRINT_NUM PROC
    PUSH AX             ; Salva lo stato di AX  
    PUSH BX             ; Salva lo stato di BX
    PUSH CX             ; Salva lo stato di CX
    PUSH DX             ; Salva lo stato di DX
    
    TEST AX, 8000h      ; Controlla se negativo
    JZ POSITIVE
    
    PUSH AX             ; Salva AX
    MOV DL, '-'         ; Stampa segno meno
    MOV AH, 2
    INT 21H
    POP AX
    NEG AX              ; Rendi il numero positivo
    
POSITIVE:
    MOV BX, 10          ; Base 10 per divisione
    XOR CX, CX          ; Azzera contatore cifre
    
DIVIDE_LOOP:
    XOR DX, DX          ; Azzera DX per divisione
    DIV BX              ; Divide per 10
    PUSH DX             ; Salva resto (cifra)
    INC CX              ; Incrementa contatore
    TEST AX, AX         ; Controlla se finito
    JNZ DIVIDE_LOOP
    
PRINT_LOOP:
    POP DX              ; Recupera cifra
    ADD DL, '0'         ; Converte in ASCII
    MOV AH, 2           ; Stampa carattere
    INT 21H
    LOOP PRINT_LOOP
    
    POP DX
    POP CX
    POP BX
    POP AX
    RET
PRINT_NUM ENDP

WAIT_KEY:               
    MOV AH, 1           ; Funzione per leggere carattere
    INT 21H             ; Attende input
    JMP MENU            ; Torna al menu principale

EXIT:                   
    MOV AH, 4CH         ; Funzione per terminare il programma
    INT 21H             ; Termina il programma

END MAIN                
