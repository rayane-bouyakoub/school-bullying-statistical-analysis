#------------------------ TP1 AFCM-AFC -------------------------------#

#----------- Nom et prénom(s) étudiant 1: ABOUD Ibrahim --------------#

#----------- Nom et prénom(s) étudiant 1: BOUYAKOUB Rayane -----------#

#------------------------ Groupe: 2 SID 1 ----------------------------#

library(FactoMineR)
library(factoextra)
library('readr')
setwd("C:/Users/Hassiba Informatique/Documents/Programming languages/R")
options(digits = 7)    # Default is 7
options(scipen = 0)    # Default is 0

# Importing the data
data <- read.csv("Bullying_2018-2.csv", sep=",", header=TRUE)

# reviewing the data
head(data)

# removing the record number since it won't be used
data <- subset(data, select = -record)
data <- subset(data, select = -ob)
data <- subset(data, select = -misses)
data <- subset(data, select = -lonely)
data <- subset(data, select = -fight)
data <- subset(data, select = -attacked)


# checking whether the variables are categorical
str(data)

# changing the type to categorical 'or factor' if needed
data <- data.frame(lapply(data, as.factor))
str(data)

# review the dimensions of our table
dim(data)

# summary "frequency of each categorical variable"
summary(data)

# plotting the frequencies
for (i in 1:ncol(data)) {
  dev.new() # to not overwrite the windows
  plot(data[,i], main=colnames(data)[i],
       ylab = "Count", col="steelblue", las = 2)
  }

# creating the disjunctive table "for visualisation purposes only"
data_disjunctive <- tab.disjonctif(data)
head(data_disjunctive)

# creating a subset of data if the program could not handel big row numbers
subset_data <- data[sample(1:nrow(data), 100), ]

var <- data

# cleaning the data "it was already done in excel, but this is a faster way"
dim(var)
var <- var[, sapply(var, function(x) length(unique(x)) > 1)] # remove constant columns
dim(var)
var <- na.omit(var) # remove rows with null values
dim(var)

# doing an MCA on the cleaned data
afcm <- MCA(var,graph=TRUE)

# check all information provided after MCA calculation
print(afcm)

str(afcm)

# extract eigenvalues "valeur propre" coresponding to each axis
eigenVal <- get_eigenvalue(afcm) # needs factoextra libary
eigenVal

# visualisation of the percentage of inertia presented by each axiswh
fviz_eig(afcm, addlabels = TRUE) # add "ncp=Inf" to the parameters to check all axis

# visualise the biplot of individuals and variable categories together "appears also when doing MCA"
fviz_mca_biplot(afcm,ggtheme = theme_minimal())

# CATEGORIES
# extracting cordinates, cos2 "representation quality" and contribution of each variable category
var_stats<-get_mca_var(afcm)
var_stats$contrib # replace cos2 with contrib or coord

afcm$call$marge.li

# visualize the correlation between variables and the mca principal dimensions
fviz_mca_var(afcm, choice = "mca.cor", ggtheme = theme_minimal())

# to visualise categories only
fviz_mca_var(afcm, repel=TRUE, ggtheme = theme_minimal())


# The plot above shows the relationships between variable categories.
# It can be interpreted as follow:
 
# Variable categories with a similar profile are grouped together.
# Negatively correlated variable categories are positioned on opposite 
# sides of the plot origin (opposed quadrants).
# The distance between category points and the origin measures the
# quality of the variable category on the factor map. Category points 
# that are away from the origin are well represented on the factor map.

# Visualise categories and coloring them by representation quality "cos2"
fviz_mca_var(afcm, col.var = "cos2",gradient.cols = c("#FC4E07", "#E7B800", "#00AFBB"), repel = TRUE, ggtheme = theme_minimal())

# visualise the cos2 for the first two axis of each variable category "in a bar chart"
fviz_cos2(afcm, choice = "var", axes = 1:2)

# check contributions in percentage of each variable category to building each dimension
var_stats$contrib

# visualisation of top 15 Contributions of variables to dimension 1
fviz_contrib(afcm, choice = "var", axes = 1, top = 15)
# visualisation of top 15 Contributions of variables to dimension 2
fviz_contrib(afcm, choice = "var", axes = 2, top = 15)

# visualise the contributions of all variables to the entire plan "1st and 2nd axis"
fviz_contrib(afcm, choice = "var", axes = 2)

# Visualise categories and coloring them by contribution
fviz_mca_var(afcm, col.var = "contrib",gradient.cols = c("#00AFBB", "#E7B800", "#FC4E07"), repel = TRUE, ggtheme = theme_minimal())

# INDIVIDUALS
ind_stats <- get_mca_ind(afcm)
head(ind_stats$coord,100)
head(ind_stats$cos2,100)
head(ind_stats$contrib,100)

# visualising individuals and coloring them depending on their representation
fviz_mca_ind(afcm, col.ind = "cos2",gradient.cols = c("#00AFBB", "#E7B800", "#FC4E07"),ggtheme = theme_minimal())

# Cos2 of individuals
fviz_cos2(afcm, choice = "ind", axes = 1:2, top = 20)
# Contribution of individuals to the dimensions
fviz_contrib(afcm, choice = "ind", axes = 1:2, top = 20)

# plot individuals by groups "according to categories of the same variable, for example lonely "
fviz_mca_ind(afcm, 
             label = "none", # hide individual labels
             habillage = "fight", # color by groups 
             palette = c("#00AFBB", "#E7B800","#eb4034","#dc34eb","#34eb37","#3437eb","#eb7a34","#a8eb34"), #as many colors as there are categories in the variable
             addEllipses = TRUE, ellipse.type = "confidence",
             ggtheme = theme_minimal()) 

fviz_mca_biplot(afcm, ggtheme = theme_minimal())

description <- dimdesc(afcm, axes = c(1,2))
# Description of dimension 1
description [[1]]
# Description of dimension 2
description [[2]]





