#Make a vector of 6 sequence lengths
seq_lengths <- c(22, 255, 175, 355, 1024)

#Print the mean, max and sorted values
mean(seq_lengths)
max(seq_lengths)
sort(seq_lengths)

#Print only the lengths above 100
seq_lengths[seq_lengths > 100]

#Build a data frame with name, length, gc (6 rows)
df_seq = data.frame(
  name = c("seq1", "seq2", "seq3", "seq4", "seq5"),
  length = c(seq_lengths),
  gc = c(0.55, 0.42, 0.43, 0.65, 0.51)
)

#Add a gc_percent column
df_seq$gc_percent <- df_seq$gc*100

#Print only rows with GC above 50% 
df_seq[df_seq$gc_percent >50, ]

#Bonus: summary(seqs) — what does it give you?
summary(df_seq)

