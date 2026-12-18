## PROYECTO DATA ANALISIS
## MULTIVARIADO_PROBABILIDAD.R
## FECHA: 20261215 (VERSIÓN EN R DE da_stata\dofiles\multivariado_probabilidad.do)
## ACOMPAÑA A: text\multivariado_probabilidad.tex (12 distribuciones de probabilidad y distribución muestral)
## CADA DISTRIBUCIÓN: (a) FDP Y FDA, (b) EJEMPLO DEL .TEX, (c) SIMULACIÓN VS TEORÍA
## MISMA ESTRUCTURA QUE EL .DO: CADA SUBSECCIÓN ES AUTÓNOMA (CREA SUS DATOS Y FIJA SU SEMILLA).
## R Y STATA USAN GENERADORES DE NÚMEROS ALEATORIOS DISTINTOS: CON LA MISMA SEMILLA
## LOS NÚMEROS SIMULADOS NO SON IGUALES A LOS DE STATA, PERO SÍ LAS CONCLUSIONES.
## SOLO USA R BASE, EXCEPTO 15.3 (PAQUETE haven PARA LEER EL ARCHIVO .dta).

#####################################################################
## #1 ## LIMPIAR
#####################################################################

    # BORRAR DATOS Y RESULTADOS
    rm(list = ls())
    # CERRAR GRÁFICOS
    graphics.off()

#####################################################################
## #2 ## DISTRIBUCIÓN UNIFORME
#####################################################################

## #2.1 ## DISCRETA: UN DADO U{1,...,6}
    # BORRAR DATOS
    rm(list = ls())
    # SEIS VALORES: 1 A 6
    datos <- data.frame(x = 1:6)
    # FDP: f(x) = 1/6
    datos$x_fdp <- 1/6
    # FDA: F(x) = SUMA ACUMULADA DE f(x)
    datos$x_fda <- cumsum(datos$x_fdp)
    # LOS DOS GRÁFICOS JUNTOS
    par(mfrow = c(2, 1))
    # GRÁFICO FDP
    plot(datos$x, datos$x_fdp, type = "h", lwd = 2, xlab = "Dado (x)", ylab = "f(x)")
    # GRÁFICO FDA (ESCALERA)
    plot(datos$x, datos$x_fda, type = "s", xlab = "Dado (x)", ylab = "F(x)")
    par(mfrow = c(1, 1))
    # E[X] = 3.5
    summary(datos$x)
    # Var[X] = (6^2 - 1)/12 = 35/12
    (6^2 - 1)/12

## #2.2 ## DISCRETA: SIMULACIÓN DEL DADO
    # BORRAR DATOS
    rm(list = ls())
    # SEMILLA
    set.seed(123456)
    # ENTEROS 1 A 6 CON EL MISMO PESO; 1,000 OBSERVACIONES
    datos <- data.frame(dado = sample(1:6, 1000, replace = TRUE))
    # UNA BARRA POR VALOR
    barplot(table(datos$dado), xlab = "Dado", ylab = "Frecuencia")
    # PROMEDIO CERCA DE 3.5
    summary(datos$dado)

## #2.3 ## CONTINUA: ESPERA DEL BUS U(0,15)
    # LOS DOS GRÁFICOS JUNTOS
    par(mfrow = c(2, 1))
    # FDP: f(x) = 1/15
    curve(dunif(x, 0, 15), from = 0, to = 15, ylab = "f(x)")
    # FDA: F(x) = x/15
    curve(punif(x, 0, 15), from = 0, to = 15, ylab = "F(x)")
    par(mfrow = c(1, 1))
    # ESPERA ESPERADA: 15/2 = 7.5
    15/2
    # ESPERAR MÁS DE 10 MINUTOS: 1 - 10/15
    1 - 10/15
    # DESVIACIÓN ESTÁNDAR: 15/RAIZ(12)
    15/sqrt(12)

## #2.4 ## CONTINUA: SIMULACIÓN U(0,1)
    # BORRAR DATOS
    rm(list = ls())
    # SEMILLA: LOS MISMOS NÚMEROS CADA VEZ
    set.seed(123456)
    # U(0,1), LÍMITES POR DEFECTO; 1,000 OBSERVACIONES
    datos <- data.frame(u1 = runif(1000))
    # ESTADÍSTICAS
    summary(datos$u1)
    # HISTOGRAMA
    hist(datos$u1, main = "u1 = U(0,1)", xlab = "u1")
    # MISMA SEMILLA
    set.seed(123456)
    # U(0,1), LÍMITES EXPLÍCITOS
    datos$u2 <- runif(1000, min = 0, max = 1)
    # MISMA SEMILLA, MISMOS NÚMEROS: UNA LÍNEA RECTA
    plot(datos$u2, datos$u1, xlab = "u2 = U(0,1)", ylab = "u1 = U(0,1)")

