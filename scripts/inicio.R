## PROJECT: ANALISIS DE DATOS
## PROGRAM: inicio.r
## PROGRAM TASK: INICIO
## AUTHOR: RODRIGO TABORDA
## AUTHOR: 
## DATE CREATEC: 2023/01/16
## DATE REVISION 1:
## DATE REVISION #:

####################################################################;
## #0 PROGRAM SETUP
####################################################################;

    rm(list=ls())

## #0.1 ## SET PATH FOR READING/SAVING DATA;

#    setwd()

### #0.2 ## INSTALL PACKAGES;
#    #SOLO ES NECESARIO INSTALARLOS UNA VEZ
#
#    install.packages("ggplot2")
#        #PAQUETE PARA GRAFICOS

### #0.3 ## CALL PACKAGES;
#    #ES NECESARIO LLAMARLOS CADA RUTINA
#
#    library(ggplot2)
#        #PAQUETE PARA GRAFICOS

####################################################################;
## #10 ## UPDATE R;
####################################################################;

    install.packages("installr")
    
    library(installr)
    
    updateR()

####################################################################;
## #99 CLEAN
####################################################################;

    rm(list=ls())
