library(igraph)
a <- matrix(c(1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 
              0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 
              0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1), 9, 4)
print(a)
svd(a)

  
### Practical 9: Hamming Window / Distance
library(e1071)
x <- c(0, 0, 0, 0)
y <- c(0, 1, 0, 1)
z <- c(1, 0, 1, 1)
w <- c(0, 1, 1, 1)
hamming.distance(x, y)
hamming.distance(y, z)
hamming.distance(y, w)
hamming.distance(z, w)
hamming.distance(x, w)
hamming.distance(x, z)