## #2.5 ## CONTINUA: SIMULACIÓN U(1,5)
    # BORRAR DATOS
    rm(list = ls())
    # MISMA SEMILLA
    set.seed(123456)
    # U(1,5) CON runif(n, a, b); 1,000 OBSERVACIONES
    datos <- data.frame(u3 = runif(1000, min = 1, max = 5))
    # MISMA SEMILLA
    set.seed(123456)
    # U(a,b) A MANO: (b - a)*U(0,1) + a = (5 - 1)*U(0,1) + 1
    datos$u3a <- (5 - 1)*runif(1000) + 1
    # ESTADÍSTICAS: SON IGUALES
    summary(datos)
    # HISTOGRAMA
    hist(datos$u3, main = "u3 = U(1,5)", xlab = "u3")

#####################################################################
## #3 ## DISTRIBUCIÓN BERNOULLI
#####################################################################

## #3.1 ## FDP: COMPRA (1) O NO COMPRA (0), p = 0.3
    # BORRAR DATOS
    rm(list = ls())
    # DOS VALORES: 0 Y 1
    datos <- data.frame(x = 0:1)
    # FDP: f(0) = 0.7, f(1) = 0.3
    datos$x_fdp <- dbinom(datos$x, size = 1, prob = 0.3)
    # VER LA FDP
    datos
    # GRÁFICO FDP
    plot(datos$x, datos$x_fdp, type = "h", lwd = 2, xaxt = "n", xlab = "Compra (x)", ylab = "f(x)")
    axis(1, at = 0:1)

## #3.2 ## EJEMPLO
    # Var[X] = p(1 - p)
    0.3*0.7
    # DESVIACIÓN ESTÁNDAR
    sqrt(0.3*0.7)
    # COCIENTE p/q
    0.3/0.7

## #3.3 ## SIMULACIÓN DESDE LA UNIFORME
    # BORRAR DATOS
    rm(list = ls())
    # SEMILLA
    set.seed(123456)
    # U(0,1); 1,000 LLAMADAS
    datos <- data.frame(u = runif(1000))
    # COMPRA SI U <= 0.3
    datos$compra <- as.integer(datos$u <= 0.3)
    # PROPORCIÓN DE COMPRAS CERCA DE 0.3
    table(datos$compra)
    prop.table(table(datos$compra))

#####################################################################
## #4 ## DISTRIBUCIÓN BINOMIAL
#####################################################################

## #4.1 ## FDP Y FDA: n = 10 LLAMADAS, p = 0.3
    # BORRAR DATOS
    rm(list = ls())
    # NÚMERO DE COMPRAS: k = 0, 1, ..., 10
    datos <- data.frame(k = 0:10)
    # FDP: P(X = k)
    datos$k_fdp <- dbinom(datos$k, size = 10, prob = 0.3)
    # FDA: P(X <= k)
    datos$k_fda <- pbinom(datos$k, size = 10, prob = 0.3)
    # LOS DOS GRÁFICOS JUNTOS
    par(mfrow = c(2, 1))
    # GRÁFICO FDP
    plot(datos$k, datos$k_fdp, type = "h", lwd = 2, xlab = "Compras (k)", ylab = "f(k)")
    # GRÁFICO FDA
    plot(datos$k, datos$k_fda, type = "s", xlab = "Compras (k)", ylab = "F(k)")
    par(mfrow = c(1, 1))

## #4.2 ## EJEMPLO
    # EXACTAMENTE 3 COMPRAS: 0.267
    dbinom(3, size = 10, prob = 0.3)
    # AL MENOS UNA COMPRA: 1 - P(X = 0) = 0.972
    1 - dbinom(0, size = 10, prob = 0.3)
    # E[X] = np = 3
    10*0.3
    # Var[X] = np(1 - p) = 2.1
    10*0.3*0.7
    # TIRADOR: DOS ACIERTOS EN TRES TIROS, Bin(3, 0.7) = 0.441
    dbinom(2, size = 3, prob = 0.7)

## #4.3 ## SIMULACIÓN
    # BORRAR DATOS
    rm(list = ls())
    # SEMILLA
    set.seed(123456)
    # 1,000 ASESORES, CADA UNO HACE 10 LLAMADAS: COMPRAS EN 10 LLAMADAS
    datos <- data.frame(compras = rbinom(1000, size = 10, prob = 0.3))
    # PROMEDIO CERCA DE 3 Y VARIANZA CERCA DE 2.1
    c(media = mean(datos$compras), varianza = var(datos$compras))
    # UNA BARRA POR VALOR
    barplot(table(datos$compras), xlab = "Compras en 10 llamadas", ylab = "Frecuencia")

