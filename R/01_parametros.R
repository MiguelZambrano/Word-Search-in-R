library(extrafont)
library(knitr)

loadfonts()
options(stringsAsFactors = FALSE)

parametros<-new.env()
parametros$work.dir<-getwd()

parametros$RData.dir<-'RData'

rm(list = ls()[ls() != 'parametros'])
