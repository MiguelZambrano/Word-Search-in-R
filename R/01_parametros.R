library(knitr)
library(xtable)

options(stringsAsFactors = FALSE)
parametros<-new.env()
parametros$work.dir<-getwd()

parametros$RData.dir<-'RData'

rm(list = ls()[ls() != 'parametros'])
gc()
