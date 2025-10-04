# Load metrics package
install.packages("Metrics")
install.packages('caTools')
library(Metrics)
library(caTools)
data <- read.csv("R_files/Electric.csv", header = TRUE, sep = ",", stringsAsFactors = FALSE)
head(data)

plot(data$Year, data$Twh,
     xlab = "Years",
     ylab = "Twh",
     main = "Scatter Plot of Years vs Twh")


set.seed(123)
split = sample.split(data$Year, SplitRatio = 0.7)
trainingset = subset(data, split == TRUE)
testset = subset(data, split == FALSE)
trainingset
testset

# Fitting Simple Linear Regression to the Training set
lm.r= lm(formula = Twh ~ Year,
         data = trainingset)
#Summary of the model
summary(lm.r)
# Fit the models
model1 <- lm(Twh ~ Year, data = trainingset)
model2 <- lm(Twh ~ poly(Year, 2), data = trainingset)
model3 <- lm(Twh ~ poly(Year, 3), data = trainingset)
model4 <- lm(log(Twh) ~ Year, data = trainingset)

# Create a sequence of years for plotting the fitted lines
year_seq <- seq(min(trainingset$Year), max(trainingset$Year), length.out = 100)

# Predict using the models
pred1_train <- predict(model1, newdata = data.frame(Year = year_seq))
pred2_train <- predict(model2, newdata = data.frame(Year = year_seq))
pred3_train <- predict(model3, newdata = data.frame(Year = year_seq))
pred4_train <- exp(predict(model4, newdata = data.frame(Year = year_seq))) # Need to exponentiate for model4

# Prepare data frames for plotting
plot_data1 <- data.frame(Year = year_seq, Twh = pred1_train)
plot_data2 <- data.frame(Year = year_seq, Twh = pred2_train)
plot_data3 <- data.frame(Year = year_seq, Twh = pred3_train)
plot_data4 <- data.frame(Year = year_seq, Twh = pred4_train)

# Plot model1
p1 <- ggplot(trainingset, aes(x = Year, y = Twh)) +
  geom_point(size = 2) +
  geom_line(data = plot_data1, aes(x = Year, y = Twh), color = "red", size = 1) +
  labs(title = "Power Consumption Prediction on Training data (Model 1)",
       x = "Year",
       y = "Power Consumption (TWh)") +
  theme_minimal()

# Plot model2
p2 <- ggplot(trainingset, aes(x = Year, y = Twh)) +
  geom_point(size = 2) +
  geom_line(data = plot_data2, aes(x = Year, y = Twh), color = "green", size = 1) +
  labs(title = "Power Consumption Prediction on Training data (Model 2)",
       x = "Year",
       y = "Power Consumption (TWh)") +
  theme_minimal()

# Plot model3
p3 <- ggplot(trainingset, aes(x = Year, y = Twh)) +
  geom_point(size = 2) +
  geom_line(data = plot_data3, aes(x = Year, y = Twh), color = "blue", size = 1) +
  labs(title = "Power Consumption Prediction on Training data (Model 3)",
       x = "Year",
       y = "Power Consumption (TWh)") +
  theme_minimal()

# Plot model4
p4 <- ggplot(trainingset, aes(x = Year, y = Twh)) +
  geom_point(size = 2) +
  geom_line(data = plot_data4, aes(x = Year, y = Twh), color = "purple", size = 1) +
  labs(title = "Power Consumption Prediction on Training data (Model 4)",
       x = "Year",
       y = "Power Consumption (TWh)") +
  theme_minimal()

# Display plots
print(p1)
print(p2)
print(p3)
print(p4)


# Predict using model1
pred1 <- predict(model1, newdata = testset)

# Predict using model2
pred2 <- predict(model2, newdata = testset)

# Predict using model3
pred3 <- predict(model3, newdata = testset)

# Predict using model4 (need to exponentiate the predictions)
pred4 <- exp(predict(model4, newdata = testset))


# Prepare data frames for plotting
plot_data1 <- data.frame(Year = testset$Year, Twh = pred1)
plot_data2 <- data.frame(Year = testset$Year, Twh = pred2)
plot_data3 <- data.frame(Year = testset$Year, Twh = pred3)
plot_data4 <- data.frame(Year = testset$Year, Twh = pred4)

# Plot model1
p1 <- ggplot(testset, aes(x = Year, y = Twh)) +
  geom_point(size = 2) +
  geom_line(data = plot_data1, aes(x = Year, y = Twh), color = "red", size = 1) +
  labs(title = "Power Consumption Prediction on Test data (Model 1)",
       x = "Year",
       y = "Power Consumption (TWh)") +
  theme_minimal()

# Plot model2
p2 <- ggplot(testset, aes(x = Year, y = Twh)) +
  geom_point(size = 2) +
  geom_line(data = plot_data2, aes(x = Year, y = Twh), color = "green", size = 1) +
  labs(title = "Power Consumption Prediction on Test data (Model 2)",
       x = "Year",
       y = "Power Consumption (TWh)") +
  theme_minimal()

# Plot model3
p3 <- ggplot(testset, aes(x = Year, y = Twh)) +
  geom_point(size = 2) +
  geom_line(data = plot_data3, aes(x = Year, y = Twh), color = "blue", size = 1) +
  labs(title = "Power Consumption Prediction on Test data (Model 3)",
       x = "Year",
       y = "Power Consumption (TWh)") +
  theme_minimal()

