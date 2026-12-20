### Warm Up Question 2

#b

start_time = Sys.time()

print("Hello World!")

end_time = Sys.time()

end_time - start_time

### Proper Question 1

#a
#i
one_hundred_random_bits <- c()
for (i in 1:100) {
  one_hundred_random_bits <- append(one_hundred_random_bits, sample(c(0, 1), size = 1))
}

length(one_hundred_random_bits)

random_ten_by_ten_adj <- matrix(one_hundred_random_bits, nrow = 10, ncol = 10)

#ii
rowSums(random_ten_by_ten_adj) 
colSums(random_ten_by_ten_adj)

# Row sums is the number of edges coming from a given node, while column sums is edges coming in. Or vice-versa.

#b
hundreds <- seq(100, 1000, 100)

#c and d and 2c and 2d
my_adj_matrices <- list()

bubble_times <- c()
merge_times <- c()

for (n in hundreds) {
  my_adj_matrices[[as.character(n)]] <- matrix(sample(c(0, 1), n * n, replace = TRUE), nrow = n, ncol = n)
  number_of_edges_coming_in <- colSums(my_adj_matrices[[as.character(n)]])
  start_time = Sys.time()
  bubblesort(number_of_edges_coming_in)
  end_time = Sys.time()
  bubble_times <- append(bubble_times, end_time - start_time)
  start_time = Sys.time()
  mergesort(number_of_edges_coming_in)
  end_time = Sys.time()
  merge_times <- append(merge_times, end_time - start_time)
}

### Question 2

#a I've done the usual AI reverse engineering of the file
load("bubble_merge.RData")

#b
bubblesort(c(5, 3, 8, 1, 2))
mergesort(c(5, 3, 8, 1, 2))
#looks good to me

#c implemented above as instructed

#d implemented above as instructed
merge_times
bubble_times
### Question 3

#a
plot(hundreds, bubble_times, xlab = "number of nodes", ylab = "time", col = "Blue")

#b
points(hundreds, merge_times, col = "Red")

#c
#clearly, bubble is slower for n>=300, with that difference
#growing quickly as n increases

#d
#This is not at all surprising given the algorithmic complexity
# of the algorithms. More would need doing to demonstrate
# n^2 and nlogn are exactly right, however.