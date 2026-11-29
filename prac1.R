Write a program to distinguish between a network as a matrix, a network as an edge list, 
and a network as a sociogram (or "network graph") 
using 3 distinct networks representatives of each.

install.packages("igraph")
library(igraph)

install.packages("e1071")
install.packages("sna")
# Create and plot undirected graph
g <- graph_from_literal(1-2, 1-3, 2-3, 2-4, 3-5, 4-5, 4-6, 4-7, 5-6, 6-7)
plot(g, main = "Undirected Graph")

# (i) Number of edges
E(g)
ecount(g)      # 10

# (ii) Number of nodes
V(g)
vcount(g)      # 7

# (iii) Degree of each node
degree(g)
degree(g, mode = "in")
degree(g, mode = "out")

# (iv) Node(s) with the lowest degree
V(g)$name[degree(g) == min(degree(g))]   # "1" "7"

# (v) Adjacency list
neighbors(g, 1)
neighbors(g, 3)
neighbors(g, 5)
as_adj_list(g)

# (vi) Adjacency matrix
as_adjacency_matrix(g)

