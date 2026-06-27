;**********************************************************************************************;
; @description : Texas Instruments TMP275                                                      ;
;**********************************************************************************************;

.IFNDEF TMP275_REGISTER
.SET    TMP275_REGISTER = 1

; USART Registers Offset
.EQU USART_OFFSET = 32

;**********************************************************************************************;
; @section : PTR - Pointer                                                                     ;
;**********************************************************************************************;

; PTR - Register Address
.equ TMP275_PTR_TEMP  = 0 ; temperature
.equ TMP275_PTR_CONF  = 1 ; configuration
.equ TMP275_PTR_TLIML = 2 ; temperature limit low
.equ TMP275_PTR_TLIMH = 3 ; temperature limit high

; @brief Pointer Register Size
.EQU TMP275_PTR_SIZE = 1

;**********************************************************************************************;
; @section : TEMP - Temperature                                                                ;
;**********************************************************************************************;

; @brief Temperature Register Size
.EQU TMP275_TEMP_SIZE = 2

;**********************************************************************************************;
; @section : CONF - Configuration                                                              ;
;**********************************************************************************************;

; CONF - Shutdown Mode Enable
.EQU TMP275_CONF_SD_OFF = 0
.EQU TMP275_CONF_SD_ON  = 1

; CONF - Shutdown Mode Enable - Bit Position
.EQU TMP275_CONF_SD_BPOS = 0

; CONF - Thermostat Mode Enable
.EQU TMP275_CONF_TM_CMP = 0 ; mode comparator
.EQU TMP275_CONF_TM_INT = 1 ; mode interrupt

; CONF - Thermostat Mode Enable - Bit Position
.EQU TMP275_CONF_TM_BPOS = 1

; CONF - Alert Output Polarity
.EQU TMP275_CONF_POL_LOW  = 0
.EQU TMP275_CONF_POL_HIGH = 1

; CONF - Alert Output Polarity - Bit Position
.EQU TMP275_CONF_POL_BPOS = 2

; CONF - Fault Queue
.equ TMP275_CONF_FQ_1 = 0 ; 1 consecutive fault
.equ TMP275_CONF_FQ_2 = 1 ; 2 consecutive faults
.equ TMP275_CONF_FQ_4 = 2 ; 4 consecutive faults
.equ TMP275_CONF_FQ_6 = 3 ; 6 consecutive faults

; CONF - Fault Queue - Group Position
.EQU TMP275_CONF_FQ_GPOS = 3

; CONF - Converter Resolution
.equ TMP275_CONF_RES_9BIT  = 0 ;  9 bits
.equ TMP275_CONF_RES_10BIT = 1 ; 10 bits
.equ TMP275_CONF_RES_11BIT = 2 ; 11 bits
.equ TMP275_CONF_RES_12BIT = 3 ; 12 bits

; CONF - Converter Resolution - Group Position
.EQU TMP275_CONF_RES_GPOS = 5

; CONF - One-Shot
.EQU TMP275_CONF_OS_ON = 1

; CONF - One-Shot - Bit Position
.EQU TMP275_CONF_OS_BPOS = 7

; @brief Configuration Register Size
.EQU TMP275_CONF_SIZE = 1

;**********************************************************************************************;
; @section : TLIML - Temperature Limit Low                                                     ;
;**********************************************************************************************;

;**********************************************************************************************;
; @section : TLIMH - Temperature Limit High                                                    ;
;**********************************************************************************************;

.ENDIF
