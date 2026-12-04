# PROJECT PART 2 - RETAIL STORE SALES
# Data wrangling
install.packages("readxl")

# Load the readxl package
library(readxl)

# Import the Excel dataset
Retail <- read_excel(file.choose())

# view dataset
View(Retail)

# structure of the dataframe
str(Retail)

# number of rows and columns
dim(Retail)

# display column names
names(Retail)

# first 6 rows
head(Retail)

# missing values in each column
colSums(is.na(Retail))

# total missing values in the dataset
sum(is.na(Retail))

# number of rows containing missing values
sum(!complete.cases(Retail))

# dataset summary
summary(Retail)

# new dataset 
Retail_New <- Retail

# Create a copy of the original dataset
Retail_New <- Retail

# median imputation for Price Per Unit
Retail_New$`Price Per Unit`[is.na(Retail_New$`Price Per Unit`)] <- median(Retail$`Price Per Unit`, na.rm = TRUE)

# median imputation for Quantity
Retail_New$Quantity[is.na(Retail_New$Quantity)] <- median(Retail$Quantity, na.rm = TRUE)

# median imputation for Total Spent
Retail_New$`Total Spent`[is.na(Retail_New$`Total Spent`)] <- median(Retail$`Total Spent`, na.rm = TRUE)

# missing values after imputation
colSums(is.na(Retail_New))

# view new dataset
View(Retail_New)

# missing item values --> Unknown
Retail_New$Item[is.na(Retail_New$Item)] <- "Unknown"

# convert discount applied to character
Retail_New$`Discount Applied` <-
  as.character(Retail_New$`Discount Applied`)

# replace missing discount applied --> Unknown
Retail_New$`Discount Applied`[is.na(Retail_New$`Discount Applied`)] <- "Unknown"

# remaining missing values
colSums(is.na(Retail_New))

# View dataset
View(Retail_New)

# convert transaction date to date format
Retail_New$`Transaction Date` <-
  as.Date(Retail_New$`Transaction Date`,
          format = "%Y-%m-%d")

# date format
class(Retail_New$`Transaction Date`)

# converted dates
head(Retail_New$`Transaction Date`)

# missing dates
sum(is.na(Retail_New$`Transaction Date`))

# convert payment method to factor
Retail_New$`Payment Method` <-
  as.factor(Retail_New$`Payment Method`)

# convert location to factor
Retail_New$Location <-
  as.factor(Retail_New$Location)

# convert discount applied to factor
Retail_New$`Discount Applied` <-
  as.factor(Retail_New$`Discount Applied`)

# check updated structure
str(Retail_New)

# check factor categories
levels(Retail_New$Category)
levels(Retail_New$`Payment Method`)
levels(Retail_New$Location)
levels(Retail_New$`Discount Applied`)
 
# convert category to factor
Retail_New$Category <- as.factor(Retail_New$Category)

# category levels
levels(Retail_New$Category)


#Data transformation

# identifying appropriate numerical variables
str(Retail_New)

# examine numerical variables before binning
summary(Retail_New[, c("Price Per Unit",
                       "Quantity",
                       "Total Spent")])

# range of Total Spent
range(Retail_New$`Total Spent`)

# bin Total Spent into 3 equal-width groups
Retail_New$Spending_Group <- cut(Retail_New$`Total Spent`,
  breaks = 3,
  labels = c("Low", "Medium", "High"),
  include.lowest = TRUE)

# frequency of spending groups
table(Retail_New$Spending_Group)

# dates to months
Retail_New$Month <- format(Retail_New$`Transaction Date`,"%B")

# convert Month into a factor in calendar order
Retail_New$Month <- factor(Retail_New$Month,
  levels = month.name,
  ordered = TRUE)

# View frequency of transactions by month
table(Retail_New$Month)

# check new variable
str(Retail_New$Month)

# View updated dataset
View(Retail_New)

# categorical to numbers --> location 
Retail_New$Location_Number <- as.numeric(Retail_New$Location)

# check numerical codes
table(Retail_New$Location,
      Retail_New$Location_Number)

# check new variable
str(Retail_New$Location_Number)

# View updated dataset
View(Retail_New)


# Dummy variables
# online = 1, in-store = 0
Retail_New$Online_Dummy <- as.integer(Retail_New$Location == "Online")

# check dummy variable
table(Retail_New$Location,
      Retail_New$Online_Dummy)

# check updated dataset structure
str(Retail_New)


# Summary Measures

# summary stats for Total Spent
summary(Retail_New$`Total Spent`)

# mean
mean(Retail_New$`Total Spent`)

# median
median(Retail_New$`Total Spent`)

# minimum and maximum
min(Retail_New$`Total Spent`)
max(Retail_New$`Total Spent`)

# range
range(Retail_New$`Total Spent`)

# variance
var(Retail_New$`Total Spent`)

# standard deviation
sd(Retail_New$`Total Spent`)

# coefficient of variation (%)
(sd(Retail_New$`Total Spent`) /
    mean(Retail_New$`Total Spent`)) * 100

# quartiles
quantile(Retail_New$`Total Spent`)

# IQR
IQR(Retail_New$`Total Spent`)

# mode 
spending_frequency <- table(Retail_New$`Total Spent`)

# most frequently occurring value
names(spending_frequency)[spending_frequency == max(spending_frequency)]

install.packages("moments")

library(moments)

# skewness
skewness(Retail_New$`Total Spent`)

# kurtosis
kurtosis(Retail_New$`Total Spent`)

# average Total Spent by Category (aggregate)
aggregate(Retail_New$`Total Spent`,
  by = list(Category = Retail_New$Category),
  FUN = mean)

