;**********************************************************************************************;
; @description : Texas Instruments DRV5057 Definition                                          ;
;**********************************************************************************************;

.IFNDEF DRV5057_DEFINE
.SET    DRV5057_DEFINE = 1

;**********************************************************************************************;
; @section : Include File                                                                      ;
;**********************************************************************************************;

.INCLUDE "macro/registers.inc"
.INCLUDE "macro/config.inc"

;**********************************************************************************************;
; @section : Configuration Option Definition                                                   ;
;**********************************************************************************************;

; @brief Device Sensitivity Version
.EQU DRV5057_SENSITIVITY_VERSION_A1Z1 = 0
.EQU DRV5057_SENSITIVITY_VERSION_A2Z2 = 1
.EQU DRV5057_SENSITIVITY_VERSION_A3Z3 = 2
.EQU DRV5057_SENSITIVITY_VERSION_A4Z4 = 3

.ENDIF