## #4.4 ## FORMA SEGÚN p (n = 60)
    # BORRAR DATOS
    rm(list = ls())
    # NÚMERO DE ÉXITOS: k = 0, 1, ..., 60
    datos <- data.frame(k = 0:60)
    # p = 0.25
    datos$binomial_p025 <- dbinom(datos$k, size = 60, prob = 0.25)
    # p = 0.50
    datos$binomial_p050 <- dbinom(datos$k, size = 60, prob = 0.50)
    # p = 0.75
    datos$binomial_p075 <- dbinom(datos$k, size = 60, prob = 0.75)
    # FDP; LÍNEAS EN E[X] = np = 15, 30, 45
    matplot(datos$k, datos[, c("binomial_p025", "binomial_p050", "binomial_p075")], type = "b", pch = 16, lty = 1,
            col = 1:3, xlab = "Éxitos (k)", ylab = "f(k)")
    abline(v = c(15, 30, 45), lty = 2)
    legend("top", legend = c("p = 0.25", "p = 0.50", "p = 0.75"), col = 1:3, lty = 1, horiz = TRUE, bty = "n")

#####################################################################
## #5 ## DISTRIBUCIÓN GEOMÉTRICA
#####################################################################

## #5.1 ## FDP Y FDA: LLAMADAS HASTA LA PRIMERA COMPRA, p = 0.3
    # BORRAR DATOS
    rm(list = ls())
    # LLAMADA DE LA PRIMERA COMPRA: k = 1, 2, ..., 20
    datos <- data.frame(k = 1:20)
    # FDP: (1 - p)^(k-1) p
    datos$k_fdp <- (1 - 0.3)^(datos$k - 1)*0.3
    # FDA: 1 - (1 - p)^k
    datos$k_fda <- 1 - (1 - 0.3)^datos$k
    # LOS DOS GRÁFICOS JUNTOS
    par(mfrow = c(2, 1))
    # GRÁFICO FDP
    plot(datos$k, datos$k_fdp, type = "h", lwd = 2, xlab = "Llamadas (k)", ylab = "f(k)")
    # GRÁFICO FDA
    plot(datos$k, datos$k_fda, type = "s", xlab = "Llamadas (k)", ylab = "F(k)")
    par(mfrow = c(1, 1))

## #5.2 ## EJEMPLO
    # PRIMERA COMPRA EN LA TERCERA LLAMADA: 0.147
    0.7^2*0.3
    # MÁS DE 5 LLAMADAS: 0.168
    0.7^5
    # LLAMADAS ESPERADAS: 1/p = 3.33
    1/0.3

## #5.3 ## SIMULACIÓN
    # BORRAR DATOS
    rm(list = ls())
    # SEMILLA
    set.seed(123456)
    # 1,000 ASESORES; rgeom CUENTA FRACASOS ANTES DE LA PRIMERA COMPRA: + 1 = LLAMADAS
    datos <- data.frame(llamadas = rgeom(1000, prob = 0.3) + 1)
    # PROMEDIO CERCA DE 3.33
    summary(datos$llamadas)
    # UNA BARRA POR VALOR
    barplot(table(datos$llamadas), xlab = "Llamadas hasta la primera compra", ylab = "Frecuencia")

#####################################################################
## #6 ## DISTRIBUCIÓN EXPONENCIAL
## EN R EL PARÁMETRO ES LA TASA LAMBDA = 2 (EN STATA ES LA MEDIA 1/LAMBDA = 0.5)
#####################################################################

## #6.1 ## FDP Y FDA: TIEMPO ENTRE LLAMADAS, LAMBDA = 2 POR MINUTO
    # LOS DOS GRÁFICOS JUNTOS
    par(mfrow = c(2, 1))
    # FDP
    curve(dexp(x, rate = 2), from = 0, to = 3, ylab = "f(x)")
    # FDA
    curve(pexp(x, rate = 2), from = 0, to = 3, ylab = "F(x)")
    par(mfrow = c(1, 1))

## #6.2 ## EJEMPLO
    # TIEMPO ESPERADO: 1/2 = 0.5 MINUTOS
    1/2
    # MÁS DE UN MINUTO SIN LLAMADAS: 0.135
    1 - pexp(1, rate = 2)
    # SIGUIENTE LLAMADA EN MENOS DE 15 SEGUNDOS: 0.393
    pexp(0.25, rate = 2)

## #6.3 ## SIMULACIÓN VS TEORÍA
    # BORRAR DATOS
    rm(list = ls())
    # SEMILLA
    set.seed(123456)
    # 1,000 TIEMPOS ENTRE LLAMADAS (EXPONENCIALES)
    datos <- data.frame(t = rexp(1000, rate = 2))
    # PROMEDIO CERCA DE 0.5
    summary(datos$t)
    # HISTOGRAMA CON LA FDP TEÓRICA
    hist(datos$t, freq = FALSE, main = "", xlab = "Minutos entre llamadas")
    curve(dexp(x, rate = 2), from = 0, to = 3, add = TRUE, lwd = 2)
    legend("topright", legend = c("Simulación", "Teoría"), fill = c("grey", NA), border = c("black", NA),
           lty = c(NA, 1), lwd = c(NA, 2), bty = "n")

#####################################################################
## #7 ## DISTRIBUCIÓN POISSON
#####################################################################

