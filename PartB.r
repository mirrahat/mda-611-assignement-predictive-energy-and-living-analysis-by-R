install.packages("dplyr")
install.packages("corrplot")
install.packages("caret")
install.packages("e1071")
install.packages("randomForest")
install.packages("recipes")
install.packages("class")
install.packages("e1071")
install.packages("Metrics")
install.packages('caTools')
library(Metrics)
library(caTools)
library(class)
library(e1071)
library(caret)
library(e1071)
library(randomForest)
library(corrplot)
library(dplyr)
library(Metrics)
library(caTools)
data <- read.csv("R_files/living.csv", header = TRUE, sep = ",", stringsAsFactors = FALSE)
print(colnames(data))



#Not dropping column for EDA
clean_df<-data
print(colnames(clean_df))

num_rows <- nrow(clean_df)
num_col <- ncol(clean_df)
print(num_col)
print(num_rows)

missing_counts <- colSums(is.na(data))
print(missing_counts)

columns_with_na <- names(missing_counts[missing_counts > 0])
print(columns_with_na)

print(unique(data$sLiving))


for(j in 1:num_col){
  for (i in 1:num_rows){
    if (is.na(clean_df[i,j])==FALSE){
      if (clean_df[i,j]=="" | clean_df[i,j]=="#N/A"){
        clean_df[i,j]<-NA
      }
    }
  }
}

print(unique((df_filtered$sLiving)))
print(clean_df[1,num_col])
print(class(clean_df[1,num_col]))
print(is.na(clean_df[1,num_col])==TRUE)

print(clean_df)


df_filtered <- clean_df[!is.na(clean_df$sLiving), ]
print(df_filtered)


missing_counts <- colSums(is.na(df_filtered))
print(missing_counts)

columns_with_na <- names(missing_counts[missing_counts > 0])
print(columns_with_na)

print(sapply(df_filtered, class))
print(sapply(df_filtered$GDP.US.B, class))


n_col <- ncol(df_filtered)
n_row <- nrow(df_filtered)
for (i in 1:n_row){
  df_filtered$GDP.US.B[i] <- substring(df_filtered$GDP.US.B[i],2)
}
print(df_filtered$GDP.US.B)

print(columns_with_na)
print(df_filtered$democracy)
print(df_filtered$female.)
print(df_filtered$trust)
print(df_filtered$water)
print(df_filtered$sanitation)


df_filtered$GDP.US.B <- as.numeric(df_filtered$GDP.US.B)
df_filtered$democracy <- as.numeric(df_filtered$democracy)
df_filtered$female. <- as.numeric(df_filtered$female.)
df_filtered$trust <- as.numeric(df_filtered$trust)
df_filtered$water <- as.numeric(df_filtered$water)
df_filtered$sanitation <- as.numeric(df_filtered$sanitation) # not required if already numeric
# Print updated data frame
print(df_filtered$GDP.US.B)
print(sapply(df_filtered$GDP.US.B, class))

print(df_filtered$continent)
print(df_filtered$location)

label_mapping <- as.numeric(factor(df_filtered$continent))
df_filtered$continent <- label_mapping

label_mapping <- as.numeric(factor(df_filtered$location))
df_filtered$location <- label_mapping

print(df_filtered$AREA.KM.2) # Can't use numeric function as it has comma in the middle.

n_row <- nrow(df_filtered)
for (i in 1:n_row){
  df_filtered$AREA.KM.2[i] <- gsub(",", "", df_filtered$AREA.KM.2[i])
}


print(sapply(df_filtered,class)) # Only remaining character columns are area and sliving

df_filtered$AREA.KM.2 <- as.numeric(df_filtered$AREA.KM.2)
df_filtered$sLiving <- as.numeric(df_filtered$sLiving)

missing_counts <- colSums(is.na(df_filtered))
print(missing_counts)
columns_with_na <- names(missing_counts[missing_counts > 0])
print(columns_with_na)




