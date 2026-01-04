n <- as.integer(readline("Enter number of items: "))

items <- c()
costs <- c()

for(i in 1:n){
  item <- readline(paste("Enter name of items", i, ":"))
  price <- as.numeric(readline("Enter price per unit: "))
  qty <- as.numeric(readline("Enter quantity: "))
  
  items <- c(items, item)
  costs <- c(costs, price * qty)
}

total <- sum(costs)
discount <- ifelse(total > 1000, total * 0.1, 0)
finalTotal <- total - discount

cat("\nItem Costs:\n")
for (i in 1:n){
  cat(items[i], ": ", costs[i], "\n")
}

cat("Total Cost: ", total, "\n")
cat("Discount Applied: ", discount, "\n")
cat("Final Total: ", finalTotal, "\n")