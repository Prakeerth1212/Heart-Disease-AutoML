library(tidyverse)
h<-read.csv("D:/Projects/P2/data/heart.csv")
cat('Rows: ',nrow(h),'\n')
cat('Columns: ',ncol(h),'\n');
cat('\nSummary \n')
print(summary(h))
cat('\nMissing values:\n')
print(colSums(is.na(h)))
cat('\nTarget distribution\n')
print(table(h$target))
png("D:/Projects/P2/report/plot_target.png")
barplot(table(h$target),
        names.arg = c("No Disease", "Heart Disease"),
        col = c("#2ECC71", "#E74C3C"),
        main = "Heart Disease Distribution",
        ylab = "Count")
dev.off()
cat("\nEDA complete! Plot saved to report folder.\n")
