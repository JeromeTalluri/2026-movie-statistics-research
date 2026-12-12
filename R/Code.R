library(readr)
library(tidyverse)
movies <- read_csv("data/Top_200_Movies_Dataset_2023(Cleaned).csv")

print(head(movies,5))

dim(movies)

colnames(movies)

summary(movies)


colSums(is.na(movies))