## #7.1 ## FDP Y FDA: LLAMADAS EN UN MINUTO, LAMBDA = 2
    # BORRAR DATOS
    rm(list = ls())
    # NÚMERO DE LLAMADAS: k = 0, 1, ..., 10
    datos <- data.frame(k = 0:10)
    # FDP: P(N = k)
    datos$k_fdp <- dpois(datos$k, lambda = 2)
    # FDA: P(N <= k)
    datos$k_fda <- ppois(datos$k, lambda = 2)
    # LOS DOS GRÁFICOS JUNTOS
    par(mfrow = c(2, 1))
    # GRÁFICO FDP
    plot(datos$k, datos$k_fdp, type = "h", lwd = 2, xlab = "Llamadas (k)", ylab = "f(k)")
    # GRÁFICO FDA
    plot(datos$k, datos$k_fda, type = "s", xlab = "Llamadas (k)", ylab = "F(k)")
    par(mfrow = c(1, 1))

## #7.2 ## EJEMPLO
    # NINGUNA LLAMADA: 0.135, IGUAL A P(T > 1) DE LA EXPONENCIAL
    dpois(0, lambda = 2)
    # EXACTAMENTE 3 LLAMADAS: 0.180
    dpois(3, lambda = 2)
    # A LO SUMO 2 LLAMADAS: 0.677
    ppois(2, lambda = 2)

## #7.3 ## SIMULACIÓN
    # BORRAR DATOS
    rm(list = ls())
    # SEMILLA
    set.seed(123456)
    # 1,000 MINUTOS: LLAMADAS POR MINUTO
    datos <- data.frame(llamadas = rpois(1000, lambda = 2))
    # PROMEDIO Y VARIANZA CERCA DE 2
    c(media = mean(datos$llamadas), varianza = var(datos$llamadas))
    # UNA BARRA POR VALOR
    barplot(table(datos$llamadas), xlab = "Llamadas en un minuto", ylab = "Frecuencia")

## #7.4 ## DE LA POISSON A LA NORMAL: LAMBDA = 120 POR HORA
    # BORRAR DATOS
    rm(list = ls())
    # LLAMADAS EN UNA HORA: k = 80, ..., 160
    datos <- data.frame(k = 80:160)
    # FDP POISSON(120)
    datos$k_pois <- dpois(datos$k, lambda = 120)
    # FDP NORMAL(120, 120)
    datos$k_norm <- dnorm(datos$k, mean = 120, sd = sqrt(120))
    # LAS DOS CASI IGUALES
    plot(datos$k, datos$k_pois, type = "h", xlab = "Llamadas en una hora (k)", ylab = "f(k)")
    lines(datos$k, datos$k_norm, lwd = 2)
    legend("topright", legend = c("Poisson", "Normal"), lty = 1, lwd = c(1, 2), bty = "n")
    # MÁS DE 140 LLAMADAS CON LA POISSON: 0.0331
    1 - ppois(140, lambda = 120)
    # MÁS DE 140 LLAMADAS CON LA NORMAL: 0.0306
    1 - pnorm((140.5 - 120)/sqrt(120))

#####################################################################
## #8 ## DISTRIBUCIÓN NORMAL
#####################################################################

## #8.1 ## FDP Y FDA: LLAMADAS POR HORA N(120, 120)
    # LOS DOS GRÁFICOS JUNTOS
    par(mfrow = c(2, 1))
    # FDP
    curve(dnorm(x, mean = 120, sd = sqrt(120)), from = 80, to = 160, ylab = "f(x)")
    # FDA
    curve(pnorm((x - 120)/sqrt(120)), from = 80, to = 160, ylab = "F(x)")
    par(mfrow = c(1, 1))

## #8.2 ## EJEMPLO
    # z = (140.5 - 120)/RAIZ(120) = 1.87
    (140.5 - 120)/sqrt(120)
    # P(Z > 1.87) = 0.031
    1 - pnorm(1.87)
    # z DEL 99% = 2.33
    qnorm(0.99)
    # CAPACIDAD PARA EL 99% DE LAS HORAS: 146
    120 + qnorm(0.99)*sqrt(120)

## #8.3 ## SIMULACIÓN N(0,1)
    # BORRAR DATOS
    rm(list = ls())
    # SEMILLA
    set.seed(123456)
    # N(0,1), PARÁMETROS POR DEFECTO; 1,000 OBSERVACIONES
    datos <- data.frame(n1 = rnorm(1000))
    # MISMA SEMILLA
    set.seed(123456)
    # N(0,1), PARÁMETROS EXPLÍCITOS (IGUAL A n1)
    datos$n2 <- rnorm(1000, mean = 0, sd = 1)
    # MISMA SEMILLA, MISMOS NÚMEROS: UNA LÍNEA RECTA
    plot(datos$n2, datos$n1, xlab = "n2 = N(0,1), igual a n1", ylab = "n1 = N(0,1)")
    # NUEVA SEMILLA
    set.seed(654321)
    # N(0,1), OTROS NÚMEROS
    datos$n3 <- rnorm(1000, mean = 0, sd = 1)
    # OTRA SEMILLA: SIN RELACIÓN
    plot(datos$n3, datos$n1, xlab = "n3 = N(0,1)", ylab = "n1 = N(0,1)")
    # HISTOGRAMA CON LA FDP TEÓRICA
    hist(datos$n3, freq = FALSE, main = "", xlab = "n3 = N(0,1)")
    curve(dnorm(x), from = -4, to = 4, add = TRUE, lwd = 2)
    legend("topright", legend = c("Simulación", "Teoría"), fill = c("grey", NA), border = c("black", NA),
           lty = c(NA, 1), lwd = c(NA, 2), bty = "n")

