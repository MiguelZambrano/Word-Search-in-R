load(paste0(parametros$RData.dir, '/w_search.RData'))

wdinf<-paste0(parametros$work.dir, '/revista')
setwd(wdinf)

dbg<-FALSE
quiet<-TRUE

knit2pdf(input = "portada.Rnw", output = paste0('include/portada.tex'),
         quiet = quiet, encoding = 'utf8')

for (j in 1:length(w_search)) {
  knit2pdf(input = "sopas.Rnw",
       output = paste0('include/sopas_', j, '.tex'),
       quiet = quiet, encoding = 'utf8')
}

knit2pdf(input = "revista.Rnw", output = 'revista.tex', quiet = quiet, encoding = 'utf8')

setwd(parametros$work.dir)
rm(list = ls()[ls() != 'parametros'])
gc()
