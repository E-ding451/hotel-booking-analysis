### STAT 355 Final Project - Eric Ding ###

# This script uses base R and requires no additional packages.
# Before running, set the working directory to the folder
# containing hotel_bookings.csv.

### Reading in Dataset and Exploration ###

hotel <- read.csv("hotel_bookings.csv")

head(hotel)

dim(hotel)

hotel$total_nights <- hotel$stays_in_week_nights +
                      hotel$stays_in_weekend_nights

# Categorical variable summaries
summary(as.factor(hotel$hotel))
summary(as.factor(hotel$is_canceled))
summary(as.factor(hotel$is_repeated_guest))
summary(as.factor(hotel$market_segment))
summary(as.factor(hotel$arrival_date_month))

# Numerical variable summaries
summary(hotel$lead_time)
summary(hotel$adults)
summary(hotel$children)
summary(hotel$total_nights)
summary(hotel$adr)

# Market Segments
barplot(table(hotel$market_segment),
        main = "Bookings by Market Segment",
        ylab = "Number of Bookings",
        col = "lightblue",
        cex.names = 0.7)

# Lead Time
hist(hotel$lead_time,
     main = "Distribution of Booking Lead Time",
     xlab = "Lead Time (Days)",
     col = "lightblue",
     breaks = 40)

# ADR (Average Daily Rate)
boxplot(hotel$adr, main = "Distribution of Average Daily Rate")

### Q1 ###
new_guest <- subset(hotel, is_repeated_guest==0)

returning <- subset(hotel, is_repeated_guest==1)

canceled <- c(sum(new_guest$is_canceled==1), sum(returning$is_canceled==1))

total <- c(nrow(new_guest), nrow(returning))

# View the 2 cancellation rates as percentages
100 * canceled / total

# Use 2 sample proportion z test to find if new_guest cancellation
# rate is higher
prop.test(x=canceled, n=total, alternative="greater")

### Q2 ###
table(hotel$market_segment)

# Mean lead time by market segment
tapply(hotel$lead_time, hotel$market_segment, mean)

# Standard deviation by market segment
tapply(hotel$lead_time, hotel$market_segment, sd)

# Visualization of Distribution
boxplot(lead_time ~ market_segment, data = hotel,
        main = "Booking Lead Time by Market Segment",
        xlab = "Market Segment",
        ylab = "Lead Time (Days)",
        col = "lightblue",
        cex.axis = 0.7)

model <- aov(lead_time ~ market_segment, data = hotel)
summary(model)

# Assumption Checking
qqnorm(model$residuals)
qqline(model$residuals)

# Post-hoc Pairwise Comparisons
TukeyHSD(model)

### Q3 ###
summary(hotel$adr) #average daily rate

#regression model
full_model <- lm(adr ~ hotel + lead_time + market_segment +
                 adults + children + total_nights + arrival_date_month +
                 is_repeated_guest, data = hotel)

summary(full_model)

#backwards stepwise model selection
reduced_model <- step(full_model, direction = "backward", trace = 0)

summary(reduced_model)

anova(reduced_model, full_model)

# checking assumptions
plot(fitted(reduced_model), residuals(reduced_model),
     xlab = "Fitted Values",
     ylab = "Residuals",
     main = "Residuals vs. Fitted Values")
abline(h = 0, col = "red")

qqnorm(reduced_model$residuals)
qqline(reduced_model$residuals, col = "red")

# post-hoc predicting

new_booking <- data.frame(
    hotel = "City Hotel",
    lead_time = 30,
    market_segment = "Direct",
    adults = 2,
    children = 0,
    total_nights = 3,
    arrival_date_month = "July",
    is_repeated_guest = 0
)

predict(reduced_model, newdata = new_booking,
        interval = "prediction", level = 0.95)

# repeat but removing outlier
hotel_modified <- hotel[-which.max(hotel$adr), ]

model2 <- update(full_model, data = hotel_modified)

summary(model2)

