load(paste0(parametros$RData.dir, '/data.RData'))

data <- toupper(data)
data <- trimws(data)
data <- gsub("Á", "A", data)
data <- gsub("É", "E", data)
data <- gsub("Í", "I", data)
data <- gsub("Ó", "O", data)
data <- gsub("Ú", "U", data)
data[grepl('\\s', data)] <- NA

# Revisar que al menos existan cinco palabras por columna, caso contrario eliminar la columna

save(..., file = paste0(parametros$RData.dir, '/....RData'))

rm(list = ls()[ls() != 'parametros'])
