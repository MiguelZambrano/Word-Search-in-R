load(paste0(parametros$RData.dir, '/list_data.RData'))

w_search <- list()
for (i in 1:length(list_data)) {
  # Cálculo del tamaño de la matriz
  w <- unlist(list_data[i])
  l <- length(w)
  maxchar <- max(unlist(lapply(w,nchar)))
  size <- maxchar + ifelse(l <= 5,0,ifelse(l <= 10,1,2))
  size <- ifelse(size < 8,8,size)
  # Generación de la matriz vacía
  base <- matrix(rep(NA,size*size),nrow = size,ncol = size)
  
  
  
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
  
  
  # for (j in 1:) {
    tmp <- w[1]
    word <- unlist(strsplit(tmp,''))
    
    irow <- 1 # <-! variable
    icol <- 1 # <-! variable
    
    indx <- 0:(nchar(tmp) - 1)
    # indx <- -indx
    # indx <- 0
    # indy <- 0:(nchar(tmp) - 1)
    # indy <- -indy
    indy <- 0
    
    base[cbind(irow + indx, icol + indy)] <- word
  # }
    
  w_search[[i]] <- base # <- !
}

save(w_search, file = paste0(parametros$RData.dir, '/w_search.RData'))

rm(list = ls()[ls() != 'parametros'])
