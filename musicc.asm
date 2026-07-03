;===================================================================================================================================================
; COMMANDER KEEN 4 STYLE MUSIC SYSTEM - Continuous Looping, Lighthearted & Upbeat
;===================================================================================================================================================

; Music state variables
music_playing: dw 1
current_note: dw 0
note_duration: dw 1
note_counter: dw 0
previous_note: dw 0

;===================================================================================================================================================
; SIMPLE SLEEP FOR SOUND EFFECTS
;===================================================================================================================================================
sleepp:
   push cx
   push dx
   mov cx, 0x4000
sleepp_outer:
   mov dx, 0x0006
sleepp_inner:
   dec dx
   jnz sleepp_inner
   loop sleepp_outer
   pop dx
   pop cx
   ret

;===================================================================================================================================================
; COMPLETE FREQUENCY TABLE - Maximum Range
;===================================================================================================================================================
NOTE_REST equ 0
NOTE_C2  equ 65
NOTE_CS2 equ 69
NOTE_D2  equ 73
NOTE_DS2 equ 78
NOTE_E2  equ 82
NOTE_F2  equ 87
NOTE_FS2 equ 93
NOTE_G2  equ 98
NOTE_GS2 equ 104
NOTE_A2  equ 110
NOTE_AS2 equ 117
NOTE_B2  equ 123
NOTE_C3  equ 131
NOTE_CS3 equ 139
NOTE_D3  equ 147
NOTE_DS3 equ 156
NOTE_E3  equ 165
NOTE_F3  equ 175
NOTE_FS3 equ 185
NOTE_G3  equ 196
NOTE_GS3 equ 208
NOTE_A3  equ 220
NOTE_AS3 equ 233
NOTE_B3  equ 247
NOTE_C4  equ 262
NOTE_CS4 equ 277
NOTE_D4  equ 294
NOTE_DS4 equ 311
NOTE_E4  equ 330
NOTE_F4  equ 349
NOTE_FS4 equ 370
NOTE_G4  equ 392
NOTE_GS4 equ 415
NOTE_A4  equ 440
NOTE_AS4 equ 466
NOTE_B4  equ 494
NOTE_C5  equ 523
NOTE_CS5 equ 554
NOTE_D5  equ 587
NOTE_DS5 equ 622
NOTE_E5  equ 659
NOTE_F5  equ 698
NOTE_FS5 equ 740
NOTE_G5  equ 784
NOTE_GS5 equ 831
NOTE_A5  equ 880
NOTE_AS5 equ 932
NOTE_B5  equ 988
NOTE_C6  equ 1047
NOTE_D6  equ 1175
NOTE_E6  equ 1319
NOTE_F6  equ 1397
NOTE_G6  equ 1568
NOTE_A6  equ 1760