# Plot model4
p4 <- ggplot(testset, aes(x = Year, y = Twh)) +
  geom_point(size = 2) +
  geom_line(data = plot_data4, aes(x = Year, y = Twh), color = "purple", size = 1) +
  labs(title = "Power Consumption Prediction on Test data (Model 4)",
       x = "Year",
       y = "Power Consumption (TWh)") +
  theme_minimal()

# Display plots
print(p1)
print(p2)
print(p3)
print(p4)


# Calculate MAE for each model
mae1 <- mae(testset$Twh, pred1)
mae2 <- mae(testset$Twh, pred2)
mae3 <- mae(testset$Twh, pred3)
mae4 <- mae(testset$Twh, pred4)


# Calculate MSE for each model
mse1 <- mse(testset$Twh, pred1)
mse2 <- mse(testset$Twh, pred2)
mse3 <- mse(testset$Twh, pred3)
mse4 <- mse(testset$Twh, pred4)


# Calculate RMSE for each model
rmse1 <- rmse(testset$Twh, pred1)
rmse2 <- rmse(testset$Twh, pred2)
rmse3 <- rmse(testset$Twh, pred3)
rmse4 <- rmse(testset$Twh, pred4)


# Print results
cat("MAE:\n", mae1, mae2, mae3, mae4, "\n")
cat("MSE:\n", mse1, mse2, mse3, mse4, "\n")
cat("RMSE:\n", rmse1, rmse2, rmse3, rmse4, "\n")

library(ggplot2)
# mae_val <- c(mae1, mae2, mae3, mae4)
# mse_val <- c(mse1, mse2, mse3, mse4)
# rmse_val <- c(rmse1, rmse2, rmse3, rmse4)

mae_data <- data.frame(Index = 1:4, Value = c(mae1, mae2, mae3, mae4))
mse_data <- data.frame(Index = 1:4,Value = c(mse1, mse2, mse3, mse4))
rmse_data <- data.frame(Index = 1:4,Value = c(rmse1, rmse2, rmse3, rmse4))

ggplot(mae_data, aes(x = Index, y = Value)) +
  geom_line(color = "blue") +
  geom_point(color = "blue") +
  labs(title = "MAE over 4 Samples",
       x = "Models",
       y = "MAE Value") +
  theme_minimal()

ggplot(mse_data, aes(x = Index, y = Value)) +
  geom_line(color = "purple") +
  geom_point(color = "purple") +
  labs(title = "MSE over 4 Samples",
       x = "Models",
       y = "MSE Value") +
  theme_minimal()

ggplot(rmse_data, aes(x = Index, y = Value)) +
  geom_line(color = "red") +
  geom_point(color = "red") +
  labs(title = "RMSE over 4 Samples",
       x = "Models",
       y = "RMSE Value") +
  theme_minimal()


# R-squared for model1
summary(model1)$r.squared

# R-squared for model2
summary(model2)$r.squared

# R-squared for model3
summary(model3)$r.squared

# R-squared for model4
summary(model4)$r.squared


# Function to calculate R-squared for testing data
r_squared <- function(actual, predicted) {
  ss_res <- sum((actual - predicted)^2)
  ss_tot <- sum((actual - mean(actual))^2)
  return(1 - (ss_res / ss_tot))
}

# R-squared for model1 on testing data
r2_1 <- r_squared(testset$Twh, pred1)

# R-squared for model2 on testing data
r2_2 <- r_squared(testset$Twh, pred2)

# R-squared for model3 on testing data
r2_3 <- r_squared(testset$Twh, pred3)

# R-squared for model4 on testing data
r2_4 <- r_squared(testset$Twh, pred4)

cat("R2 Scores:\n", r2_1, r2_2, r2_3, r2_4, "\n")

r2_data <- data.frame(R2 = c(round(r2_1*100,2), round(r2_2*100,2), round(r2_3*100,2), round(r2_4*100,2)), Index = 1:4)

ggplot(r2_data, aes(x = factor(Index), y = R2)) +
  geom_bar(stat = "identity", fill = "cyan", width = 0.7) +
  geom_text(aes(label = R2), vjust = -0.3, color = "black", size = 5) +
  labs(title = "R² Scores by Models",
       x = "Models",
       y = "R² Score") +
  theme_minimal()




test_given <- data.frame(Year = 2050, Twh = NA)


# Predict using model1
pred1 <- predict(model1, newdata = test_given)
pred1
# Predict using model2
pred2 <- predict(model2, newdata = test_given)
pred2
# Predict using model3
pred3 <- predict(model3, newdata = test_given)
pred3
# Predict using model4 (need to exponentiate the predictions)
pred4 <- exp(predict(model4, newdata = test_given))
pred4



test_given <- data.frame(Year = c(2010,2020,2030,2040,2050), Twh = NA)
# Prepare data frames for plotting
plot_data2 <- data.frame(Year = test_given$Year, Twh = pred2)
# Plot model2
p2 <- ggplot(test_given, aes(x = Year, y = Twh)) +
  geom_point(size = 2) +
  geom_line(data = plot_data2, aes(x = Year, y = Twh), color = "green", size = 1) +
  labs(title = "Power Consumption Prediction up to 2050 based on Model 2",
       x = "Year",
       y = "Power Consumption (TWh)") +
  theme_minimal()

# Display plots
print(p2)

