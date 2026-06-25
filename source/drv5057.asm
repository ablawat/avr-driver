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
; @use      : XH:XL TEMP1:TEMP0
;**********************************************************************************************;
drv5057_init:       ; load pointer of data head index
                    ldi     XH, HIGH (drv5057_data_head)
                    ldi     XL, LOW  (drv5057_data_head)

                    ; reset data head index
                    clr     TEMP0                           ; set value to zero
                    st      X+, TEMP0                       ; write into head index

                    ; set data buffer to invalid
                    ser     TEMP0                           ; set value to invalid
                    ldi     TEMP1, DRV5057_DATA_BUFF_SIZE   ; get buffer size

drv5057_init_br1:   ; write invalid value
                    st      X+, TEMP0                       ; write into buffer

                    ; check for last byte to write
                    dec     TEMP1                           ; decrease number of bytes
                    brne    drv5057_init_br1                ; repeat when not all bytes has been set

                    ret

;**********************************************************************************************;
; @brief    : Reads Measured Magnetic Flux Density
;
; @param    : XH:XL : 16-bit - a start pointer of data to receive
; @param    : ARG0  :  8-bit - a length of data to receive
;
; @return   : DS(X) : memory of length ARG1
;
; @use      : YH:YL TEMP1:TEMP0
;**********************************************************************************************;
drv5057_get_density:        ; load pointer of data head index
                            ldi     YH, HIGH (drv5057_data_head)
                            ldi     YL, LOW  (drv5057_data_head)

                            ; global interrupt disable
                            cli

                            ; read data head index
                            ld      TEMP0, Y                    ; get data byte from head pointer

drv5057_get_density_br1:    ; get data index multiplied by size
                            mov     TEMP1, TEMP0                ; get current index
                            lsl     TEMP1                       ; multiple by two

                            ; load pointer of data buffer
                            ldi     YH, HIGH (drv5057_data_buff)
                            ldi     YL, LOW  (drv5057_data_buff)

                            ; calculate pointer to data
                            add     YL, TEMP1
                            adc     YH, TEMP1
                            sub     YH, TEMP1

                            ; get data low byte
                            ld      TEMP1, Y+                   ; read data from buffer
                            st      X+, TEMP1                   ; write data at output pointer

                            ; get data high byte
                            ld      TEMP1, Y+                   ; read data from buffer
                            st      X+, TEMP1                   ; write data at output pointer

                            ; move data index to previous position
                            dec     TEMP0                       ; decrement current index
                            andi    TEMP0, 3                    ; remainder of division by buffer length

                            ; check for last value to get
                            dec     ARG0                        ; decrease number of values to get
                            brne    drv5057_get_density_br1     ; repeat when not all bytes has been sent

                            ; global interrupt enable
                            sei

                            ret

;**********************************************************************************************;
; @brief    : Timer/Counter B - Capture Interrupt Service Routine
;
; @use      : XH:XL TEMP0
;**********************************************************************************************;
TCB_CAPTURE_ISR_NAME(0):    ; save temporary register
                            push    TEMP0

                            ; save status register
                            in      TEMP0, CPU_SREG
                            push    TEMP0

                            ; save pointer register pair
                            push    XL
                            push    XH

                            ; load pointer of data index
                            ldi     XH, HIGH (drv5057_data_head)
                            ldi     XL, LOW  (drv5057_data_head)

                            ; read data index
                            ld      TEMP0, X                    ; get byte from head

                            ; move data index to last position
                            inc     TEMP0                       ; increment current index
                            andi    TEMP0, 3                    ; remainder of division by buffer length

                            ; write data index
                            st      X+, TEMP0                   ; set byte into head

                            lsl     TEMP0                       ; multiple by two

                            ; calculate pointer to data
                            add     XL, TEMP0
                            adc     XH, TEMP0
                            sub     XH, TEMP0

                            ; read measurement result low byte
                            lds     TEMP0, TCB0_CCMPL           ; get data low byte
                            st      X+, TEMP0                   ; store data at output pointer

                            ; read measurement result high byte
                            lds     TEMP0, TCB0_CCMPH           ; get data high byte
                            st      X+, TEMP0                   ; store data at output pointer

                            ; restore pointer register pair
                            pop     XH
                            pop     XL

                            ; restore status register
                            pop     TEMP0
                            out     CPU_SREG, TEMP0

                            ; restore temporary register
                            pop     TEMP0

                            reti
