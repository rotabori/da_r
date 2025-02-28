## PROJECT: ANALISIS DE DATOS
## PROGRAM: datos_exportar.r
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
## #10 ## DATOS EXPORTAR EXCEL;
####################################################################;

    #MTCARS R-system dataset
    dataset_r <- mtcars 

    install.packages("rio")
    install.packages("data.table")
    library(rio)
    export(dataset_r,"C:/rodrigo/project_ad_analisis_datos/r/mtcars.xlsx")

####################################################################;
## #20 ## DATOS EXPORTAR CSV;
####################################################################;

    #MTCARS R-system dataset
    dataset_r <- mtcars 

    write.csv(dataset_r, file = "C:/rodrigo/project_ad_analisis_datos/r/mtcars.csv", row.names = FALSE)

####################################################################;
## #30 ## DATOS EXPORTAR R;
####################################################################;

    #MTCARS R-system dataset
    dataset_r <- mtcars 

    save(dataset_r, file = "C:/rodrigo/project_ad_analisis_datos/r/mtcars.Rdata")














####################################################################;
## #99 CLEAN
####################################################################;

    rm(list=ls())



# manipular datos

primer columna: c1 <- anscombe[,1]
primer fila: f1 <- anscombe[1,]