# Function to replace NA with median
replace_na_with_median <- function(column) {
  median_value <- median(column, na.rm = TRUE)
  column[is.na(column)] <- median_value
  return(column)
}


df_filtered$GDP.US.B <- replace_na_with_median(df_filtered$GDP.US.B)
df_filtered$democracy <- replace_na_with_median(df_filtered$democracy)
df_filtered$female. <- replace_na_with_median(df_filtered$female.)
df_filtered$trust <- replace_na_with_median(df_filtered$trust)
df_filtered$water <- replace_na_with_median(df_filtered$water)
df_filtered$sanitation <- replace_na_with_median(df_filtered$sanitation)



missing_counts <- colSums(is.na(df_filtered))
print(missing_counts)
columns_with_na <- names(missing_counts[missing_counts > 0])
print(columns_with_na)

print(df_filtered)
print(sapply(df_filtered,class)) # Here we kept the first 3 column for EDA purpose
write.csv(df_filtered, file = "R_files/clean_living.csv", row.names = FALSE)

# Dropping Columns
final_df <- df_filtered[, !(names(df_filtered) %in% c("COUNTRY", "ISO.2", "iso"))]
print(colnames(final_df))
print(sapply(final_df,class)) # Here we dropped the first 3 column for ML algorithm


# Structure of the dataframe
str(df_filtered)

# Summary statistics
summary(df_filtered)

# EDA for GDP
hist(df_filtered$GDP.US.B, main="Histogram of GDP.US.B", xlab="GDP.US.B")
boxplot(df_filtered$GDP.US.B, main="Boxplot of GDP.US.B", ylab="GDP.US.B")
plot(density(df_filtered$GDP.US.B, na.rm = TRUE), main="Density Plot of GDP.US.B")

# EDA for population
hist(df_filtered$population_density, main="Histogram of Population Density", xlab="Population Density")
boxplot(df_filtered$population_density, main="Boxplot of Population Density", ylab="Population Density")
plot(density(df_filtered$population_density, na.rm = TRUE), main="Density Plot of Population Density")


# EDA for sLiving
hist(df_filtered$sLiving, main="Histogram of sLiving", xlab="sLiving")
boxplot(df_filtered$sLiving, main="Boxplot of sLiving", ylab="sLiving")
plot(density(df_filtered$sLiving, na.rm = TRUE), main="Density Plot of sLiving")


# Scatter plot between two numeric variables
plot(df_filtered$GDP.US.B, df_filtered$population_density, main="Scatter Plot of GDP.US.B vs Population Density", xlab="Population Density", ylab="GDP.US.B")

# Correlation matrix
cor_matrix <- cor(df_filtered[, sapply(df_filtered, is.numeric)], use = "complete.obs")
print(cor_matrix)
corrplot(cor_matrix, method = "color", tl.cex = 0.6)




# Install and load required packages
install.packages("ggplot2")
install.packages("reshape2")
library(ggplot2)
library(reshape2)

# Assuming df is already loaded

# 1. Pair Plots
pairs(df_filtered[, c("total_cases", "total_deaths", "gdp_per_capita", "life_expectancy")])

# 2. Group Summaries by Continent
summary_by_continent <- aggregate(df_filtered[, c("total_cases", "total_deaths", "gdp_per_capita", "life_expectancy")], 
                                  by = list(df_filtered$continent), FUN = mean)

# Rename the columns for better readability
colnames(summary_by_continent) <- c("Continent", "Total_Cases", "Total_Deaths", "GDP_per_Capita", "Life_Expectancy")

# Print the summary
print(summary_by_continent)

# Melt the dataframe for easier plotting with ggplot2
melted_summary <- melt(summary_by_continent, id.vars = "Continent")

# Bar plot of group summaries by continent
ggplot(melted_summary, aes(x = Continent, y = value, fill = variable)) + 
  geom_bar(stat = "identity", position = "dodge") +
  labs(title = "Group Summaries by Continent", x = "Continent", y = "Value") +
  theme_minimal()

