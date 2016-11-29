# Sopa de letras -----------------------------------------------------------------------------------
library( data.table )

D<-2
dim<-c(8,8)

sopa<-c( 'gato', 'perro', 'oso', 'liron' )
N<-length( sopa )

S<-data.table()
for ( i in 1:N ) {
  p<-sapply( dim, function( d ) sample( 1:d, 1 )  )
  d<-sample( -1:1, 2 )
  
  M<-nchar( sopa[i] )
  P<-length( S )
  
  if ( i == 1 ) {
    
    S<-data.table( t( sapply( 0:(M-1), function(k) p + d * k ) ) )
    S<-cbind( S, unlist( strsplit( sopa[i], '' ) ) )
    
  } else {
    
    for ( j in 1:M ) {
      L<-substr( sopa[i], j, j )
      
      for ( k in 1:P ) {
        S[[i]]<-c( S[[i]], list( p, L ) )
      }
      
    }
  
  }
}

