;**********************************************************************************************;
; @description : Texas Instruments TMP275 Definition                                           ;
;**********************************************************************************************;

.IFNDEF TMP275_DEFINE
.SET    TMP275_DEFINE = 1

;**********************************************************************************************;
; @section : Include File                                                                      ;
;**********************************************************************************************;

.INCLUDE "tmp275/define/tmp275-register.inc"

.INCLUDE "macro/register.inc"
.INCLUDE "macro/config.inc"

;**********************************************************************************************;
; @section : Configuration Option Definition                                                   ;
;**********************************************************************************************;

; Pin Logic Level
.EQU TMP275_PIN_LOW  = 0
.EQU TMP275_PIN_HIGH = 1

; @brief Chip Address Input Pin Level
.EQU TMP275_CHIP_ADDRESS_PIN_LOW  = TMP275_PIN_LOW
.EQU TMP275_CHIP_ADDRESS_PIN_HIGH = TMP275_PIN_HIGH

; @brief Converter Resolution
.EQU TMP275_ADC_RESOLUTION_9BIT  = TMP275_CONF_RES_9BIT
.EQU TMP275_ADC_RESOLUTION_10BIT = TMP275_CONF_RES_10BIT
.EQU TMP275_ADC_RESOLUTION_11BIT = TMP275_CONF_RES_11BIT
.EQU TMP275_ADC_RESOLUTION_12BIT = TMP275_CONF_RES_12BIT

; @brief Fault Queue
.EQU TMP275_FAULT_QUEUE_FAULTS_1 = TMP275_CONF_FQ_1
.EQU TMP275_FAULT_QUEUE_FAULTS_2 = TMP275_CONF_FQ_2
.EQU TMP275_FAULT_QUEUE_FAULTS_4 = TMP275_CONF_FQ_4
.EQU TMP275_FAULT_QUEUE_FAULTS_6 = TMP275_CONF_FQ_6

; @brief Alert Output Polarity
.EQU TMP275_ALERT_POLARITY_ACTIVE_LOW  = TMP275_CONF_POL_LOW
.EQU TMP275_ALERT_POLARITY_ACTIVE_HIGH = TMP275_CONF_POL_HIGH

; @brief Shutdown Mode
.EQU TMP275_SHUTDOWN_MODE_DISABLED = TMP275_CONF_SD_OFF
.EQU TMP275_SHUTDOWN_MODE_ENABLED  = TMP275_CONF_SD_ON

; @brief Thermostat Mode
.EQU TMP275_THERMOSTAT_MODE_COMPARATOR = TMP275_CONF_TM_CMP
.EQU TMP275_THERMOSTAT_MODE_INTERRUPT  = TMP275_CONF_TM_INT

.ENDIF