## #8.4 ## SUMA DE NORMALES
    # BORRAR DATOS
    rm(list = ls())
    # LAS MISMAS NORMALES DE 8.3: n1 Y n2 CON SEMILLA 123456, n3 CON SEMILLA 654321
    set.seed(123456)
    datos <- data.frame(n1 = rnorm(1000))
    set.seed(123456)
    datos$n2 <- rnorm(1000, mean = 0, sd = 1)
    set.seed(654321)
    datos$n3 <- rnorm(1000, mean = 0, sd = 1)
    # n4 = n2 + n3
    datos$n4 <- datos$n2 + datos$n3
    # VARIANZA CERCA DE 1 + 1 = 2
    c(media = mean(datos$n4), varianza = var(datos$n4))
    # TODAS LAS NORMALES, DE A PARES
    pairs(datos, lower.panel = NULL)

#####################################################################
## #9 ## DISTRIBUCIÓN LOGNORMAL
#####################################################################

## #9.1 ## FDP Y FDA: PRECIO DE APARTAMENTOS, LN(PRECIO) ~ N(6, 0.5^2)
    # LOS DOS GRÁFICOS JUNTOS
    par(mfrow = c(2, 1))
    # FDP: f(x) = NORMAL(LN x)/x; LÍNEAS EN MEDIANA (403) Y MEDIA (457)
    curve(dlnorm(x, meanlog = 6, sdlog = 0.5), from = 1, to = 1500, ylab = "f(x)")
    abline(v = c(403, 457), lty = 2)
    # FDA
    curve(plnorm(x, meanlog = 6, sdlog = 0.5), from = 1, to = 1500, ylab = "F(x)")
    par(mfrow = c(1, 1))

## #9.2 ## EJEMPLO
    # MEDIANA: e^6 = 403 MILLONES
    exp(6)
    # MEDIA: e^(6 + 0.25/2) = 457 MILLONES
    exp(6 + 0.5^2/2)
    # PRECIO MAYOR A 600 MILLONES: 0.214
    1 - pnorm((log(600) - 6)/0.5)

## #9.3 ## SIMULACIÓN
    # BORRAR DATOS
    rm(list = ls())
    # SEMILLA
    set.seed(123456)
    # 1,000 APARTAMENTOS: PRECIO = e^NORMAL
    datos <- data.frame(precio = exp(rnorm(1000, mean = 6, sd = 0.5)))
    # MEDIA MAYOR QUE LA MEDIANA
    c(media = mean(datos$precio), mediana = median(datos$precio))
    # HISTOGRAMA CON LA FDP TEÓRICA
    hist(datos$precio, freq = FALSE, breaks = 30, main = "", xlab = "Precio (Millones $ COP)")
    curve(dlnorm(x, meanlog = 6, sdlog = 0.5), from = 1, to = 1500, add = TRUE, lwd = 2)
    legend("topright", legend = c("Simulación", "Teoría"), fill = c("grey", NA), border = c("black", NA),
           lty = c(NA, 1), lwd = c(NA, 2), bty = "n")
    # LOGARITMO DEL PRECIO
    datos$precio_ln <- log(datos$precio)
    # EL LOGARITMO ES NORMAL
    hist(datos$precio_ln, freq = FALSE, main = "", xlab = "Precio (Millones $ COP) (Ln)")
    curve(dnorm(x, mean = mean(datos$precio_ln), sd = sd(datos$precio_ln)), add = TRUE, lwd = 2)

#####################################################################
## #10 ## DISTRIBUCIÓN t-STUDENT
#####################################################################

## #10.1 ## FDP: t CON 1, 2, 3 Y 15 GRADOS DE LIBERTAD, Y LA NORMAL
    curve(dt(x, df = 1), from = -4, to = 4, ylim = c(0, 0.4), col = 1, ylab = "f(x)")
    curve(dt(x, df = 2), add = TRUE, col = 2)
    curve(dt(x, df = 3), add = TRUE, col = 3)
    curve(dt(x, df = 15), add = TRUE, col = 4)
    curve(dnorm(x), add = TRUE, col = 6, lwd = 2)
    legend("topright", legend = c("gl = 1", "gl = 2", "gl = 3", "gl = 15", "N(0,1)"), col = c(1:4, 6),
           lty = 1, lwd = c(1, 1, 1, 1, 2), bty = "n")

