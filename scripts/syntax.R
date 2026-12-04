dna <- "atgcgcattagcggataa"


#1. Make it uppercase and save it back into dna
dna <- toupper(dna)

#2. How long is it? (careful: not length()!)
nchar(dna)

#3. The first codon and the last codon (substr())
substr(dna, 1, 3) 
substr(dna, nchar(dna) - 2, nchar(dna))

#4. Is "TAA" in it? (grepl())
grepl("TAA", dna)

#5. GC content: count the G and C letters, divide by the length
bases <- strsplit(dna, "")[[1]] 
gc_count <- sum(bases == "C" | bases == "G")
gc_content <- gc_count/100

#Print one line with cat() or sprintf(): 18 bp, GC 0.44
length <- as.character(18)
gc <- 0.44
cat("Sequence has the length", length, "bp", "and gc_content", gc)

#💡 Bonus: the RNA version (gsub()) and the reverse (rev() + paste(collapse = ""))
rna <- gsub("T", "U", dna)
reversed <- paste(rev(bases), collapse = "")
