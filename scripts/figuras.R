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
## #10 ## SCATTER PLOT;
####################################################################;

    x <- c(1, 2, 3, 4, 5)
    y <- c(2, 4, 6, 8, 10)
    plot(x, y)

####################################################################;
## #20 ## BAR CHART;
####################################################################;

    data <- c(10, 20, 30, 40, 50)
    names <- c("A", "B", "C", "D", "E")
    barplot(data, names.arg=names)

####################################################################;
## #30 ## LINE CHART;
####################################################################;

    x <- c(1, 2, 3, 4, 5)
    y <- c(2, 4, 6, 8, 10)
    plot(x, y, type="l")
    
    plot_prueba <- plot(x = 1:10, y = rnorm(10), type = "l")
    saveRDS(plot_prueba, file="C:/rodrigo/project_ad_analisis_datos/r/figures/prueba_plot.RDS")

####################################################################;
## #40 ## HEAT MAP;
####################################################################;

    data <- matrix(c(1, 2, 3, 4, 5, 6, 7, 8, 9), nrow=3, ncol=3)
    heatmap(data)

####################################################################;
## #50 ## BOX PLOT;
####################################################################;

    data <- c(1, 2, 3, 4, 5)
    boxplot(data)

####################################################################;
## #60 ## HISTOGRAM;
####################################################################;

    set.seed(123)
    u1 <- runif(1000)
    
    hist(u1,freq = FALSE)
    hist(u1, breaks=2)

    ####################################################################;

    install.packages("ggplot2")
    library(ggplot2)

    set.seed(1234)
    u2 <- runif(1000)
    u2_a <- round(u2, digits = 0)
    u2_b <- round(u2, digits = 0)
    x <- cbind(u1, u2, u2_a, u2_b)

    x <- as.data.frame(x)
    
    x$u2_b <- factor(u2_b, levels = c(0,1), labels = c("hombre", "mujer"))
    
    ggplot(x, aes(u1))+geom_histogram(aes(color = u2_a, fill=u2_a, y=..density..), binwidth = 0.01)


####################################################################;
## #99 CLEAN
####################################################################;

    rm(list=ls())