## #10.2 ## EJEMPLO: n = 16, PROMEDIO = 5.2, s = 1.2
    # t(15; 0.975) = 2.131
    qt(0.975, df = 15)
    # LÍMITE INFERIOR: 4.56
    5.2 - qt(0.975, df = 15)*1.2/sqrt(16)
    # LÍMITE SUPERIOR: 5.84
    5.2 + qt(0.975, df = 15)*1.2/sqrt(16)
    # MARGEN CON LA NORMAL: 0.59
    1.96*1.2/sqrt(16)
    # EL MISMO INTERVALO EN UNA LÍNEA (EQUIVALE A cii means 16 5.2 1.2 DE STATA)
    5.2 + c(-1, 1)*qt(0.975, df = 16 - 1)*1.2/sqrt(16)

#####################################################################
## #11 ## DISTRIBUCIÓN CHI-CUADRADO
#####################################################################

## #11.1 ## FDP: 1, 2, 3, 10 Y 15 GRADOS DE LIBERTAD
    curve(dchisq(x, df = 1), from = 0, to = 35, ylim = c(0, 0.5), n = 501, col = 1, ylab = "f(x)")
    curve(dchisq(x, df = 2), add = TRUE, col = 2)
    curve(dchisq(x, df = 3), add = TRUE, col = 3)
    curve(dchisq(x, df = 10), add = TRUE, col = 4)
    curve(dchisq(x, df = 15), add = TRUE, col = 6)
    legend("topright", legend = c("gl = 1", "gl = 2", "gl = 3", "gl = 10", "gl = 15"), col = c(1:4, 6),
           lty = 1, bty = "n")

## #11.2 ## EJEMPLO: n = 16, s^2 = 1.44
    # PERCENTIL 2.5: 6.262
    qchisq(0.025, df = 15)
    # PERCENTIL 97.5: 27.488
    qchisq(0.975, df = 15)
    # LÍMITE INFERIOR: 0.79
    15*1.44/qchisq(0.975, df = 15)
    # LÍMITE SUPERIOR: 3.45
    15*1.44/qchisq(0.025, df = 15)

## #11.3 ## CHI-CUADRADO CON 2 GL = EXPONENCIAL CON LAMBDA = 1/2 (MEDIA 2)
    curve(dchisq(x, df = 2), from = 0, to = 10, lwd = 4, ylab = "f(x)")
    curve(dexp(x, rate = 1/2), add = TRUE, col = 2, lwd = 2)
    legend("topright", legend = c("Chi2 (2 gl)", "Exp(1/2)"), col = 1:2, lwd = c(4, 2), bty = "n")

#####################################################################
## #12 ## DISTRIBUCIÓN GAMMA
## EN R dgamma(x, shape = FORMA, rate = LAMBDA); LAMBDA = 2 (ESCALA = 1/LAMBDA = 0.5)
#####################################################################

## #12.1 ## FDP Y FDA: TIEMPO HASTA LA TERCERA LLAMADA, Gamma(3, 2)
    # LOS DOS GRÁFICOS JUNTOS
    par(mfrow = c(2, 1))
    # FDP, CON LA EXPONENCIAL (FORMA 1) PARA COMPARAR
    curve(dgamma(x, shape = 3, rate = 2), from = 0, to = 5, ylim = c(0, 2), ylab = "f(x)")
    curve(dgamma(x, shape = 1, rate = 2), add = TRUE, col = 2)
    legend("topright", legend = c("Gamma(3,2)", "Gamma(1,2) = Exp(2)"), col = 1:2, lty = 1, bty = "n")
    # FDA
    curve(pgamma(x, shape = 3, rate = 2), from = 0, to = 5, ylab = "F(x)")
    par(mfrow = c(1, 1))

## #12.2 ## EJEMPLO
    # E[T] = 3/2 = 1.5 MINUTOS
    3/2
    # Var[T] = 3/4
    3/4
    # TERCERA LLAMADA EN EL PRIMER MINUTO: 0.323
    pgamma(1, shape = 3, rate = 2)
    # LO MISMO CON LA POISSON: AL MENOS 3 LLAMADAS EN UN MINUTO
    1 - ppois(2, lambda = 2)

## #12.3 ## SIMULACIÓN VS TEORÍA
    # BORRAR DATOS
    rm(list = ls())
    # SEMILLA
    set.seed(123456)
    # 1,000 TIEMPOS GAMMA: MINUTOS HASTA LA TERCERA LLAMADA
    datos <- data.frame(t3 = rgamma(1000, shape = 3, rate = 2))
    # PROMEDIO CERCA DE 1.5 Y VARIANZA CERCA DE 0.75
    c(media = mean(datos$t3), varianza = var(datos$t3))
    # HISTOGRAMA CON LA FDP TEÓRICA
    hist(datos$t3, freq = FALSE, main = "", xlab = "Minutos hasta la tercera llamada")
    curve(dgamma(x, shape = 3, rate = 2), from = 0, to = 5, add = TRUE, lwd = 2)
    legend("topright", legend = c("Simulación", "Teoría"), fill = c("grey", NA), border = c("black", NA),
           lty = c(NA, 1), lwd = c(NA, 2), bty = "n")

