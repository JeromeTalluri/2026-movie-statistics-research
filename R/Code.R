library(readr)
library(tidyverse)
movies <- read_csv("data/Top_200_Movies_Dataset_2023(Cleaned).csv", na = c("", "'-", "-"))

print(head(movies,5))

dim(movies)

colnames(movies)

summary(movies)


colSums(is.na(movies))

movies$Theaters <- parse_number(as.character(movies$Theaters))
movies$Total_Gross <- parse_number(as.character(movies$`Total Gross`))

movies_gross <- movies[complete.cases(movies[, c("Theaters", "Total_Gross")]), ]

dim(movies_gross)

hist(movies$Total_Gross,
     probability = TRUE,
     main = "Distribution of Total Gross Revenue",
     xlab = "Total Gross Revenue ($)",
     ylab = "Density",
     xaxt = "n")
axis(1, at = seq(0, 700000000, by = 100000000),
     labels = paste0("$", seq(0, 700, 100), "M"))

curve(dnorm(x, mean(movies$Total_Gross),
            sd(movies$Total_Gross)),
      add = TRUE, col = "blue", lwd = 2)
