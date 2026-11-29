For a given network find the following:
(i) Length of the shortest path from a given node to another node;
(ii) the density of the graph;


# Create weighted adjacency matrix
matt <- as.matrix(read.table(text = "node A B C D
A 7 5 0 0
B 7 0 0 2
C 0 6 0 0
D 4 0 1 0", header = TRUE))

# Assign row and column names and clean any NAs
nodes <- matt[, 1]
matt <- matt[, -1]
colnames(matt) <- rownames(matt) <- nodes
matt[is.na(matt)] <- 0

# Build weighted directed graph
g <- graph_from_adjacency_matrix(matt, weighted = TRUE)

# Plot graph and plot with edge weights
plot(g, main = "Weighted Directed Graph")
plot(g, edge.label = E(g)$weight, main = "Weighted Directed Graph (Edge Weights)")

# All-pairs shortest path lengths using Dijkstra's algorithm
s.paths <- shortest.paths(g, algorithm = "dijkstra")
print(s.paths)

# Shortest path length from a specific node to another node (e.g., A to B)
shortest.paths(g, v = "A", to = "B")


d = edge_density(g)
d