#####################################################################
## #13 ## DISTRIBUCIÓN BETA
#####################################################################

## #13.1 ## FDP: A PRIORI Beta(1,1) Y A POSTERIORI Beta(8,4)
    curve(dbeta(x, 1, 1), from = 0, to = 1, ylim = c(0, 3.2), ylab = "f(p)", xlab = "p")
    curve(dbeta(x, 8, 4), add = TRUE, col = 2, lwd = 2)
    abline(v = 0.5, lty = 2)
    legend("topleft", legend = c("A priori Beta(1,1)", "A posteriori Beta(8,4)"), col = 1:2, lwd = c(1, 2), bty = "n")
    # FDA A POSTERIORI
    curve(pbeta(x, 8, 4), from = 0, to = 1, ylab = "F(p)", xlab = "p")

## #13.2 ## EJEMPLO: 7 COMPRAS EN 10 LLAMADAS
    # MEDIA A POSTERIORI: 8/12 = 0.667
    8/12
    # DESVIACIÓN ESTÁNDAR: 0.131
    sqrt(8*4/((8 + 4)^2*(8 + 4 + 1)))
    # P(p > 0.5 | DATOS) = 0.887
    1 - pbeta(0.5, 8, 4)

## #13.3 ## SIMULACIÓN DESDE DOS GAMMA: W = X/(X + Y)
    # BORRAR DATOS
    rm(list = ls())
    # SEMILLA
    set.seed(123456)
    # X ~ Gamma(8, 1); 1,000 OBSERVACIONES
    datos <- data.frame(g1 = rgamma(1000, shape = 8, rate = 1))
    # Y ~ Gamma(4, 1)
    datos$g2 <- rgamma(1000, shape = 4, rate = 1)
    # PROPORCIÓN W = X/(X + Y)
    datos$w <- datos$g1/(datos$g1 + datos$g2)
    # PROMEDIO CERCA DE 0.667
    summary(datos$w)
    # HISTOGRAMA CON LA FDP Beta(8,4)
    hist(datos$w, freq = FALSE, main = "", xlab = "W = X/(X + Y)")
    curve(dbeta(x, 8, 4), from = 0, to = 1, add = TRUE, lwd = 2)
    legend("topleft", legend = c("Simulación", "Beta(8,4)"), fill = c("grey", NA), border = c("black", NA),
           lty = c(NA, 1), lwd = c(NA, 2), bty = "n")

#####################################################################
## #14 ## OTRA DISTRIBUCIÓN: F
#####################################################################

    # DENSIDAD F CON (1,1), (2,5), (5,10) Y (10,20) GRADOS DE LIBERTAD
    curve(df(x, 1, 1), from = 0, to = 5, ylim = c(0, 1.2), n = 501, col = 1, ylab = "f(x)")
    curve(df(x, 2, 5), add = TRUE, col = 2)
    curve(df(x, 5, 10), add = TRUE, col = 3)
    curve(df(x, 10, 20), add = TRUE, col = 4)
    legend("topright", legend = c("(1,1)", "(2,5)", "(5,10)", "(10,20)"), col = 1:4, lty = 1, bty = "n")

#####################################################################
## #15 ## DISTRIBUCIÓN MUESTRAL DE LA MEDIA
#####################################################################

## #15.1 ## POBLACIÓN NORMAL N(500,150)
    # BORRAR DATOS
    rm(list = ls())
    # SEMILLA
    set.seed(71772)
    # POBLACIÓN N(500,150) DE 1,000,000
    datos <- data.frame(x_1 = rnorm(1000000, mean = 500, sd = 150))
    # PROMEDIO Y DESVIACIÓN ESTÁNDAR DE LA POBLACIÓN
    c(media = mean(datos$x_1), sd = sd(datos$x_1))
    # HISTOGRAMA DE LA POBLACIÓN
    hist(datos$x_1, main = "Población", xlab = "Población N(500,150)")
    # ORDEN ALEATORIO
    datos$aux_u <- runif(nrow(datos))
    # ORDENAR AL AZAR
    datos <- datos[order(datos$aux_u), ]
    # 5,000 MUESTRAS DE 200 OBSERVACIONES (SIN REEMPLAZO)
    datos$muestra_id <- rep(1:5000, length.out = nrow(datos))
    # UNA FILA POR MUESTRA CON SU PROMEDIO
    muestras <- aggregate(x_1 ~ muestra_id, data = datos, FUN = mean)
    names(muestras)[2] <- "muestra_media"
    # HISTOGRAMA DE LOS PROMEDIOS
    hist(muestras$muestra_media, main = "Promedios muestrales", xlab = "Promedio de la muestra")
    # SD DE LOS PROMEDIOS CERCA DE 150 / RAIZ(200) = 10.6
    c(media = mean(muestras$muestra_media), sd = sd(muestras$muestra_media))

