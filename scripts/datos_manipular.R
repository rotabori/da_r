## PROJECT: ANALISIS DE DATOS
## PROGRAM: leer_datos.r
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
## #10 ## EXTRAER FILAS, COLUMNAS;
####################################################################;


# diferencia entre dataframe vector list


## #10.1 ## DATA-IN;

    anscombe <- read.table("c:/rodrigo/project_ad_analisis_datos/data/anscombe/anscombe.txt", header=TRUE, sep=",")
#    anscombe <- read.table("http://rodrigotaborda.com/ad/data/anscombe/anscombe.txt", header=TRUE, sep=",")
    attach(anscombe)
    save(anscombe,file="c:/rodrigo/project_ad_analisis_datos/data/anscombe/anscombe.Rdata")

## #10.1 ## EXTRAER FILA / COLUMNA A UN OBJETO;

    #COLUMNA
    c1 <- anscombe[,1]
    c1

    c1y3 <- anscombe[,c(1,3)]
    c1y3

    c1a3 <- anscombe[,c(1:3)]
    c1a3

    #FILA
    f1 <- anscombe[1,]
    f1
    
    f1y3 <- anscombe[c(1,3),]
    f1y3
    
    f1a3 <- anscombe[c(1:3),]
    f1a3
    
    fbut3 <- anscombe[c(-3),]

## #10.1 ## EXTRAER FILA / COLUMNA A UN DATA FRAME NUEVO;

    c12asdataframe <- as.data.frame(anscombe[,c(1,2)], drop=false)
        #drop=false ASEGURA QUE EL OBJETO SEA DATA FRAME

####################################################################;
## #20 ## VECTORES;
####################################################################;

    a <- c(1,2,3)
    b <- c(1:10)
    c <- seq(1,5, by=0.5)
    d <- rep(1:3, times=2)
    e <- rep(1:5, each=2)

    clase_tiempo <- c(30,70,50,60,50)
    sort(clase_tiempo, decreasing=FALSE)
    sort(clase_tiempo, decreasing=TRUE)
    rev(clase_tiempo)

    tareas_tiempo <- c(10,50,80,100,80)
    tiempo_tot <- clase_tiempo + tareas_tiempo

    clase_suma <- sum(clase_tiempo)

    nombre <-c ("Juan", "Camilo", "Carol", "Rodrigo")
    promedio <-c (4,4.7,4.9,3)
    requisito <-c (T,F,T,T)
    carol <- length(nombre)
    nombre3 <- nombre[3]
    promedio_menor45 <- promedio[promedio<4.5]

####################################################################;
## #20 ## MATRIX;
####################################################################;

    matriz_usuarios <- matrix(c(nombre, promedio, requisito), nrow=3, ncol=4, byrow=TRUE)

    seq1 <- seq(1:6)
    mat1 <- matrix(seq1, 2, byrow = FALSE) #no llena la matriz en filas
    mat1
    
    mat2 <- matrix(seq1, 2, byrow = TRUE) #si llena la matriz en filas
    mat2

    precios_SP500   <- c(20.5, 10.8, 55.2, 100.0)
    precios_TSLA    <- c(100, 150, 120, 180)
    precios_EC      <- c(50, 40, 45, 37)

    matriz_precios  <- matrix(c(precios_SP500, precios_TSLA, precios_EC), nrow=4, ncol=3)
    colnames(matriz_precios) <- (c("S&P500", "TESLA", "ECOPETROL"))
    rownames(matriz_precios) <- (c("2015", "2016","2017","2018"))
    matriz_precios
    matriz_precios[1,]
    matriz_precios[,1]

    promedio_SP500 <- mean(matriz_precios[,1])
    promedio_SP500

    plot(c(2015,2016,2017,2018),matriz_precios[,1], main="Precios TSLA", xlab="Años", ylab="Precio", type="b") #type="b"=point & line

####################################################################;
## #30 ## DATA FRAME;
####################################################################;

    nombre <-c ("Juan", "Camilo", "Carol", "Rodrigo")
    promedio <-c (4,4.7,4.9,3)
    requisito <-c (T,F,T,T)

    estudiantes_df <- data.frame(nombre, promedio, requisito)
    estudiantes_df$nombre
    estudiantes_df[,"nombre"]
    
    precios_df <- data.frame(matriz_precios)

####################################################################;
## #40 ## LISTA;
####################################################################;

    dfs_en_lista <- list(precios_df,estudiantes_df)
    dfs_en_lista

    dfs_en_lista[[2]][2,"promedio"]
    dfs_en_lista[[1]][1,"TESLA"]








####################################################################;
## #99 CLEAN
####################################################################;

    rm(list=ls())


