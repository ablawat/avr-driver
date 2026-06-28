;**********************************************************************************************;
; @description : Texas Instruments TMP275 Header                                               ;
;**********************************************************************************************;

;**********************************************************************************************;
; @section : Include File                                                                      ;
;**********************************************************************************************;

.INCLUDE "config/driver/tmp275/tmp275-config.inc"

;**********************************************************************************************;
; @section : Local Definition                                                                  ;
;**********************************************************************************************;

; @brief Control Code
.EQU TMP275_CONTROL_CODE = 0x9

; @brief Chip Select
.EQU TMP275_CHIP_SELECT = (CONFIG_TMP275_CHIP_ADDRESS_A0 << 0) | \
                          (CONFIG_TMP275_CHIP_ADDRESS_A1 << 1) | \
                          (CONFIG_TMP275_CHIP_ADDRESS_A2 << 2)

; @brief Device Address
.EQU TMP275_DEVICE_ADDRESS = (TMP275_CONTROL_CODE << 4) | \
                             (TMP275_CHIP_SELECT  << 1)

;**********************************************************************************************;
; @section : Register Configuration                                                            ;
;**********************************************************************************************;

; CONF - Shutdown Mode Enable
.EQU CONFIG_TMP275_CONF_SD  = CONFIG_TMP275_SHUTDOWN_MODE

; CONF - Thermostat Mode Enable
.EQU CONFIG_TMP275_CONF_TM  = CONFIG_TMP275_THERMOSTAT_MODE

; CONF - Alert Output Polarity
.EQU CONFIG_TMP275_CONF_POL = CONFIG_TMP275_ALERT_POLARITY

; CONF - Fault Queue
.EQU CONFIG_TMP275_CONF_FQ  = CONFIG_TMP275_FAULT_QUEUE

; CONF - Converter Resolution
.EQU CONFIG_TMP275_CONF_RES = CONFIG_TMP275_ADC_RESOLUTION

; @brief Configuration Register
.EQU CONFIG_TMP275_CONF = (CONFIG_TMP275_CONF_SD  << TMP275_CONF_SD_BPOS ) | \
                          (CONFIG_TMP275_CONF_TM  << TMP275_CONF_TM_BPOS ) | \
                          (CONFIG_TMP275_CONF_POL << TMP275_CONF_POL_BPOS) | \
                          (CONFIG_TMP275_CONF_FQ  << TMP275_CONF_FQ_GPOS ) | \
                          (CONFIG_TMP275_CONF_RES << TMP275_CONF_RES_GPOS)

; @brief Configuration Marker
.EQU TMP275_CONFIG_DEFINE = 1
