data(iris)
head(iris)
str(iris)
setosa <- subset(iris, Species == "setosa")
versicolor <- subset(iris, Species == "versicolor")
t.test(setosa$Petal.Length, versicolor$Petal.Length)
boxplot(Petal.Length ~ Species, data = iris,
        col = c("pink","lightblue","lightgreen"),
        main = "Petal Length Comparison",
        ylab = "Petal Length")
anova_result <- aov(Petal.Length ~ Species, data = iris)
summary(anova_result)