# Life Expectancy Data Analysis

# Required packages:
# dplyr, ggplot2, corrplot, caret, rpart, rpart.plot

library(dplyr)
library(ggplot2)
library(corrplot)
library(caret)
library(rpart)
library(rpart.plot)

# 1. Load and understand the data
data <- read.csv("Life Expectancy Data.csv")

str(data)
summary(data)

# Check missing values and duplicates
colSums(is.na(data))
sum(duplicated(data))
unique(data$Status)

# Replace missing numeric values with the column mean
data <- data %>%
  mutate(across(where(is.numeric),
                ~ ifelse(is.na(.), mean(., na.rm = TRUE), .)))

# 2. Exploratory Data Analysis

# Distribution of life expectancy
ggplot(data, aes(x = Life.expectancy)) +
  geom_histogram(bins = 30, fill = "blue") +
  theme_minimal() +
  labs(
    title = "Distribution of Life Expectancy",
    x = "Life Expectancy",
    y = "Count"
  )

# Developed vs developing status
ggplot(data, aes(x = Status)) +
  geom_bar(fill = "green") +
  labs(
    title = "Country Development Status",
    x = "Status",
    y = "Count"
  )

# Schooling and life expectancy
ggplot(data, aes(x = Schooling, y = Life.expectancy)) +
  geom_point() +
  labs(
    title = "Schooling vs Life Expectancy",
    x = "Schooling",
    y = "Life Expectancy"
  )

# Correlation heatmap for important variables
important_vars <- data[, c(
  "Life.expectancy",
  "Schooling",
  "Income.composition.of.resources",
  "BMI",
  "Adult.Mortality",
  "HIV.AIDS",
  "GDP"
)]

cor_matrix <- cor(important_vars)

corrplot(
  cor_matrix,
  method = "color",
  type = "upper",
  tl.cex = 0.9,
  addCoef.col = "black",
  number.cex = 0.7,
  col = colorRampPalette(c("red", "white", "blue"))(200)
)

# 3. Statistical Analysis

# Mean, variance and standard deviation
mean(data$Life.expectancy)
var(data$Life.expectancy)
sd(data$Life.expectancy)

# Correlation between schooling and life expectancy
cor(data$Life.expectancy, data$Schooling)

# Hypothesis test:
# H0: Schooling has no significant effect on life expectancy
# H1: Schooling has a significant effect on life expectancy
model_test <- lm(Life.expectancy ~ Schooling, data = data)
summary(model_test)

# 95% confidence interval for mean life expectancy
t.test(data$Life.expectancy)

# 4. Feature Engineering

# Correlations with life expectancy
cor_matrix[, "Life.expectancy"]

# Convert Status to a categorical variable
data$Status <- as.factor(data$Status)

# Create a numeric-only dataset for scaling and PCA
# Country is text and Status is categorical, so they are excluded here.
numeric_data <- data %>% select(where(is.numeric))

# Standardize numerical variables
data_scaled <- as.data.frame(scale(numeric_data))

# Principal Component Analysis
pca <- prcomp(data_scaled, center = TRUE, scale. = TRUE)
summary(pca)

# 5. Machine Learning Models

set.seed(123)

# 80/20 train-test split
trainIndex <- createDataPartition(
  data$Life.expectancy,
  p = 0.8,
  list = FALSE
)

train <- data[trainIndex, ]
test <- data[-trainIndex, ]

# Country is removed from modeling.
train <- train[, !names(train) %in% "Country"]
test <- test[, !names(test) %in% "Country"]

# Linear Regression
model <- lm(Life.expectancy ~ ., data = train)
summary(model)

# Decision Tree Regression
tree_model <- rpart(
  Life.expectancy ~ .,
  data = train,
  model = TRUE
)

rpart.plot(
  tree_model,
  type = 3,
  extra = 1,
  fallen.leaves = TRUE,
  box.palette = "Blues",
  shadow.col = "gray",
  nn = TRUE
)

# 6. Model Evaluation

# Linear regression predictions
pred <- predict(model, test)

# RMSE
rmse <- sqrt(mean((pred - test$Life.expectancy)^2))
rmse

# R-squared based on predicted and observed values
r_squared <- cor(pred, test$Life.expectancy)^2
r_squared

# Actual vs predicted life expectancy
plot(
  test$Life.expectancy,
  pred,
  xlab = "Actual Life Expectancy",
  ylab = "Predicted Life Expectancy",
  main = "Actual vs Predicted Life Expectancy"
)
abline(0, 1, col = "red")
