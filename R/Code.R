## Loading required library
library(readr)
library(tidyverse)

##importing data
movies <- read_csv("data/Top_200_Movies_Dataset_2023(Cleaned).csv", na = c("", "'-", "-"))

head(movies,5)

dim(movies)

colnames(movies)

summary(movies)

## Cleaning
colSums(is.na(movies))

movies$Theaters <- parse_number(as.character(movies$Theaters))
movies$Total_Gross <- parse_number(as.character(movies$`Total Gross`))

movies_gross <- movies[complete.cases(movies[, c("Theaters", "Total_Gross")]), ]

dim(movies_gross)

##Generating Histogram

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

par(mar = c(5, 7, 4, 4))

##Generating Scatter plot of gross revenue and number of theatres

plot(movies$Theaters, movies$Total_Gross,
     main = "Total Gross Revenue and Number of Theatres",
     xlab = "Number of Theatres",
     ylab = "",
     pch = 19,
     yaxt = "n")

axis(2,
     at = seq(0, 700000000, by = 100000000),
     labels = paste0("$", seq(0, 700, 100), "M"),
     las = 1)
mtext("Total Gross Revenue ($)", side = 2, line = 5)

abline(lm(Total_Gross ~ Theaters, data = movies),
       col = "red", lwd = 2)

spearman_test <- cor.test(movies$Theaters,
    movies$Total_Gross,method = "spearman",exact = FALSE)
spearman_test