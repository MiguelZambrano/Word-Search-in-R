load(paste0(parametros$RData.dir, '/list_data.RData'))

w_search <- list()
for (i in 1:length(list_data)) {
  w <- unlist(list_data[i])
  l <- length(w)
  maxchar <- max(unlist(lapply(w,nchar)))
  size <- maxchar + ifelse(l<=5,0,ifelse(l<=10,1,2))
  size <- ifelse(size < 8,8,size)
  base <- matrix(sample(LETTERS,size*size,replace = TRUE),nrow = size,ncol = size) 
  # Se podría mejorar poniendo una mayor proporción de las letras que se encuentran 
  # en el juego de palabras
}

save(w_search, file = paste0(parametros$RData.dir, '/w_search.RData'))

rm(list = ls()[ls() != 'parametros'])
