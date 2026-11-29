i <- graph_from_literal(A-+B, A-+C, B++C, C-+D, D-+A)
plot(i, main = "Directed Graph")

# (i) Number of edges
E(i)
ecount(i)

# (ii) Number of nodes
V(i)
vcount(i)

# (iii) Degree of each node
degree(i)
degree(i, mode = "in")
degree(i, mode = "out")

# (iv) Node(s) with the lowest degree
V(i)$name[degree(i) == min(degree(i))]

# (v) Adjacency list
neighbors(i, "A")
neighbors(i, "B")
neighbors(i, "C")
as_adj_list(i)

# (vi) Matrix of the graph
as_adjacency_matrix(i)
