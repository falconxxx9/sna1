person_committee <- data.frame(
  Admission = c(1, 1, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1),
  Sport     = c(1, 0, 1, 1, 0, 1, 0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0),
  Exam      = c(0, 1, 1, 1, 0, 0, 1, 0, 1, 1, 1, 1, 0, 0, 0, 1, 1, 1, 1, 0),
  row.names = c(
    "Aarav", "Priya", "Rahul", "Sneha", "Amit",
    "Neha", "Rohan", "Ananya", "Vikram", "Pooja",
    "Karan", "Isha", "Arjun", "Meera", "Kabir",
    "Diya", "Aditya", "Kavya", "Ishaan", "Riya"
  )
)

write.csv(person_committee, "data.csv")
person_committee <- read.csv("data.csv", row.names = 1)


g_bipartite <- graph_from_biadjacency_matrix(
as.matrix(person_committee[, -1]),
mode = "all")

)



# Create bipartite graph (recommended for igraph 2.0.0+)
g_bipartite <- graph_from_biadjacency_matrix(
  as.matrix(person_committee[, -1]),
  mode = "all")
# Set vertex types: FALSE = persons, TRUE = committees
V(g_bipartite)$type <- c(
  rep(FALSE, nrow(person_committee)),
  rep(TRUE, ncol(person_committee) - 1))
# Two-mode plot
plot(
  g_bipartite,
  vertex.color = ifelse(V(g_bipartite)$type, "tomato", "skyblue"),
  vertex.shape = ifelse(V(g_bipartite)$type, "square", "circle"),
  vertex.label = V(g_bipartite)$name,
  vertex.size = 20,
  edge.color = "gray",
  main = "Person–Committee Bipartite Network"
)


library(igraph)
person_committee <- read.csv("data.csv", row.names = 1)

g_bipartite <- graph_from_biadjacency_matrix(
  as.matrix(person_committee)
)
types <- V(g_bipartite)$type
plot(
  g_bipartite,
  vertex.color = ifelse(types, "tomato", "skyblue"),
  vertex.label.color = "black",
  vertex.shape = ifelse(types, "square", "circle"),
  layout = layout_as_bipartite(g_bipartite),
  main = "Two-mode (Person–Committee) Network"
)

# One-mode person network
g_person <- bipartite_projection(g_bipartite)$proj1
plot(g_person, main = "Person-by-Person Network")
