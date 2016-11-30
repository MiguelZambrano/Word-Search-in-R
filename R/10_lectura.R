# Lectura de información
data <- read.csv(file = 'data/words.csv', header = FALSE, sep = ',', encoding = 'UTF-8', na.strings = '')
data <- matrix(unlist(data),nrow=length(data),byrow=TRUE)

save(data, file = paste0(parametros$RData.dir, '/data.RData'))

rm(list = ls()[ls() != 'parametros'])
gc()
