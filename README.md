# School Bullying Statistical Analysis 📊

A comprehensive statistical analysis of school bullying patterns using **Multiple Correspondence Analysis (MCA)** and **Correspondence Analysis (CA)** techniques.

## 📋 Project Overview

This project analyzes the 2018 Argentina **Global School-Based Student Health Survey (GSHS)** dataset to understand the complex relationships between different forms of school harassment and various sociodemographic factors affecting students.

### Key Research Questions
- What are the relationships between different types of bullying (in-school, off-campus, cyberbullying)?
- How do social support factors influence bullying experiences?
- What is the relationship between loneliness and social connections among students?

## 🔍 Methodology

### Part 1: Multiple Correspondence Analysis (MCA/AFCM)
- Analysis of 17 categorical variables from 32,938 student responses
- Identification of bullying patterns and associated factors
- Visualization of relationships between variables and individuals

### Part 2: Correspondence Analysis (CA/AFC)
- Focused analysis on the relationship between loneliness and close friendships
- Construction and analysis of contingency tables
- Statistical validation using chi-square tests

## 📊 Dataset

**Source**: Kaggle - Global School-Based Student Health Survey (GSHS) Argentina 2018

**Key Variables**:
- Bullying experiences (in-school, off-campus, cyber)
- Demographic information (age, gender)
- Social factors (friendships, family support)
- Behavioral indicators (absenteeism, physical conflicts)
- Emotional well-being (loneliness, social isolation)

**Sample Size**: 32,938 students after data cleaning

## 🛠️ Technologies Used

- **R** (Primary analysis language)
- **FactoMineR** - Multivariate analysis
- **factoextra** - Enhanced visualizations
- **readr** - Data import
- **corrplot** - Correlation visualizations
- **gplots** - Advanced plotting

## 📁 Repository Structure

```
├── tp1_afcm.r                    # MCA analysis script
├── tp1_afc.r                     # CA analysis script  
├── Bullying_2018.csv             # Original dataset
├── Bullying_2018-2.csv           # Processed dataset
├── Rapport_TP1_ANAD_ABOUD_BOUYAKOUB_2SD1.pdf  # Detailed report (in French)
└── README.md                     # This file
```

## 📈 Key Findings

### 🎯 Main Discoveries

1. **Bullying Correlation**: Strong correlation between different types of bullying - students experiencing one form are likely to experience others.

2. **Social Support Impact**: Students with peer support and parental understanding are significantly less likely to be bullied.

3. **Loneliness-Friendship Relationship**: Strong inverse correlation between number of close friends and feelings of loneliness (χ² test p-value = 0).

4. **Age Factor**: Students aged 17+ show higher levels of social isolation compared to younger peers.

### 📊 Statistical Results

- **MCA Dimensions**: First two dimensions capture 13% of total variance
- **CA Performance**: 99.87% of information retained in the first factorial plane
- **Sample Representation**: 32,938 students across multiple demographic categories

## 🎨 Visualizations

The project includes comprehensive visualizations:

- **Biplots**: Individual and variable projections
- **Contribution Charts**: Variable contributions to each dimension
- **Quality Representations**: cos² visualizations for interpretation quality
- **Correlation Plots**: Relationships between categorical variables
- **Contingency Analysis**: Cross-tabulations and association patterns

## 👥 Authors

- **ABOUD Ibrahim**
- **BOUYAKOUB Rayane**

**Academic Context**: École Nationale Supérieure d'Informatique (ESI) - 2nd Year Master's in Intelligent Systems and Data (SID)

**Supervisor**: HAMDAD Leila

**Academic Year**: 2024-2025

## 📚 Academic Context

This project was completed as part of the **ANAD (Data Analysis and Mining)** course, demonstrating advanced statistical analysis techniques for understanding complex social phenomena in educational settings.

## 🔍 Future Work

- Extend analysis to include additional demographic variables
- Apply machine learning techniques for predictive modeling
- Cross-cultural comparison with other GSHS datasets
- Longitudinal analysis if multi-year data becomes available

## 📄 License

This project is developed for academic purposes. Dataset usage follows Kaggle's terms of service.

## 🤝 Contributing

This is an academic project, but suggestions and discussions about the methodology are welcome through issues and pull requests.

---

*For detailed methodology and results in French, please refer to the comprehensive report: `Rapport_TP1_ANAD_ABOUD_BOUYAKOUB_2SD1.pdf`*