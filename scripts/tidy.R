# install.packages("tidyverse")
library(tidyverse)
seqs <- read.csv("./data/samples.csv")

# 1.Only the Mus musculus samples, columns sample and length

seqs |>
  filter(organism == "Mus musculus") |>
  select(sample, length)

#2. Top 3 samples by gc_content
seqs |>
  slice_max(gc_content, n=3)

#3. Add length_kb, then sort by it
seqs |>
  mutate(length_kb = length/1000)

#4. Per organism: number of samples + mean gc_content + mean length
seqs |>
  group_by(organism) |>
  summarise(number_of_samples = n(),
            mean_gc_content = mean(gc_content),
            mean_length = mean(length))

#5. How many samples have length > 1000?  Bonus: what % of all samples is that?
seqs |>
  summarise(
  length_more_than_1000 = sum(length > 1000),
  length_more_than_1000_percent = sum(length > 1000, sort = TRUE)/n()*100) 


  

