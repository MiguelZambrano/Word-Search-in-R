load(paste0(parametros$RData.dir, '/list_data.RData'))

# Función para colocar palabras según coordenadas y dirección
coloca <- function (x,y,dir,palabra,base){
  if (dir == 1) {dx <-  1; dy <-  0}
  if (dir == 2) {dx <-  1; dy <- -1}
  if (dir == 3) {dx <-  0; dy <-  1}
  if (dir == 4) {dx <-  0; dy <- -1}
  if (dir == 5) {dx <-  1; dy <-  1}
  if (dir == 6) {dx <- -1; dy <-  0}
  if (dir == 7) {dx <- -1; dy <-  1}
  if (dir == 8) {dx <- -1; dy <- -1}
  ind <- 0:(nchar(palabra)-1)
  dirx <- dx*ind
  diry <- dy*ind
  if (all(palabra!=base[cbind(x + dirx, y + diry)],na.rm = TRUE)){
    base[cbind(x + dirx, y + diry)] <- palabra
    return(base)
  }
  return(FALSE)
}

w_search <- list()
for (i in 1:length(list_data)) {
  # Cálculo del tamaño de la matriz (mínimo 8, máximo 16, 
  # todas las posiciones iniciales para las palabras son factibles)
  w <- unlist(list_data[i])
  l <- length(w)
  maxchar <- max(unlist(lapply(w,nchar)))
  size <- maxchar + ifelse(l <= 5,1,ifelse(l <= 10,2,3))
  size <- ifelse(size < 8,8,ifelse(size <= 16,size,16))
  # Generación de la matriz vacía
  base <- matrix(rep(NA,size*size),nrow = size,ncol = size)
  # Ciclo para cada palabra
  # for (k in 1:w) {
  k <- 1 # <-! Quitar!
    # Generar posición
    x0 <- sample(1:size,1)
    y0 <- sample(1:size,1)
    # Elegir dirección aleatoria y almacenear el orden de las direcciones
    dir <- sample(1:8,8)
    # Verificar si la palabra entra en la matriz
    
    # Verificar si no hay inconsistencias

    
  # Crear distribución de caracteres aleatorios para rellenar la matriz
  wsw <- paste(w, collapse = '')
  c <- names(table(unlist(strsplit(wsw,'')))[table(unlist(strsplit(wsw,''))) > 2])
  ll <- length(c)
  dict <- unique(c(c,LETTERS))
  lml <- length(LETTERS) - ll
  b <- rep((0.65)*(1/length(LETTERS)),lml)
  a <- rep((1 - sum(b))/ll,ll)
  prob <- c(a,b)
  

  # Generación de la matriz con la distribución de caracteres aleatorios generada
  # base <- matrix(sample(dict,size*size,replace = TRUE,prob = prob),nrow = size,ncol = size) 
  
}

save(w_search, file = paste0(parametros$RData.dir, '/w_search.RData'))

rm(list = ls()[ls() != 'parametros'])
