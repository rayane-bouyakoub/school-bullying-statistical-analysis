#------------------------ TP1 AFCM-AFC -------------------------------#

#----------- Nom et prénom(s) étudiant 1: ABOUD Ibrahim --------------#

#----------- Nom et prénom(s) étudiant 1: BOUYAKOUB Rayane -----------#

#------------------------ Groupe: 2 SID 1 ----------------------------#

# ------- Installer les packages si vous ne les avez pas sur votre machine.
install.packages("readr") 
install.packages("corrplot")
install.packages("gplots")
install.packages("FactoMineR")
install.packages("factoextra")

# -------- Importer les packages nécessaires
library("readr") # Charger le package readr, ce package permet de lire un tableau de données sauvegardé comme un fichier csv.
library("FactoMineR") # Charger le package FactoMineR pour effectuer une AFC.

# -------- Autres libraries pour la visualisation
library("gplots")
library("factoextra")
library("corrplot")

# -------------- Effectuer L'AFC
data <- read_csv('Bullying_2018.csv') # Lire le tableau de données.
tableaucontingence <- table(data$Felt_lonely, data$Close_friends) # Croiser les deux variables "Felt_lonely" et "Close_friends".
tableaucontingence # Visualiser le tableau de contingence obtenu.
resultat_afc <- CA(tableaucontingence, graph = FALSE)
summary(resultat_afc) # Pour avoir le résultat du test de khi-deux, les valeurs propres ainsi que la projection des profils lignes et colonnes.
resultat_afc$call$marge.row # Poids des profils lignes.
resultat_afc$call$marge.col # Poids des profils colonnes.
plot(resultat_afc) # Visualiser la projection des profils lignes et des profils colonnes dans un sous-espace de dimension 2.

# ------------------------------- Autres visualisations ---------------------------------------#

#-------- Visualisation du tableau de contingence
dt <- as.table(as.matrix(tableaucontingence))
balloonplot(t(dt), main="Degré de solitude VS Nombre d'amis proches", xlab="Nbr d'amis proches", ylab="Degré de solitude", label = FALSE)


# ---------- L'éboulis des valeurs propres
fviz_screeplot(resultat_afc, addlabels = TRUE)


#------------------------------ Qualité de représentation des profils lignes -------------------------------------------------#
# ----------- Qualité de représentation des profils lignes sur le premier plan factoriel (le résultat sera affiché sur le plan)
fviz_ca_row(resultat_afc, col.row = "cos2", gradient.cols = c("#00AFBB", "#E7B800","#FC4E07"), repel = TRUE)
# ------------ Qualité de représentation de la projection des profils lignes sur le premier plan factoriel (sous forme d'un histogramme)
fviz_cos2(resultat_afc, choice="row", axes=1:2)
# ----------- Qualité de représentation de la projection des profils lignes sur le premier axe
fviz_cos2(resultat_afc, choice="row", axes=1)
# ----------- Qualité de représentation de la projection des profils lignes sur le deuxième axe
fviz_cos2(resultat_afc, choice="row", axes=2)
# ----------- Qualité de représentation de la projection des profils lignes sur le troisième axe
fviz_cos2(resultat_afc, choice="row", axes=3)
# ----------- Qualité de représentation de la projection des profils lignes sur toutes les dimensions
corrplot(resultat_afc$row$cos2, is.corr=FALSE)


#------------------------------ Contribution absolues des profils lignes -------------------------------------------------#
fviz_ca_row(resultat_afc, col.row = "contrib", gradient.cols = c("#00AFBB", "#E7B800","#FC4E07"), repel = TRUE)
# ------------ Contributions absolues des profils lignes sur la construction du premier plan factoriel (sous forme d'un histogramme)
fviz_contrib(resultat_afc, choice="row", axes=1:2)
# ----------- Contributions absolues des profils lignes sur la construction du premier axe factoriel
fviz_contrib(resultat_afc, choice="row", axes=1)
# ----------- Contributions absolues des profils lignes sur la construction du deuxième axe factoriel
fviz_contrib(resultat_afc, choice="row", axes=2)
# ----------- Contributions absolues des profils lignes sur la construction du troisième axe factoriel
fviz_contrib(resultat_afc, choice="row", axes=3)
# ----------- Contributions absolues des profils lignes sur la construction des différents axes factoriels.
corrplot(resultat_afc$row$contrib, is.corr=FALSE)


#------------------------------ Qualité de représentation des profils colonnes -------------------------------------------------#
# ----------- Qualité de représentation de la projection des profils colonnes sur le premier plan factoriel (le résultat sera affiché sur le plan)
fviz_ca_col(resultat_afc, col.col = "cos2", gradient.cols = c("#00AFBB", "#E7B800","#FC4E07"), repel = TRUE)
# ------------ Qualité de représentation de la projection des profils colonnes sur le premier plan factoriel (sous forme d'un histogramme)
fviz_cos2(resultat_afc, choice="col", axes=1:2)
# ----------- Qualité de représentation de la projection des profils colonnes sur le premier axe
fviz_cos2(resultat_afc, choice="col", axes=1)
# ----------- Qualité de représentation de la projection des profils colonnes sur le deuxième axe
fviz_cos2(resultat_afc, choice="col", axes=2)
# ----------- Qualité de représentation de la projection des profils colonnes sur le troisième axe
fviz_cos2(resultat_afc, choice="col", axes=3)
# ----------- Qualité de représentation de la projection des profils colonnes sur toutes les dimensions
corrplot(resultat_afc$col$cos2, is.corr=FALSE)



#------------------------------ Contribution absolues des profils colonnes -------------------------------------------------#
fviz_ca_col(resultat_afc, col.col = "contrib", gradient.cols = c("#00AFBB", "#E7B800","#FC4E07"), repel = TRUE)
# ------------ Contributions absolues des profils lignes sur la construction du premier plan factoriel (sous forme d'un histogramme)
fviz_contrib(resultat_afc, choice="col", axes=1:2)
# ----------- Contributions absolues des profils lignes sur la construction du premier axe factoriel
fviz_contrib(resultat_afc, choice="col", axes=1)
# ----------- Contributions absolues des profils lignes sur la construction du deuxième axe factoriel
fviz_contrib(resultat_afc, choice="col", axes=2)
# ----------- Contributions absolues des profils lignes sur la construction du troisième axe factoriel
fviz_contrib(resultat_afc, choice="col", axes=3)
# ----------- Contributions absolues des profils lignes sur la construction des différents axes factoriels.
corrplot(resultat_afc$col$contrib, is.corr=FALSE)



#-------- Visualize the asymmetric biplot
fviz_ca_biplot(resultat_afc, map ="rowprincipal", arrow = c(TRUE, TRUE), repel = TRUE)