install.packages("read.csv")

Retail <- read.csv("retail_store_sales.csv")

View(Retail)

names(Retail)
dim(Retail)
summary(Retail)

#Cluster Analysis

Retail_Sub <- subset(Retail,
                     select = c(Price.Per.Unit,
                                Quantity,
                                Location,
                                Transaction.Date,
                                Total.Spent))

View(Retail_Sub)

#Missing values

colSums(is.na(Retail_Sub))

Retail_Sub <- na.omit(Retail_Sub)

dim(Retail_Sub)

#numeric

Retail_Sub$Online <- ifelse(Retail_Sub$Location == "Online", 1, 0)

#weekend purchasing variable

Retail_Sub$Transaction.Date <- as.Date(Retail_Sub$Transaction.Date)

Retail_Sub$Weekend <- ifelse(
  weekdays(Retail_Sub$Transaction.Date) %in% c("Saturday", "Sunday"),
  1, 0)

Cluster_Data <- Retail_Sub[, c("Price.Per.Unit",
                               "Quantity",
                               "Online",
                               "Weekend")]


Cluster_Scale <- scale(Cluster_Data)

#k-means clustering

set.seed(123)

Retail_Kmeans <- kmeans(Cluster_Scale,
                        centers = 2,
                        nstart = 25)

Retail_Kmeans

#number of observations
Retail_Kmeans$size

#cluster centroids
Retail_Kmeans$centers

aggregate(Cluster_Data,
          by = list(Cluster = Retail_Kmeans$cluster),
          FUN = mean)

#creating clusters 1 and 2

Retail_Sub$Cluster <- Retail_Kmeans$cluster

Cluster1 <- subset(Retail_Sub, Cluster == 1)

Cluster2 <- subset(Retail_Sub, Cluster == 2)

View(Cluster1)

View(Cluster2)

nrow(Cluster1)

nrow(Cluster2)

#average price/unit by cluster

tapply(Retail_Sub$Price.Per.Unit,
       Retail_Sub$Cluster, mean)

#average quantity by cluster

tapply(Retail_Sub$Quantity,
       Retail_Sub$Cluster, mean)

#average total spent by cluster

tapply(Retail_Sub$Total.Spent,
       Retail_Sub$Cluster, mean)

#shopping location by cluster

table(Retail_Sub$Cluster, Retail_Sub$Location)

#weekend shopping by cluster

table(Retail_Sub$Cluster, Retail_Sub$Weekend)

#plot visualization

plot(Retail_Sub$Price.Per.Unit,
     Retail_Sub$Quantity,
     col = c("orange2","orchid3")[Retail_Sub$Cluster],
     pch = 19,
     main = "Retail Transaction Clusters",
     xlab = "Price Per Unit ($)",
     ylab = "Quantity Purchased")

legend("topright",
       legend = c("Cluster 1", "Cluster 2"),
       col = c("orange2","orchid3"),
       pch = 19)

#Predictive Analysis

Model_Data <- Cluster1

#partitioning the data (70% training, 30% testing)

set.seed(123)

Train <- sample(1:nrow(Model_Data),
                      size = floor(0.70 * nrow(Model_Data)))

Training <- Model_Data[Train, ]

Testing <- Model_Data[-Train, ]

#running multiple linear regression (excluding price per unit since total spent is typically price*quantity)

Model <- lm(Total.Spent ~ Quantity + Online + Weekend,
            data = Training)

summary(Model)

#goodness of fit

Predicted <- predict(Model, newdata = Testing)

head(Predicted)

#rmse

sqrt(mean((Testing$Total.Spent - Predicted)^2))

mean(Testing$Total.Spent)

#actual and predicted spending plot

colors()
plot(Testing$Total.Spent,
     Predicted,
     main = "Actual vs. Predicted Spending",
     xlab = "Actual Total Spending ($)",
     ylab = "Predicted Total Spending ($)",
     col = "bisque4",
     pch = 19)

abline(0, 1, col = "deeppink", lwd = 2)
