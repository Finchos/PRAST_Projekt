
#===========================
# Nacteni Dat
#===========================


data <- read.csv("student_data.csv")

data_bez_nul <- subset(data, G3 > 0)

data_internet_ano <- subset(data, internet == "yes")
data_internet_ne <- subset(data, internet == "no")





#===========================
# Deskriptivni Statistiky
#===========================


# obecna funkce

descr_stats <- function(column){
  data.frame(
    N      = sum(!is.na(column)),
    Prumer = round(mean(column, na.rm = TRUE), 2),
    Median = round(median(column, na.rm = TRUE), 2),
    SD     = round(sd(column, na.rm = TRUE), 2),
    Min    = round(min(column, na.rm = TRUE), 2),
    Q1     = round(quantile(column, 0.25, na.rm = TRUE, names = FALSE), 2),
    Q3     = round(quantile(column, 0.75, na.rm = TRUE, names = FALSE), 2),
    Max    = round(max(column, na.rm = TRUE), 2)
  )
}

# tabulka s deskriptivnima statistikama

desc_table <- rbind(
  "Známka (všichni)"       = descr_stats(data$G3),
  "Známka – internet: ano" = descr_stats(data_internet_ano$G3),
  "Známka – internet: ne"  = descr_stats(data_internet_ne$G3),
  "Absence"                = descr_stats(data$absences),
  "Čas studia"             = descr_stats(data$studytime)
)

print(desc_table)





#===========================
# Grafy
#===========================


# histogramy

pdf("histogramy_internet.pdf", width = 10, height = 5, encoding = "CP1250")

par(mfrow = c(1, 2))

hist(data_internet_ano$G3,
     freq = FALSE,
     main = "Známky – s internetem",
     xlab = "Známka",
     ylab = "Počet studentů",
     xlim = c(0, 20),
     ylim = c(0, 0.15),
     col  = "lightblue")

hist(data_internet_ne$G3,
     freq = FALSE,
     main = "Známky – bez internetu",
     xlab = "Známka",
     ylab = "Počet studentů",
     xlim = c(0, 20),
     ylim = c(0, 0.15),
     col  = "lightcoral")

dev.off()


# boxploty

pdf("boxplot_internet.pdf", width = 7, height = 5, encoding = "CP1250")

boxplot(G3 ~ internet,
        data  = data,
        main  = "Známka podle přístupu k internetu",
        xlab  = "Přístup k internetu",
        ylab  = "Známka",
        names = c("Ne", "Ano"),
        col   = c("lightcoral", "lightblue"),
        ylim  = c(0, 20))

dev.off()

pdf("boxplot_studytime.pdf", width = 7, height = 5, encoding = "CP1250")

boxplot(G3 ~ studytime,
        data = data,
        main = "Známka G3 podle doby učení",
        xlab = "Doba učení (kategorie 1–4)",
        ylab = "Známka",
        col = "lightgreen",
        ylim = c(0, 20))

dev.off()


# linearni regrese

pdf("bodovy_graf_absence.pdf", width = 7, height = 5, encoding = "CP1250")

plot(data_bez_nul$absences, data_bez_nul$G3,
     main = "Vztah mezi absencí a známkou",
     xlab = "Počet absencí",
     ylab = "Známka",
     pch  = 19,
     col  = "blue",
     ylim = c(0, 20))

abline(lm(G3 ~ absences, data = data_bez_nul),
       col = "red",
       lwd = 2)

dev.off()





#===========================
# Statisticke Testy
#===========================


# test normality (Shapiro-Wilkuv test)

shapiro.test(data_internet_ano$G3)
shapiro.test(data_internet_ne$G3)


# Kruskal-Wallisuv test

kruskal.test(G3 ~ internet, data = data)


# Spearmanova korelace

cor.test(data$studytime, data$G3, method = "spearman")

cor.test(data$absences, data$G3, method = "spearman")

cor.test(data_bez_nul$absences, data_bez_nul$G3, method = "spearman")


# linearni regrese
model_regrese <- lm(G3 ~ absences, data = data_bez_nul)

# Vypis
summary(model_regrese)



