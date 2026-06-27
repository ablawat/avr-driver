;**********************************************************************************************;
; @description : Texas Instruments TMP275 Source                                               ;
;**********************************************************************************************;

;**********************************************************************************************;
; @section : Local Definition                                                                  ;
;**********************************************************************************************;

; @brief Sensor Register Address Size
.EQU TMP275_REGISTER_ADDR_SIZE = TMP275_PTR_SIZE

; @brief Sensor Register Data Size
.EQU TMP275_REGISTER_DATA_SIZE = TMP275_TEMP_SIZE

; @brief Configuration Register Write Size
.EQU TMP275_CONF_WRITE_SIZE = TMP275_PTR_SIZE + TMP275_CONF_SIZE

;**********************************************************************************************;
; @section : Data [FLASH]                                                                      ;
;**********************************************************************************************;

.DSEG

tmp275_register_addr:   .BYTE   TMP275_REGISTER_ADDR_SIZE
tmp275_register_data:   .BYTE   TMP275_REGISTER_DATA_SIZE

;**********************************************************************************************;
; @section : Code [FLASH]                                                                      ;
;**********************************************************************************************;

.CSEG

;**********************************************************************************************;
; @brief    : Initializes TMP275 Sensor
;
; @input    : none
; @output   : none
;
; @use      : XH:XL ARG[2:1:0] TEMP0
;**********************************************************************************************;
tmp275_init:    ; load pointer of register address
                ldi     XH, HIGH (tmp275_register_addr)
                ldi     XL, LOW  (tmp275_register_addr)

                ; store address of configuration register
                ldi     TEMP0, TMP275_PTR_CONF              ; get register address
                st      X+, TEMP0                           ; write into buffer

                ; store value of configuration register
                ldi     TEMP0, CONFIG_TMP275_CONF           ; get config constant
                st      X+, TEMP0                           ; write into buffer

                ; set pointer at register address
                sbiw    X, 2                                ; move address backward

                ; load write length and device address and transfer termination
                ldi     ARG0, TMP275_CONF_WRITE_SIZE        ; get write length
                ldi     ARG1, TMP275_DEVICE_ADDRESS         ; get sensor address
                ldi     ARG2, TWI_TRANSFER_STOP             ; stop a transfer

                ; send bytes into sensor
                rcall   twi0_write

                ret

;**********************************************************************************************;
; @brief    : Reads Measured Temperature
;
; @input    : XH:XL : 16-bit - a start pointer of data to read
;
; @output   : none
;
; @use      : YH:YL ARG[2:1:0] TEMP0
;**********************************************************************************************;
tmp275_get_temp:    ; save pointer of data
                    movw    Y, X                                ; write into register pair

                    ; load pointer of register address
                    ldi     XH, HIGH (tmp275_register_addr)
                    ldi     XL, LOW  (tmp275_register_addr)

                    ; store address of temperature register
                    ldi     TEMP0, TMP275_PTR_TEMP              ; get register address
                    st      X, TEMP0                            ; write into buffer

                    ; load write length and device address and transfer termination
                    ldi     ARG0, TMP275_REGISTER_ADDR_SIZE     ; get write length
                    ldi     ARG1, TMP275_DEVICE_ADDRESS         ; get sensor address
                    ldi     ARG2, TWI_TRANSFER_CONTINUE         ; do not stop a transfer

                    ; send bytes into sensor
                    rcall   twi0_write

                    ; load read length and transfer termination
                    ldi     ARG0, TMP275_TEMP_SIZE              ; get read length
                    ldi     ARG2, TWI_TRANSFER_STOP             ; stop a transfer

                    ; receive bytes from sensor
                    rcall   twi0_read

                    ; load pointer of register data
                    ldi     XH, HIGH (tmp275_register_data)
                    ldi     XL, LOW  (tmp275_register_data)

                    ; load read length
                    ldi     ARG0, TMP275_TEMP_SIZE              ; get read length

                    ; copy bytes from buffer at pointer
                    rcall   memory_copy

                    ret
