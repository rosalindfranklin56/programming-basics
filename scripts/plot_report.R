getwd()
samples <- read.csv("data/samples.csv")
length(samples)
summary(samples)
hist(samples$length)
plot(samples$gc_content, samples$length,
     xlab = "GC content",
     ylab = "Lengths",
     col = "blue",
     pch = 19)

png("results/gc_lengths.png", width = 800, height = 600)
plot(samples$gc_content, samples$length,
     xlab = "GC content",
     ylab = "Lengths",
     col = "blue",
     pch = 19)
dev.off()