;===================================================================================================================================================
; KEEN 4 INSPIRED MELODY - "Space Adventure" - Continuous, Whimsical, Upbeat
; Designed for seamless looping with no breaks
;===================================================================================================================================================
music_melody:
 
    ; === INTRO FANFARE - Bouncy and cheerful ===
    dw NOTE_C5, 8
    dw NOTE_E5, 8
    dw NOTE_G5, 8
    dw NOTE_C6, 12
    dw NOTE_G5, 6
    dw NOTE_E5, 6
    dw NOTE_C5, 10
    dw NOTE_REST, 4
    
    ; === MAIN THEME A - Playful melody ===
    dw NOTE_G4, 6
    dw NOTE_A4, 6
    dw NOTE_B4, 6
    dw NOTE_C5, 8
    dw NOTE_D5, 8
    dw NOTE_E5, 8
    dw NOTE_D5, 6
    dw NOTE_C5, 6
    dw NOTE_B4, 10
    dw NOTE_REST, 4
    
    dw NOTE_E5, 6
    dw NOTE_D5, 6
    dw NOTE_C5, 6
    dw NOTE_D5, 8
    dw NOTE_E5, 8
    dw NOTE_G5, 12
    dw NOTE_E5, 8
    dw NOTE_C5, 10
    dw NOTE_REST, 4
    
    ; === RHYTHMIC SECTION - Driving beat ===
    dw NOTE_C4, 4
    dw NOTE_E4, 4
    dw NOTE_G4, 4
    dw NOTE_C5, 6
    dw NOTE_E5, 6
    dw NOTE_G5, 8
    dw NOTE_E5, 4
    dw NOTE_C5, 8
    dw NOTE_REST, 3
    
    dw NOTE_D4, 4
    dw NOTE_F4, 4
    dw NOTE_A4, 4
    dw NOTE_D5, 6
    dw NOTE_F5, 6
    dw NOTE_A5, 8
    dw NOTE_F5, 4
    dw NOTE_D5, 8
    dw NOTE_REST, 3
    
    ; === ASCENDING RUN - Building energy ===
    dw NOTE_E4, 5
    dw NOTE_F4, 5
    dw NOTE_G4, 5
    dw NOTE_A4, 5
    dw NOTE_B4, 5
    dw NOTE_C5, 5
    dw NOTE_D5, 5
    dw NOTE_E5, 8
    dw NOTE_REST, 3
    
    ; === BOUNCY MELODY - Whimsical ===
    dw NOTE_G5, 6
    dw NOTE_E5, 6
    dw NOTE_C5, 6
    dw NOTE_E5, 6
    dw NOTE_G5, 8
    dw NOTE_A5, 8
    dw NOTE_G5, 10
    dw NOTE_REST, 4
    
    dw NOTE_F5, 6
    dw NOTE_D5, 6
    dw NOTE_B4, 6
    dw NOTE_D5, 6
    dw NOTE_F5, 8
    dw NOTE_G5, 8
    dw NOTE_F5, 10
    dw NOTE_REST, 4
    
    ; === THEME B - Secondary melody ===
    dw NOTE_A4, 6
    dw NOTE_C5, 6
    dw NOTE_E5, 6
    dw NOTE_A5, 10
    dw NOTE_G5, 6
    dw NOTE_E5, 6
    dw NOTE_C5, 10
    dw NOTE_REST, 4
    
    dw NOTE_B4, 6
    dw NOTE_D5, 6
    dw NOTE_G5, 6
    dw NOTE_B5, 10
    dw NOTE_A5, 6
    dw NOTE_G5, 6
    dw NOTE_D5, 10
    dw NOTE_REST, 4
    
    ; === STACCATO SECTION - Playful jumps ===
    dw NOTE_C5, 4
    dw NOTE_REST, 2
    dw NOTE_E5, 4
    dw NOTE_REST, 2
    dw NOTE_G5, 4
    dw NOTE_REST, 2
    dw NOTE_C6, 8
    dw NOTE_REST, 3
    
    dw NOTE_B5, 4
    dw NOTE_REST, 2
    dw NOTE_G5, 4
    dw NOTE_REST, 2
    dw NOTE_E5, 4
    dw NOTE_REST, 2
    dw NOTE_C5, 8
    dw NOTE_REST, 3
    
    ; === FLOWING ARPEGGIOS - Smooth ===
    dw NOTE_C4, 4
    dw NOTE_E4, 4
    dw NOTE_G4, 4
    dw NOTE_C5, 4
    dw NOTE_E5, 4
    dw NOTE_G5, 4
    dw NOTE_E5, 4
    dw NOTE_C5, 6
    dw NOTE_REST, 3
    
    dw NOTE_D4, 4
    dw NOTE_FS4, 4
    dw NOTE_A4, 4
    dw NOTE_D5, 4
    dw NOTE_FS5, 4
    dw NOTE_A5, 4
    dw NOTE_FS5, 4
    dw NOTE_D5, 6
    dw NOTE_REST, 3
    
    ; === CLIMAX BUILD - Exciting ===
    dw NOTE_E5, 5
    dw NOTE_G5, 5
    dw NOTE_B5, 5
    dw NOTE_E6, 10
    dw NOTE_D6, 5
    dw NOTE_C6, 5
    dw NOTE_B5, 8
    dw NOTE_REST, 4
    
    dw NOTE_A5, 5
    dw NOTE_C6, 5
    dw NOTE_E6, 5
    dw NOTE_A6, 10
    dw NOTE_G6, 5
    dw NOTE_E6, 5
    dw NOTE_C6, 8
    dw NOTE_REST, 4
    
    ; === TRANSITIONAL BRIDGE - Connecting ===
    dw NOTE_G5, 6
    dw NOTE_F5, 6
    dw NOTE_E5, 6
    dw NOTE_D5, 8
    dw NOTE_C5, 8
    dw NOTE_D5, 6
    dw NOTE_E5, 10
    dw NOTE_REST, 4
    
    ; === CALL AND RESPONSE - Dynamic ===
    dw NOTE_C5, 6
    dw NOTE_E5, 6
    dw NOTE_G5, 8
    dw NOTE_REST, 3
    dw NOTE_G5, 6
    dw NOTE_E5, 6
    dw NOTE_C5, 8
    dw NOTE_REST, 3
    
    dw NOTE_D5, 6
    dw NOTE_F5, 6
    dw NOTE_A5, 8
    dw NOTE_REST, 3
    dw NOTE_A5, 6
    dw NOTE_F5, 6
    dw NOTE_D5, 8
    dw NOTE_REST, 3
    
    ; === ENERGETIC SEQUENCE - Rapid ===
    dw NOTE_E5, 4
    dw NOTE_G5, 4
    dw NOTE_C6, 4
    dw NOTE_G5, 4
    dw NOTE_E5, 4
    dw NOTE_C5, 4
    dw NOTE_E5, 8
    dw NOTE_REST, 3
    
    ; === DESCENDING RETURN - Bringing it back ===
    dw NOTE_G5, 5
    dw NOTE_F5, 5
    dw NOTE_E5, 5
    dw NOTE_D5, 5
    dw NOTE_C5, 8
    dw NOTE_D5, 8
    dw NOTE_E5, 10
    dw NOTE_REST, 4
    
    ; === HAPPY ENDING PHRASE - Uplifting resolution ===
    dw NOTE_C5, 6
    dw NOTE_E5, 6
    dw NOTE_G5, 6
    dw NOTE_C6, 10
    dw NOTE_G5, 6
    dw NOTE_E5, 6
    dw NOTE_C5, 12
    dw NOTE_REST, 4
    
    ; === LOOP CONNECTOR - Seamless transition back ===
    dw NOTE_G4, 6
    dw NOTE_A4, 6
    dw NOTE_B4, 6
    dw NOTE_C5, 8
    dw NOTE_D5, 6
    dw NOTE_E5, 6
    dw NOTE_G5, 8
    dw NOTE_REST, 4

