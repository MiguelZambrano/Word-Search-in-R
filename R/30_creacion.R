load(paste0(parametros$RData.dir, '/list_data.RData'))

w_search <- list()
for (i in 1:length(list_data)) {
  w <- unlist(list_data[i])
  l <- length(w)
  mchar <- max(unlist(lapply(w,nchar)))
  
  
}

save(w_search, file = paste0(parametros$RData.dir, '/w_search.RData'))

rm(list = ls()[ls() != 'parametros'])