print(head(final_df))

final_df$sLiving <- as.factor(final_df$sLiving)


set.seed(123)

# Split the data into training and testing sets
split = sample.split(final_df$sLiving, SplitRatio = 0.7)
trainingset = subset(final_df, split == TRUE)
testset = subset(final_df, split == FALSE)
trainingset
testset

print(ncol(trainingset))
TrainX <- trainingset[,1:26]
TrainY <- trainingset[,27]
print(TrainX)
print(TrainY)
TestX <- testset[,1:26]
TestY <- testset[,27]



install.packages("caTools")
install.packages("class")
install.packages("e1071")
install.packages("randomForest")

library(caTools)
library(class)
library(e1071)
library(randomForest)

install.packages("MLmetrics")
library("MLmetrics")


set.seed(125)
#KNN
knn_predictions <- knn(train = TrainX, test = TestX, cl = TrainY, k = 7)
knn_confusion <- table(knn_predictions, TestY)
print(knn_confusion)
knn_accuracy <- sum(diag(knn_confusion)) / sum(knn_confusion)
print(paste("KNN Accuracy:", knn_accuracy))
F1_KNN <- F1_Score(knn_predictions, TestY)
F1_KNN

set.seed(125)
#SVM
svm_model <- svm(sLiving ~ ., data = trainingset, kernel = "radial")
svm_predictions <- predict(svm_model, TestX)
svm_confusion <- table(svm_predictions, TestY)
print(svm_confusion)
svm_accuracy <- sum(diag(svm_confusion)) / sum(svm_confusion)
print(paste("SVM Accuracy:", svm_accuracy))
F1_SVM <- F1_Score(svm_predictions, TestY)
F1_SVM

set.seed(125)
# Random Forrest
rf_model <- randomForest(sLiving ~ ., data = trainingset, ntree = 104, importance= TRUE)
rf_predictions <- predict(rf_model, TestX)
rf_confusion <- table(rf_predictions, TestY)
print(rf_confusion)
rf_accuracy <- sum(diag(rf_confusion)) / sum(rf_confusion)
print(paste("Random Forest Accuracy:", rf_accuracy))
F1_RF <- F1_Score(rf_predictions, TestY)
F1_RF



acc_data <- data.frame(Accuracy = c(round(knn_accuracy*100,2), round(rf_accuracy*100,2)), Index = c("KNN", "Random Forest"))

ggplot(acc_data, aes(x = factor(Index), y = Accuracy)) +
  geom_bar(stat = "identity", fill = "darkolivegreen3", width = 0.7) +
  geom_text(aes(label = Accuracy), vjust = -0.3, color = "black", size = 2) +
  labs(title = "Accuracy of Models",
       x = "Models",
       y = "Accuracy") +
  theme_minimal()


F1_data <- data.frame(F1Score = c(round(F1_KNN*100,2), round(F1_RF*100,2)), Index = c("KNN", "Random Forest"))

ggplot(F1_data, aes(x = factor(Index), y = F1Score)) +
  geom_bar(stat = "identity", fill = "chocolate", width = 0.7) +
  geom_text(aes(label = F1Score), vjust = -0.3, color = "black", size = 2) +
  labs(title = "F1 Score of Models",
       x = "Models",
       y = "F1Score") +
  theme_minimal()



importance <- importance(rf_model)
importance_df <- data.frame(Feature = rownames(importance), Importance = importance[, 'MeanDecreaseGini'])

importance_df <- importance_df[order(importance_df$Importance, decreasing = TRUE), ]

library(ggplot2)
ggplot(importance_df, aes(x = reorder(Feature, Importance), y = Importance)) +
  geom_bar(stat = "identity", fill = "burlywood") +
  coord_flip() +
  labs(title = "Feature Importance in Random Forest Model",
       x = "Feature",
       y = "Importance (Mean Decrease Gini)") +
  theme_minimal()