# average Total Spent by Location (aggregate)
aggregate(Retail_New$`Total Spent`,
  by = list(Location = Retail_New$Location),
  FUN = mean)

# average Total Spent by Payment Method (aggregate)
aggregate(Retail_New$`Total Spent`,
  by = list(Payment_Method = Retail_New$`Payment Method`),
  FUN = mean)

# covariance between Quantity and Total Spent
cov(Retail_New$Quantity,
    Retail_New$`Total Spent`)

# correlation between Quantity and Total Spent
cor(Retail_New$Quantity,
    Retail_New$`Total Spent`)

# boxplot for Total Spent

colors()

boxplot(Retail_New$`Total Spent`,
        main = "Box Plot of Total Spent",
        ylab = "Total Spent ($)",
        col = "deeppink")

# outliers

outliers <- boxplot.stats(Retail_New$`Total Spent`)$out

# display outlier values
outliers

# count number of outliers
length(outliers)

# find lower and upper outlier boundaries
Q1 <- quantile(Retail_New$`Total Spent`, 0.25)
Q3 <- quantile(Retail_New$`Total Spent`, 0.75)

IQR_value <- Q3 - Q1

Lower_Bound <- Q1 - 1.5 * IQR_value
Upper_Bound <- Q3 + 1.5 * IQR_value

Lower_Bound
Upper_Bound

# frequency of each Category
table(Retail_New$Category)

# relative frequency
prop.table(table(Retail_New$Category))

# percentage of transactions by Category
prop.table(table(Retail_New$Category)) * 100

# mode
category_frequency <- table(Retail_New$Category)

names(category_frequency)[category_frequency == max(category_frequency)]

# number of unique categories
nlevels(Retail_New$Category)

# categorical summary
summary(Retail_New$Category)


# Data Visualization with R

# frequency distribution for numerical variable (Quantity)
quantity_frequency <- table(Retail_New$Quantity)

# Display frequency distribution
quantity_frequency

# relative frequency distribution
prop.table(quantity_frequency)

# percentage frequency distribution
prop.table(quantity_frequency) * 100

# histogram of Total Spent
hist(Retail_New$`Total Spent`,
     main = "Histogram of Total Spent",
     xlab = "Total Spent ($)",
     ylab = "Frequency",
     col = "orchid2",
     border = "seagreen",
     breaks = 20)

# bar chart for product categories

# frequency of each product category
category_counts <- table(Retail_New$Category)

# bar chart

category_counts <- table(Retail_New$Category)

par(mar = c(15, 5, 4, 2))

barplot(category_counts,
        main = "Bar Chart of Transactions by Product Category",
        xlab = "",
        ylab = "Number of Transactions",
        col = "peachpuff",
        las = 2,
        cex.names = 0.65,
        cex.main = 1.1)

mtext("Product Category",
      side = 1,
      line = 13,
      cex = 0.9)

# contingency table for Location and Payment Method
location_payment <- table(Retail_New$Location,
  Retail_New$`Payment Method`)

# display contingency table
location_payment

# row percentages
prop.table(location_payment, margin = 1) * 100

# column percentages
prop.table(location_payment, margin = 2) * 100

# stacked column chart

par(mar = c(5, 5, 4, 2))

barplot(t(location_payment),
        beside = FALSE,
        main = "Stacked Column Chart of Payment Methods by Shopping Location",
        xlab = "Shopping Location",
        ylab = "Number of Transactions",
        col = c("lightpink", "lightblue", "plum"),
        legend.text = TRUE,
        args.legend = list(
          x = "topright",
          cex = 0.8,
          bty = "n"))

# scatter plot (relationship between Quantity and Total Spent)
plot(Retail_New$Quantity,
     Retail_New$`Total Spent`,
     main = "Scatter Plot of Quantity vs. Total Spent",
     xlab = "Quantity Purchased",
     ylab = "Total Spent ($)",
     col = "goldenrod",
     pch = 16,
     cex = 0.5)

# regression line
abline(lm(`Total Spent` ~ Quantity,
          data = Retail_New),
       col = "skyblue",
       lwd = 2)

# bubble chart (Quantity, Total Spent, Price Per Unit)

bubble_size <- Retail_New$`Price Per Unit` / 5

plot(Retail_New$Quantity,
     Retail_New$`Total Spent`,
     main = "Bubble Chart of Retail Transactions",
     xlab = "Quantity Purchased",
     ylab = "Total Spent ($)",
     cex = bubble_size,
     pch = 21,
     bg = "lemonchiffon",
     col = "slateblue")


# line chart of monthly retail transactions

# count transactions by month
monthly_transactions <- table(Retail_New$Month)

# create line chart

plot(monthly_transactions,
     type = "o",
     main = "Line Chart of Monthly Retail Transactions",
     xlab = "Month",
     ylab = "Number of Transactions",
     col = "peru",
     lwd = 2,
     pch = 16,
     xaxt = "n")

# month labels
axis(1,
     at = 1:12,
     labels = month.abb)


# heatmap of Product Category and Payment Method

# contingency table
category_payment <- table(
  Retail_New$Category,
  Retail_New$`Payment Method`
)

# display contingency table
category_payment

# heatmap
heatmap(category_payment,
        main = "Heat Map of Category vs. Payment",
        col = colorRampPalette(c("tomato",
                                 "snow4",
                                 "salmon4"))(100),
        scale = "none",
        Rowv = NA,
        Colv = NA,
        margins = c(8, 15),
        cexRow = 0.7,
        cexCol = 0.8,
        cex.main = 0.7)


