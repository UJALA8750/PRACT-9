# Load required libraries
library(dplyr)
library(stringr)
library(tidyr)

# Load your dataset
retail_df <- read.csv("C:/Users/IT-30/Downloads/DATASETS/retail_sales_dataset.csv", na.strings=c("", "NA"))

# Step 4: Using separate() safely
library(dplyr)
library(tidyr)

# Keep original column if you want, by using remove = FALSE
tidy_retail <- retail_df %>%
  separate(Product.Category, into = c("Dept", "Item"), sep = "-", remove = FALSE, fill = "right")

# View result
print("--- Using separate() safely ---")
print(tidy_retail %>% select(Product.Category, Dept, Item) %>% head())
