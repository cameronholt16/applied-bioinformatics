### Question 1

people = data.frame(
Geschlecht =c("m","m","w","w","w","m","w","m","m","m"),
Alter =c(18,42,23,66,54,31,26,41,71,38),
Gewicht =c(50,70,55,80,85,45,90,65,75,49),
Einkommen =c(500,3000,1500,900,2000,4000,1200,1800,2500,1100)
)

#a

cat("Arithmetic mean of Age = ", mean(people$Alter), " and sample sd of Age = ", sd(people$Alter), "\n")

#b
cat("Sample variance of weight = ", var(people$Gewicht), "\n")

#c 
cat("Mean income = ", mean(people$Einkommen), " median income = ", median(people$Einkommen), "\n")

#d
cat("# rows = ", nrow(people), " # cols = ", ncol(people), "\n")

#e Apparently in german there's a different word for a bar chart shown vertically or horizontally

barplot(table(people$Geschlecht), horiz = TRUE)

#f

boxplot(people$Einkommen)

#g 

plot(people$Alter, people$Gewicht)

###Question 2
#a
my_random_numbers = runif(1000, 1, 100)

#b I don't think round() would be very satisfying, as I'd have to go from 24.5 to 50.5 to keep my results uniform
my_random_integers = sample(25 : 50, 100, replace = TRUE)

### Question 3

# a (copy paste)
v1 =c(6,4,8,3,1,7)
v2 =c(2,4,6,8,10,12)
distanz = 0
for (i in 1:length(v1)){
  distanz =distanz +(v1[i] -v2[i]) ^ 2}
distanz =sqrt(distanz)
print(distanz)

# b
weight_info = data.frame(
weight_kg = c(60, 72, 57, 90, 95, 72),
height_cm = c(175, 180, 165, 190, 174, 191)
)

for (i in 1 : length(weight_info$weight_kg)) {
  print(weight_info$weight_kg[i] / ((weight_info$height_cm[i] / 100) ** 2))
}

###Question 4

calculate_bmi <- function(weight_kg, height_cm) {
  return(weight_kg[i] / ((height_cm[i] / 100) ** 2))
}

