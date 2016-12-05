load(paste0(parametros$RData.dir, '/list_data.RData'))

# Función para colocar palabras según coordenadas y dirección---------------------------------------
coloca <- function (x,y,dir,palabra,base,size=size){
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
  if (all(x0+dirx <= size & x0+dirx >= 1) & all(y0+diry <= size & y0+diry >= 1)){
    if (all(unlist(strsplit(palabra,''))==base[cbind(x + dirx, y + diry)],na.rm = TRUE)){
      base[cbind(x + dirx, y + diry)] <- unlist(strsplit(palabra,''))
      return(base)
    }
  }
  return(FALSE)
}

w_search <- list()
for (i in 1:length(list_data)) {
  # Cálculo del tamaño de la matriz (mínimo 8, máximo 16, ------------------------------------------
  # todas las posiciones iniciales para las palabras son factibles)
  w <- unlist(list_data[i])
  l <- length(w)
  maxchar <- max(unlist(lapply(w,nchar)))
  size <- maxchar + ifelse(l <= 5,2,ifelse(l <= 10,4,6))
  size <- ifelse(size < 8,8,ifelse(size <= 20,size,20))
  # Generación de la matriz vacía
  base <- matrix(rep(NA,size*size),nrow = size,ncol = size)
  # Ciclo para cada palabra-------------------------------------------------------------------------
  for (k in w) {
    # Generar posición
    logi <- TRUE
    while (logi){
      x0 <- sample(1:size,1)
      y0 <- sample(1:size,1)
      # Elegir dirección aleatoria y almacenear el orden de las direcciones
      dir <- sample(1:8,8)
      for (l in dir){
        if (!is.logical(coloca(x0,y0,l,k,base,size))){
          base <- coloca(x0,y0,l,k,base,size)
          logi <- FALSE
          break}
        else {logi <- TRUE}
      }
    }
  }
  # Crear distribución de caracteres aleatorios para rellenar la matriz-----------------------------
  blanco <- sum(is.na(base))
  wsw <- paste(w, collapse = '')
  c <- names(table(unlist(strsplit(wsw,'')))[table(unlist(strsplit(wsw,''))) > 2])
  ll <- length(c)
  dict <- unique(c(c,LETTERS))
  lml <- length(LETTERS) - ll
  b <- rep((0.65)*(1/length(LETTERS)),lml)
  a <- rep((1 - sum(b))/ll,ll)
  prob <- c(a,b)
  relleno <- sample(dict,blanco,replace = TRUE,prob = prob)
  base[is.na(base)] <- relleno
  
  w_search[[i]]<- list(lista = w, base = base)
}

save(w_search, file = paste0(parametros$RData.dir, '/w_search.RData'))

rm(list = ls()[ls() != 'parametros'])
gc()
