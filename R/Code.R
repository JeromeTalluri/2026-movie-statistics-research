library(readr)
library(tidyverse)
movies <- read_csv("data/Top_200_Movies_Dataset_2023(Cleaned).csv")

print(head(movies,5))

dim(movies)

colnames(movies)

summary(movies)


colSums(is.na(movies))
movies_char <- as.data.frame(lapply(movies, as.character))
colSums(movies_char == "'-", na.rm = TRUE)
head(movies$`Release Date`, 10)
which(movies_char == "'-", arr.ind = TRUE)
