##this script is for finding mitochondrial pathways in the human proteomics data
setwd("/Users/teestanaskar/Dropbox/Teesta/Placenta/Human.Placenta/bothsex/Proteomics/")
library(tidyverse)
library(dplyr)
library(data.table)
library(readxl)
library(openxlsx)
#loading DEPs
#for human
DEP = read.xlsx("DEPnadVOLCANO/DEP.combined/bothsexDEP.nostress50humanplacenta.xlsx", sheet = 3)
#for rat
DEP = read.xlsx("/Users/teestanaskar/Dropbox/Teesta/Placenta/Rat_placenta/Proteomics/data/DE analysis_.01 n 1.5fc_Veh vs Treated.xlsx", sheet = 3)
#loading mito database
mito = read.xlsx("MitoCarta3/Copy of Human.MitoCarta3.0.xlsx", sheet = 4)
# Split proteins in MT database into individual proteins
mito$genes <- strsplit(mito$Genes, ",\\s*") # Split by ", "
# Function to find overlaps
mylist = DEP$Genes

find_overlaps <- function(mylist, MitoPathways.Hierarchy) {
  overlap <- intersect(mylist, MitoPathways.Hierarchy)
  list(Count = length(overlap), Overlap_Proteins = overlap)
}
# Apply the function to each pathway
results <- lapply(mito$genes, find_overlaps, mylist)

# Combine results into a data frame
results_df <- data.frame(
  Pathway = mito$MitoPathways.Hierarchy,
  Overlap_Count = sapply(results, `[[`, "Count"),
  Overlap_Proteins = sapply(results, function(x) paste(x$Overlap_Proteins, collapse = ", "))
)
##saving
write.csv(results_df, "DEPinMitodatabase.csv")
if (!requireNamespace("VennDiagram", quietly = TRUE)) {
  install.packages("VennDiagram")
}
library(VennDiagram)

# Calculate the percentage of proteins present in each pathway
results_df$Percentage <- (results_df$Overlap_Count / length(mylist)) * 100
# Select pathways for the Venn diagram
selected_pathways <- list(
  Pathway1 = mt_database$Protein_List[[1]],  # Replace indices as needed
  Pathway2 = mt_database$Protein_List[[2]], 
  Pathway3 = mt_database$Protein_List[[3]]
)
