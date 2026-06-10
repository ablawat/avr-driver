;**********************************************************************************************;
; @description : Texas Instruments DRV5057 Source                                              ;
;**********************************************************************************************;

;**********************************************************************************************;
; @section : Local Definition                                                                  ;
;**********************************************************************************************;

.EQU DRV5057_PWM_FREQUENCY = 2000

; @brief Sensor Register Address Size
.EQU DRV5057_VALUE_NUMBER = 4

; @brief Sensor Register Data Size
.EQU DRV5057_VALUE_SIZE = 2

; @brief Device Data Head Index Size
.EQU DRV5057_DATA_HEAD_SIZE = 1

; @brief Device Data Values Buffer Size
.EQU DRV5057_DATA_BUFF_SIZE = DRV5057_VALUE_SIZE * DRV5057_VALUE_NUMBER

;**********************************************************************************************;
; @section : Data [FLASH]                                                                      ;
;**********************************************************************************************;

.DSEG

drv5057_data_head:  .BYTE   DRV5057_DATA_HEAD_SIZE
drv5057_data_buff:  .BYTE   DRV5057_DATA_BUFF_SIZE

;**********************************************************************************************;
; @section : Code [FLASH]                                                                      ;
;**********************************************************************************************;

.CSEG

;**********************************************************************************************;
; @brief    : Initializes DRV5057 Sensor
;
; @input    : none
; @output   : none
;
; @use      : XH:XL TEMPH TEMPL
;**********************************************************************************************;
drv5057_init:       ; load pointer of data head index
                    ldi     XH, HIGH (drv5057_data_head)
                    ldi     XL, LOW  (drv5057_data_head)

                    ; reset data head index
                    clr     TEMPL                           ; set value to zero
                    st      X+, TEMPL                       ; write into head index

                    ; set data buffer to invalid
                    ser     TEMPL                           ; set value to invalid
                    ldi     TEMPH, DRV5057_DATA_BUFF_SIZE   ; get buffer size

drv5057_init_br1:   ; write invalid value
                    st      X+, TEMPL                       ; write into buffer

                    ; check for last byte to write
                    dec     TEMPH                           ; decrease number of bytes
                    brne    drv5057_init_br1                ; repeat when not all bytes has been set

                    ret

;**********************************************************************************************;
; @brief    : Reads Measured Magnetic Flux Density
;
; @param    : ARG1  :  8-bit - a length of data to receive
; @param    : XH:XL : 16-bit - a start pointer of data to receive
;
; @return   : DS(X) : memory of length ARG1
;
; @use      : YH:YL TEMPH TEMPL
;**********************************************************************************************;
drv5057_get_density:        ; load pointer of data head index
                            ldi     YH, HIGH (drv5057_data_head)
                            ldi     YL, LOW  (drv5057_data_head)

                            ; global interrupt disable
                            cli

                            ; read data head index
                            ld      TEMPL, Y                    ; get data byte from head pointer

drv5057_get_density_br1:    ; get data index multiplied by size
                            mov     TEMPH, TEMPL                ; get current index
                            lsl     TEMPH                       ; multiple by two

                            ; load pointer of data buffer
                            ldi     YH, HIGH (drv5057_data_buff)
                            ldi     YL, LOW  (drv5057_data_buff)

                            ; calculate pointer to data
                            add     YL, TEMPH
                            adc     YH, TEMPH
                            sub     YH, TEMPH

                            ; get data low byte
                            ld      TEMPH, Y+                   ; read data from buffer
                            st      X+, TEMPH                   ; write data at output pointer

                            ; get data high byte
                            ld      TEMPH, Y+                   ; read data from buffer
                            st      X+, TEMPH                   ; write data at output pointer

                            ; move data index to previous position
                            dec     TEMPL                       ; decrement current index
                            andi    TEMPL, 3                    ; remainder of division by buffer length

                            ; check for last value to get
                            dec     ARG1                        ; decrease number of values to get
                            brne    drv5057_get_density_br1     ; repeat when not all bytes has been sent

                            ; global interrupt enable
                            sei

                            ret

;**********************************************************************************************;
; @brief    : Timer/Counter B - Capture Interrupt Service Routine
;
; @use      : INT_TEMPL
;**********************************************************************************************;
tcb0_capture_isr:   ; save status register
                    in      INT_TEMPL, CPU_SREG
                    push    INT_TEMPL

                    ; save pointer register pair
                    push    XL
                    push    XH

                    ; load pointer of data index
                    ldi     XH, HIGH (drv5057_data_head)
                    ldi     XL, LOW  (drv5057_data_head)

                    ; read data index
                    ld      INT_TEMPL, X                    ; get byte from head

                    ; move data index to last position
                    inc     INT_TEMPL                       ; increment current index
                    andi    INT_TEMPL, 3                    ; remainder of division by buffer length

                    ; write data index
                    st      X+, INT_TEMPL                   ; set byte into head

                    lsl     INT_TEMPL                       ; multiple by two

                    ; calculate pointer to data
                    add     XL, INT_TEMPL
                    adc     XH, INT_TEMPL
                    sub     XH, INT_TEMPL

                    ; read measurement result low byte
                    lds     INT_TEMPL, TCB0_CCMPL           ; get data low byte
                    st      X+, INT_TEMPL                   ; store data at output pointer

                    ; read measurement result high byte
                    lds     INT_TEMPL, TCB0_CCMPH           ; get data high byte
                    st      X+, INT_TEMPL                   ; store data at output pointer

                    ; restore pointer register pair
                    pop     XH
                    pop     XL

                    ; restore status register
                    pop     INT_TEMPL
                    out     CPU_SREG, INT_TEMPL

                    reti
