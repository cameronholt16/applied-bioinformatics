### Question 4

#a

O <- c(0, 0, 1, 0, 0, 0, 1)
A <- c(0, 0, 1, 0, 0, 0, 1)
C <- c(1, 1, 0, 1, 0, 0, 0)
I <- c(0, 0, 1, 0, 1, 1, 0)
S <- c(0, 0, 0, 1, 0, 0, 0)
G <- c(0, 0, 0, 1, 0, 0, 1)
M <- c(1, 1, 0, 0, 0, 1, 0)

data_frame_adj <- data.frame(O, A, C, I, S, G, M)
adj_matrix <- as.matrix(data_frame_adj)

#b

rownames(adj_matrix) <- c("O", "A", "C", "I", "S", "G", "M")

#c
graph <- graph.adjacency(adj_matrix)

plot(graph)
