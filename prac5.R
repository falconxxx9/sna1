Write a program to distinguish between a network as a matrix, 
a network as an edge list, and a network as a sociogram (or "network graph") 
using 3 distinct networks representatives of each.

# Define directed social network using graph_from_literal()
ng <- graph_from_literal(
  Aarav++Gaurav,
  Gaurav-+Bharat,
  Bharat-+Esha,
  Esha++Farhan,
  Charu-+Aarav,
  Charu-+Esha,
  Charu++Deepak,
  Charu++Bharat,
  Deepak++Aarav,
  Deepak++Bharat
)
# 1. Network as a Matrix (sparse & dense adjacency matrices)
as_adjacency_matrix(ng)
as.matrix(as_adjacency_matrix(ng, sparse = FALSE))

# 2. Network as an Edge List
E(ng)
as_edgelist(ng, names = TRUE)

plot(ng)


# Example of a distinct network created directly from an edge list data frame
edges_df <- data.frame(
  from = c("Aarav", "Gaurav", "Bharat", "Esha", "Charu", "Deepak"),
  to   = c("Gaurav", "Bharat", "Esha", "Farhan", "Aarav", "Bharat"),
  stringsAsFactors = FALSE
)

g_edgelist <- graph_from_data_frame(edges_df, directed = TRUE)
as_edgelist(g_edgelist)


# 3. Network as a Sociogram
plot(
  ng,
  layout = layout_with_fr(ng),
  vertex.size = 25,
  vertex.label.cex = 0.9,
  edge.arrow.size = 0.6,
  main = "Sociogram of Social Network (ng)"
)

