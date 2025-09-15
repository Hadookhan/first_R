library(tidyverse) # Imports tidyverse package

data() # Lists predefined datasets
View(mpg) # Shows table-format of dataset
?mpg # Information on dataset

glimpse(mpg) # Prints overview of dataset

filter(mpg, cty >= 20) # Filters dataset via cty feature
mpg_efficient <- filter(mpg, cty >= 20) # Saves filtered dataset to variable
View(mpg_efficient) # View newly filtered dataset

# Filter example
mpg_ford <- filter(mpg, manufacturer == "ford")
View(mpg_ford)

# mutate creates new column with specified formula
mpg_metric <- mutate(mpg, cty_metric = 0.425144*cty)
glimpse(mpg_metric)

# R pipes: pass in a first argument by using first arg followed by '%>%' syntax (ctrl+shft+M shortcut)
mpg_metric <- mpg %>% 
  mutate(cty_metric = 0.425144*cty) # Only requires second arg as first arg is fulfilled

# groups dataset by a specified feature
mpg_class_mean <- mpg %>% 
                    group_by(class) %>% 
                      summarise(mean(cty), # Reduces columns and data to summary features
                                median(cty))
View(mpg_class_mean)

# Data visualization with ggplot2
ggplot(mpg, aes(x = cty)) + # aes: variables used in plot
  geom_histogram() + # Specifies type of plot
  labs(x = "City mileage") # Change axis label

# ggplot using %>% syntax
mpg %>% 
  ggplot(aes(x = cty,
             y = hwy,
             color = class)) + # city mileage against highway mileage, colour coded by class (classification plot)
  geom_point() + # Scatter plot
  #geom_smooth(method = "lm") + # Creates line of best fit (regression line) with specified regressive method (this is linear regression)
  labs(x = "City mileage",
       y = "Highway mileage")