## #15.2 ## POBLACIÓN UNIFORME U(0,1)
    # BORRAR DATOS
    rm(list = ls())
    # SEMILLA
    set.seed(71772)
    # POBLACIÓN U(0,1) DE 1,000,000
    datos <- data.frame(x_1 = runif(1000000))
    # PROMEDIO Y DESVIACIÓN ESTÁNDAR DE LA POBLACIÓN
    c(media = mean(datos$x_1), sd = sd(datos$x_1))
    # HISTOGRAMA DE LA POBLACIÓN
    hist(datos$x_1, main = "Población", xlab = "Población U(0,1)")
    # ORDEN ALEATORIO
    datos$aux_u <- runif(nrow(datos))
    # ORDENAR AL AZAR
    datos <- datos[order(datos$aux_u), ]
    # 5,000 MUESTRAS DE 200 OBSERVACIONES (SIN REEMPLAZO)
    datos$muestra_id <- rep(1:5000, length.out = nrow(datos))
    # UNA FILA POR MUESTRA CON SU PROMEDIO
    muestras <- aggregate(x_1 ~ muestra_id, data = datos, FUN = mean)
    names(muestras)[2] <- "muestra_media"
    # HISTOGRAMA DE LOS PROMEDIOS: NORMAL AUNQUE LA POBLACIÓN ES UNIFORME
    hist(muestras$muestra_media, main = "Promedios muestrales", xlab = "Promedio de la muestra")
    # PROMEDIO Y DESVIACIÓN ESTÁNDAR DE LOS PROMEDIOS
    c(media = mean(muestras$muestra_media), sd = sd(muestras$muestra_media))

## #15.3 ## DATOS REALES: ESTATURA DE ESTUDIANTES
    # BORRAR DATOS
    rm(list = ls())
    # PAQUETE PARA LEER ARCHIVOS DE STATA (SOLO ES NECESARIO INSTALARLO UNA VEZ)
    # install.packages("haven")
    library(haven)
    # ENCUESTA DE ESTUDIANTES
    datos <- read_dta("http://rodrigotaborda.com/ad/data/ee/encuesta_estudiantes_202yxx_old.dta")
    # ESTATURA Y GÉNERO
    datos <- as.data.frame(datos[, c("estatura", "genero_num")])
    datos <- datos[!is.na(datos$estatura) & !is.na(datos$genero_num), ]
    # ESTATURA POR GÉNERO
    aggregate(estatura ~ genero_num, data = datos, FUN = function(v) c(media = mean(v), sd = sd(v), n = length(v)))
    # HISTOGRAMA DE LA ESTATURA
    hist(datos$estatura, main = "Estatura", xlab = "Estatura")
    # HISTOGRAMAS SUPERPUESTOS POR GÉNERO
    cortes <- pretty(range(datos$estatura), 20)
    hist(datos$estatura[datos$genero_num == 0], breaks = cortes, col = rgb(0, 0, 1, 0.5), main = "", xlab = "Estatura")
    hist(datos$estatura[datos$genero_num == 1], breaks = cortes, col = rgb(1, 0, 0, 0.5), add = TRUE)
    legend("topright", legend = c("Hombre", "Mujer"), fill = c(rgb(0, 0, 1, 0.5), rgb(1, 0, 0, 0.5)), bty = "n")
    # SEMILLA: LAS MISMAS MUESTRAS CADA VEZ
    set.seed(123456)
    # ORDEN ALEATORIO DENTRO DE CADA GÉNERO
    datos$aux_u <- runif(nrow(datos))
    # ORDENAR POR GÉNERO Y AL AZAR
    datos <- datos[order(datos$genero_num, datos$aux_u), ]
    # 125 MUESTRAS
    datos$muestra_id <- rep(1:125, length.out = nrow(datos))
    # UNA FILA POR MUESTRA Y GÉNERO CON SU PROMEDIO
    muestras <- aggregate(estatura ~ muestra_id + genero_num, data = datos, FUN = mean)
    names(muestras)[3] <- "estatura_media"
    # PROMEDIOS MUESTRALES POR GÉNERO
    aggregate(estatura_media ~ genero_num, data = muestras, FUN = function(v) c(media = mean(v), sd = sd(v), n = length(v)))
    # DENSIDADES DE LOS PROMEDIOS POR GÉNERO
    d0 <- density(muestras$estatura_media[muestras$genero_num == 0])
    d1 <- density(muestras$estatura_media[muestras$genero_num == 1])
    plot(d0, xlim = range(d0$x, d1$x), ylim = c(0, max(d0$y, d1$y)), main = "", xlab = "Promedio de la muestra (estatura)", col = "blue")
    lines(d1, col = "red")
    legend("topright", legend = c("Hombre", "Mujer"), col = c("blue", "red"), lty = 1, bty = "n")

#####################################################################
