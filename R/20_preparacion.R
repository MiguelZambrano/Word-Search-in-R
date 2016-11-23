load(paste0(parametros$RData.dir, '/data.RData'))



save(..., file = paste0(parametros$RData.dir, '/....RData'))

rm( list = ls()[ ls() != 'parametros' ] )
