### Question 2

#a
#Using ChatGPT, I have recreated the data for this exercise. It can be found in the same folder as this script.

#b > setwd("~/GoettingenPracticeQs/06 Hierarchical Clustering/clustering/rnaseq")

#c
# The data are separated for each patient into separate tables, which seems like a really bizzare thing to do to me.
# I guess the data are raw read counts for each of 160 genes

#d
patient1 <- read.table("pat01.csv", skip=1)

#e
names_of_files <- c()
for (i in 1:50) {
  if (i < 10) { #need 1 to be saved as 01
    names_of_files <- append(names_of_files, paste0("pat0", i, ".csv"))
  }
  else {
  names_of_files <- append(names_of_files, paste0("pat", i, ".csv"))
  }
}

#f

data_frame_of_patients <- patient1
for (patient_data_name in names_of_files[2:50]) {
  #already got the first one
  patient_data_to_add <- read.table(patient_data_name, skip=1)
  data_frame_of_patients <- cbind(data_frame_of_patients, patient_data_to_add)
}
matrix_of_patients <- as.matrix(data_frame_of_patients)

#g
matrix_of_patients
dim(matrix_of_patients)
#Looks about right

### Question 3

#a

#i
clusterA =hclust(dist(matrix_of_patients))

clusterA

clusterB =hclust(dist(t(matrix_of_patients)))

clusterB

plot(clusterA)
# This is clustering genes by similar expression across people. Two genes are near each other if,
# for each person, they tend to be expressed a similar amount in that person. Maybe this is
# interesting, but it's probably not what we're after

plot(clusterB)
# This clusters people by similar gene expression. I find this easier to think about, it clusters
# people with similar gene expression together.

#ii
#It seems t() transposes a matrix, dist() finds the pairwise euclidean distances and hclust()
# hierarchically clusters them

#b
two_cluster_B <- cutree(clusterB, 2)
two_cluster_B

#c
sum(two_cluster_B)
#75 = a+2b, a+b=50, so a=b=25. There's got to be a more idomatic method
#indeed, chatty G reminds me
table(two_cluster_B)

#d
heatmap(matrix_of_patients)
heatmap(t(matrix_of_patients))

# Perhaps surprisingly, these heatmaps are not transposes of one another. I think this is because
# R defaults to normalising the rows which is obviously an asymmetric procedure.
# Turning scales off, it does seem as though the heatmap procedure does respect the symmetry
# of rows and columns.

heatmap(matrix_of_patients, scale = "none")

heatmap(t(matrix_of_patients), scale = "none")
