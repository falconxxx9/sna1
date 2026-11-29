Perform following tasks:
(i) View data collection forms and/or import one-mode/two-mode datasets; 
(ii) Basic Networks matrices transformations[Dataset]


library(sna)
library(igraph)
getwd()
nodes<- read.csv("C:/Users/admin/Desktop/KC MSC CS/SEM 3/Social Network Analysis/pracs/Dataset1-Media-Example-NODES.csv", header = T)
library(network)

links <- read.csv("C:/Users/admin/Desktop/KC MSC CS/SEM 3/Social Network Analysis/pracs/Dataset1-Media-Example-EDGES.csv", header = TRUE, as.is = TRUE)
head(nodes)
head(links)


# Create directed igraph network object
net <- graph_from_data_frame(d = links, vertices = nodes, directed = TRUE)
# Plot network
plot(net, main = "Media Example Network")
# Matrix representations / transformations
as.matrix(net)