music_length: equ 200

;===================================================================================================================================================
; SMOOTH PLAY NOTE
;===================================================================================================================================================
play_note:
    push ax
    push bx
    push dx
    
    cmp ax, 0
    je .silence
    
    mov bx, ax
    mov dx, 0012h
    mov ax, 34DDh
    div bx
    mov bx, ax
    
    mov al, 10110110b
    out 43h, al
    
    mov al, bl
    out 42h, al
    mov al, bh
    out 42h, al
    
    in al, 61h
    or al, 03h
    out 61h, al
    jmp .done

.silence:
    in al, 61h
    and al, 0FCh
    out 61h, al

.done:
    pop dx
    pop bx
    pop ax
    ret

;===================================================================================================================================================
; STOP SOUND
;===================================================================================================================================================
stop_sound:
    push ax
    in al, 61h
    and al, 0FCh
    out 61h, al
    pop ax
    ret

;===================================================================================================================================================
; UPDATE MUSIC - Seamless continuous playback
;===================================================================================================================================================
update_music:
    push ax
    push bx
    push cx
    
    cmp word [cs:music_playing], 0
    je .done
    
    dec word [cs:note_counter]
    cmp word [cs:note_counter], 0
    jg .done
    
    mov bx, [cs:current_note]
    cmp bx, music_length
    jl .play_it
    
    ; Seamless loop - no silence between loops
    mov word [cs:current_note], 0
    mov word [cs:note_counter], 1
    jmp .done

.play_it:
    shl bx, 1
    shl bx, 1
    
    mov ax, [cs:music_melody + bx]
    mov cx, ax
    mov [cs:previous_note], cx
    
    call play_note
    
    mov ax, [cs:music_melody + bx + 2]
    mov [cs:note_counter], ax
    
    inc word [cs:current_note]

.done:
    pop cx
    pop bx
    pop ax
    ret

;===================================================================================================================================================
; START MUSIC
;===================================================================================================================================================
start_music:
    mov word [cs:music_playing], 1
    mov word [cs:current_note], 0
    mov word [cs:note_counter], 1
    mov word [cs:previous_note], 0
    ret

;===================================================================================================================================================
; STOP MUSIC
;===================================================================================================================================================
stop_music:
    mov word [cs:music_playing], 0
    call stop_sound
    ret

;===================================================================================================================================================
; PAUSE MUSIC
;===================================================================================================================================================
pause_music:
    push ax
    mov word [cs:music_playing], 0
    call stop_sound
    pop ax
    ret

;===================================================================================================================================================
; RESUME MUSIC
;===================================================================================================================================================
resume_music:
    push ax
    mov word [cs:music_playing], 1
    pop ax
    ret

;===================================================================================================================================================
; SOUND EFFECT - BALLOON POP (Softer, gentler pop)
;===================================================================================================================================================
sound_balloon_pop:
    push ax
    push bx
    
    ; Save music state
    mov bx, [cs:music_playing]
    push bx
    mov bx, [cs:previous_note]
    push bx
    
    ; Brief chirp sound (very short)
    mov ax, 0         ; B5
    call play_note
    
    ; Minimal delay using a simple loop instead of sleepp
    push cx
    mov cx, 0x1000      ; Much shorter delay
