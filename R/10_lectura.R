# Lectura de información
data<-read.csv(file = 'data/words.csv', sep = ',', encoding = 'UTF-8', na.strings = '')
save(encuesta, data, file = paste0(parametros$RData.dir, '/data.RData'))

rm( list = ls()[ ls() != 'parametros' ] )
