Compute the following node level measures:
(i) Density; (ii) Degree; (iii) Reciprocity; 
(iv) Transitivity; (v) Centralization; (vi) Clustering.


install.packages(c("igraph", "igraphdata"))
library(igraph)
library(igraphdata)

g <- graph_from_literal(1-2, 1-3, 2-3, 2-4, 3-5, 4-5, 4-6, 4-7, 5-6, 6-7)
# Node and edge counts
vcount(g)   # 7
ecount(g)   # 10

# Density (directed formula shown in journal; edge_density(g) gives undirected density)
ecount(g) / (vcount(g) * (vcount(g) - 1))

# Degree of each node
degree(g)

#RECIPROCITY
dg <- graph.formula(1-+2, 1-+3, 2++3)
plot(dg)
plot(dg)
reciprocity(dg)

dyad_census(dg)
2*dyad.census(dg)$mut/ecount(dg)


#TRANSITIVITY
kite <- graph.famous("Krackhardt_Kite")
atri <- adjacent.triangles(kite)
plot(kite, vertex.label=atri)

transitivity(kite, type="local")
adjacent.triangles(kite) / (degree(kite) * (degree(kite)-1)/2)


#CENTRALIZATION
g <- graph_from_literal(1-2, 1-3, 2-3, 2-4, 3-5, 4-5, 4-6, 4-7, 5-6, 6-7)
centr_degree(g, mode = "in", normalized =T)
#Closeness Centralization
closeness(g, mode="all", weights=NA)
centralization.closeness(g, mode="all", normalized = T)
#Betweeness Centrality
betweenness(g, directed= T, weights = NA)
edge.betweenness(g, directed =T, weights =NA)
centralization.betweenness(g,directed=T, normalized=T)
#Elgevector Centrality
centralization.evcent(g, directed=T, normalized=T)


#CLUSTERING

library(igraph)
library(igraphdata)
data("kite")
data(package = "igraphdata")
get.adjedgelist(kite, mode=c("all","out","in","total"))