.delay:
    dec cx
    jnz .delay
    pop cx
    
    ; Restore music note if music was playing
    pop bx              ; Get previous_note
    pop ax              ; Get music_playing state
    cmp ax, 1
    jne .no_restore
    mov ax, bx          ; Restore the note
    call play_note
.no_restore:
    
    pop bx
    pop ax
    ret
;===================================================================================================================================================
; SOUND EFFECT - BACKGROUND/AMBIENT (Soft atmospheric pulse)
;===================================================================================================================================================
sound_background:
    push ax
    push cx
    
    ; Gentle ambient tone
    mov ax, 165         ; E3
    call play_note
    mov cx, 6
.delay1: 
    call sleepp
    loop .delay1
    
    mov ax, 262         ; C4
    call play_note
    mov cx, 6
.delay2: 
    call sleepp
    loop .delay2
    
    mov ax, 330         ; E4
    call play_note
    mov cx, 8
.delay3: 
    call sleepp
    loop .delay3
    
    call stop_sound
    
    pop cx
    pop ax
    ret

;===================================================================================================================================================
; SOUND EFFECT - GAME OVER (Sad but gentle descending melody)
;===================================================================================================================================================
sound_game_over:
    push ax
    push cx
    
    call stop_music
    
    ; Gentle sad melody
    mov ax, 659         ; E5
    call play_note
    mov cx, 12
.delay1: 
    call sleepp
    loop .delay1
    
    mov ax, 587         ; D5
    call play_note
    mov cx, 12
.delay2: 
    call sleepp
    loop .delay2
    
    mov ax, 523         ; C5
    call play_note
    mov cx, 12
.delay3: 
    call sleepp
    loop .delay3
    
    mov ax, 440         ; A4
    call play_note
    mov cx, 12
.delay4: 
    call sleepp
    loop .delay4
    
    mov ax, 330         ; E4
    call play_note
    mov cx, 16
.delay5: 
    call sleepp
    loop .delay5
    
    mov ax, 262         ; C4
    call play_note
    mov cx, 20
.delay6: 
    call sleepp
    loop .delay6
    
    call stop_sound
    
    pop cx
    pop ax
    ret

;===================================================================================================================================================
; SOUND EFFECT - EXTRA/BONUS (Magical twinkle - Keen style)
;===================================================================================================================================================
sound_extra_bonus:
    push ax
    push cx
    push bx
    
    mov bx, [cs:current_note]
    push bx
    
    call stop_sound
    
    ; Sparkly ascending scale
    mov ax, 784         ; G5
    call play_note
    mov cx, 3
.delay1: 
    call sleepp
    loop .delay1
    
    mov ax, 880         ; A5
    call play_note
    mov cx, 3
.delay2: 
    call sleepp
    loop .delay2
    
    mov ax, 988         ; B5
    call play_note
    mov cx, 3
.delay3: 
    call sleepp
    loop .delay3
    
    mov ax, 1175        ; D6
    call play_note
    mov cx, 3
.delay4: 
    call sleepp
    loop .delay4
    
    mov ax, 1568        ; G6
    call play_note
    mov cx, 6
.delay5: 
    call sleepp
    loop .delay5
    
    call stop_sound
    
    mov cx, 1
.delay6:
    call sleepp
    loop .delay6
    
    pop bx
    mov [cs:current_note], bx
    mov word [cs:note_counter], 1
    
    pop bx
    pop cx
    pop ax
    ret

;===================================================================================================================================================
; SOUND EFFECT - VICTORY/WIN (Triumphant fanfare - Keen style)
;===================================================================================================================================================
sound_victory:
    push ax
    push cx
    
    call stop_music
    
    ; Happy victory jingle
    mov ax, 523         ; C5
    call play_note
    mov cx, 6
.delay1: 
    call sleepp
    loop .delay1
    
    mov ax, 659         ; E5
    call play_note
    mov cx, 6
.delay2: 
    call sleepp
    loop .delay2
    
    mov ax, 784         ; G5
    call play_note
    mov cx, 6
.delay3: 
    call sleepp
    loop .delay3
    
    mov ax, 1047        ; C6
    call play_note
    mov cx, 8
.delay4: 
    call sleepp
    loop .delay4
    
    mov ax, 1319        ; E6
    call play_note
    mov cx, 8
.delay5: 
    call sleepp
    loop .delay5
    
    mov ax, 1568        ; G6
    call play_note
    mov cx, 10
.delay6: 
    call sleepp
    loop .delay6
    
    ; Victory finish
    mov ax, 1047        ; C6
    call play_note
    mov cx, 16
.delay7: 
    call sleepp
    loop .delay7
    
    call stop_sound
    call start_music
    
    pop cx
    pop ax
    ret

;=================================================================