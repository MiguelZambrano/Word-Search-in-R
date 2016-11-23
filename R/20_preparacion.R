load(paste0(parametros$RData.dir, '/data.RData'))

data <- toupper(data)
data <- trimws(data)
data <- gsub("Á", "A", data)
data <- gsub("É", "E", data)
data <- gsub("Í", "I", data)
data <- gsub("Ó", "O", data)
data <- gsub("Ú", "U", data)
data[grepl('\\s', data)] <- NA

data <- data.frame(data)
for (j in 1:length(data)) {
  # if (!is.na(data[unlist(lapply(data[j],nchar)) > 15,j])){
    # data[unlist(lapply(data[j],nchar)) > 15,j] <- NA}
  data[duplicated(data[j]),j] <- NA
}

data <- data[colSums(!is.na(data)) >= 5]

list_data <- list()
for (i in 1:length(data)) {
  list_data[i] <- na.omit(data[i])
}

save(list_data, file = paste0(parametros$RData.dir, '/list_data.RData'))

rm(list = ls()[ls() != 'parametros'])
