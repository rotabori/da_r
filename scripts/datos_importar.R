## PROJECT: ANALISIS DE DATOS
## PROGRAM: datos_leer.r
## PROGRAM TASK: LEER DATOS
## AUTHOR: RODRIGO TABORDA
## AUTHOR: 
## DATE CREATEC: 2023/02/16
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
## #10 ## DATOS FORMATO PLANO;
####################################################################;

## #10.1 ## DATA-IN;

    anscombe <- read.table("c:/rodrigo/project_ad_analisis_datos/data/anscombe/anscombe.txt", header=TRUE, sep=",")
#    anscombe <- read.table("http://rodrigotaborda.com/ad/data/anscombe/anscombe.txt", header=TRUE, sep=",")
    attach(anscombe)
    names(anscombe) #VER NOMBRES DE VARIABLES
    save(anscombe,file="c:/rodrigo/project_ad_analisis_datos/data/anscombe/anscombe.Rdata")
    plot(x1,y1)

####################################################################;
## #20 ## DATOS FORMATO SEPARADO POR COMAS;
####################################################################;

## #20.1 ## DATA-IN;

    anscombe <- read.csv("c:/rodrigo/project_ad_analisis_datos/data/anscombe/anscombe.csv", header=TRUE)
#    anscombe <- read.csv("http://rodrigotaborda.com/ad/data/anscombe/anscombe.csv", header=TRUE)
    attach(anscombe)
    save(anscombe,file="c:/rodrigo/project_ad_analisis_datos/data/anscombe/anscombe.Rdata")
    plot(x1,y1)

####################################################################;
## #30 ## DATOS FORMATO EXCEL XLS;
####################################################################;

## #30.1 ## DATA-IN;

    install.packages("readxl")
    install.packages("cellranger")
    install.packages("magrittr")
    install.packages("glue")
    install.packages("utf8")
    install.packages("pkgconfig")
    library(readxl)
    anscombe <- read_excel("c:/rodrigo/project_ad_analisis_datos/data/anscombe/anscombe.xls")
#    anscombe <- read_excel("http://rodrigotaborda.com/ad/data/anscombe/anscombe.xls")  #ESTE COMANDO NO FUNCIONÓ
    attach(anscombe)
    save(anscombe,file="c:/rodrigo/project_ad_analisis_datos/data/anscombe/anscombe.Rdata")
    plot(x1,y1)

####################################################################;
## #40 ## DATOS FORMATO EXCEL STATA / SPSS / SAS;
####################################################################;

## #40.1 ## DATA-IN;

    install.packages("haven")
    install.packages("readr")
    install.packages("R6")
    install.packages("curl")
    library(haven)
    anscombe <- read_dta("c:/rodrigo/project_ad_analisis_datos/data/anscombe/anscombe.dta")
#    anscombe <- read_dta("http://rodrigotaborda.com/ad/data/anscombe/anscombe.dta")
    attach(anscombe)
    save(anscombe,file="c:/rodrigo/project_ad_analisis_datos/data/anscombe/anscombe.Rdata")
    plot(x1,y1)

####################################################################;
## #50 ## DATOS FORMATO R;
####################################################################;

## #50.0 ## DATA-IN;

    load("c:/rodrigo/project_ad_analisis_datos/data/anscombe/anscombe.Rdata")
#    load("http://rodrigotaborda.com/ad/data/anscombe/anscombe.csv")
    attach(anscombe)
    plot(anscombe$x1,anscombe$y1)

####################################################################;
## #50 ## INGRESAR DATOS MANUALMENTE;
####################################################################;

## #50.0 ## DATA-IN;
    #PAQUETE PARA ETIQUETAS DE VALORES Y VARIABLES (TODAVIA NO FUNCIONA)

    df <- data.frame( c( 183, 85, 40), c( 175, 76, 35), c( 178, 79, 38 ))
    names(df) <- c("h", "w", "a")

####################################################################;
## #60 ## SIMULAR;
####################################################################;

## #60.0 ## DATA-IN;

    set.seed(123)
    u1 <- runif(1000)

    set.seed(1234)
    u2 <- runif(1000)

    u2_a <- round(u2, digits = 0)

    x <- cbind(u1, u2, u2_a)
    x <- as.data.frame(x)







####################################################################;
## #99 CLEAN
####################################################################;

    rm(list=ls())

