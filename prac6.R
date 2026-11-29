library(sna)
library(igraph)
getwd()
links2 <- read.csv("C:/Users/admin/Desktop/KC MSC CS/SEM 3/Social Network Analysis/pracs/Dataset2-Media-User-Example-EDGES.csv", header = T)
library(network)
net <- as.network(links2, matrix.type = "edgelist")
eq <- equiv.clust(net)
plot(eq)


library(network)
library(sna)
# 1. Convert your edge list data frame into a network object first
net2 <- as.network(links2, directed = TRUE)
# 2. Calculate the structural distance using the network object
g.se <- sedist(net2)
# 3. Plot the metric MDS of vertex positions
plot(cmdscale(as.dist(g.se)))

library(network)
library(sna)
# 1. Ensure links2 is converted to a network object
net <- as.network(links2, directed = TRUE)
# 2. Run the equivalence clustering on the network object
eq <- equiv.clust(net)
# 3. Pass the NETWORK object (net) to the blockmodel function, NOT links2
b <- blockmodel(net, eq, k = 3)
# 4. Plot the blockmodel
plot(b)