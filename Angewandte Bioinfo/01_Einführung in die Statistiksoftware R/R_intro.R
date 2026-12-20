### Question 1

#a
a = 30 * 5
a

#b
b = 5 * (4.76 + 7.65)
b

#c
c = 0.2 * log(0.2, base = 2) + 0.5 * log(0.5, base = 2)
c

#d
d = (a * b) ** 0.5
d

#e
e = (a ** -2) - c
e

#f
f = min(a, b)
f

#g
g = max(a, b)
g

### Question 2

a = c(1, 3, 5, 7)

#a
cat("a has ", length(a), "elements", "\n")

#b and c
print(a[3])

#d and e
b = 5 * a
a[2] = a[2] * 2
cat(" a has had its second element doubled, see? ", a, "... while b is a with **all** elements multiplied by 5...", b, "\n")

### Question 3
v1 = c("Angewandte", "Bio", "Informatik")
v2 = c(1.12, 5.95, 9.00)
v3 = c(TRUE, FALSE, TRUE)
v4 = c("d21, g17", "l32")
v5 = c(1, -8, 29, -3, 10)

cat("v1 is of class ", class(v1), "\n")
cat("v2 is of class ", class(v2), "\n")
cat("v3 is of class ", class(v3), "\n")
cat("v4 is of class ", class(v4), "\n")
cat("v5 is of class ", class(v5), "\n")

### Question 4

?rep()
?seq()

x1 = rep(1, 10)
x1

# I think x2 is ambiguous, since 200 wouldn't be in this arithmetic sequence

x3 = seq(from = 0, to = -200, by = -5)
x3

### Question 5

n = 20

#a 
print(sum(1 : n))

#b 
print(sum(seq(from = 1, by = 2, length.out = n)))

#c
print(sum(seq(from = 2, by = 2, length.out = n)))

### Question 6

weight_info = data.frame(
  weight_kg = c(60, 72, 57, 90, 95, 72),
  height_cm = c(175, 180, 165, 190, 174, 191)
)

#a 

bmi_over_twenty = c()
for (i in 1 : length(weight_info$weight_kg)) {
  bmi = weight_info$weight_kg[i] / ((weight_info$height_cm[i] / 100) ** 2)
  if (bmi >= 20) {
    bmi_over_twenty = append(bmi_over_twenty, bmi)
  }
}
