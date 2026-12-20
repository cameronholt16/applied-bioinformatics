### Question 2

#a
translation_table = read.table("codesonne.txt")

#d
translate_raw_nucleotide_sequence_to_polypeptide <- function(nucleotide_sequence) {
  #find start codon
  index_of_first_start_codon = find_index_of_first_start_codon(nucleotide_sequence)
  #new nt seq starts there
  nucleotide_sequence_to_be_translated = substr(nucleotide_sequence, index_of_first_start_codon, nchar(nucleotide_sequence))
  #split into codons
  codons_to_be_translated = split_nucleotide_sequence_into_codons(nucleotide_sequence_to_be_translated)
  #return translate codons to polypeptide
  return(translate_codons_to_sequence_to_polypeptide(codons_to_be_translated))
}


translate_codons_to_sequence_to_polypeptide <- function(vector_of_codons) {
  polypeptide = ""
  for (codon in vector_of_codons) {
    amino_acid_to_be_added = translate_single_codon_to_amino_acid(codon)
    polypeptide = paste0(polypeptide, amino_acid_to_be_added)
    if (amino_acid_to_be_added == "*") {
      break
    }
  }
  return(polypeptide)
}

translate_single_codon_to_amino_acid <- function(codon) {
  stopifnot(nchar(codon) == 3)
  index_of_codon_in_translation_table = find_index_of_codon_in_translation_table(codon = codon)
  return(translation_table[index_of_codon_in_translation_table, 2])
}

find_index_of_codon_in_translation_table <- function(codon) {
  return(grep(codon, translation_table[[1]]))
}

split_nucleotide_sequence_into_codons <- function(nucleotide_sequence) {
  if (nchar(nucleotide_sequence) %% 3 != 0) {
    print("Warning, length of sequence not a multiple of 3")
  }
  vector_of_codons = c()
  number_of_codons = nchar(nucleotide_sequence) %/% 3
  for (i in 1 : number_of_codons) {
    vector_of_codons = append(vector_of_codons, substr(nucleotide_sequence, 3*i -2, 3*i))
  }
  return(vector_of_codons)
}

find_index_of_first_start_codon <- function(nucleotide_sequence) {
  for (i in 1 : nchar(nucleotide_sequence) - 2) {
    if ("ATG" == substr(nucleotide_sequence, i, i+2)) {
      return(i)
  stop("No start codon found")
    }
  }
}

### Question 3

#a
nucleotide_sequences = read.table("sequence.txt")

#b
get_sequences_that_contain_a_start_codon <- function(sequences) {
  result = c()
  for (sequence in sequences[[1]]) {
    if (grepl("ATG", sequence)) {
      result = append(result, sequence)
    }
  }
  return(result)
}

#c
get_all_start_positions_of_start_codon_in_nucleotide_sequence <- function(sequence) {
  result = c()
  for (i in 1 : nchar(sequence) - 2) {
    if ("ATG" == substr(sequence, i, i+2)) {
      result = append(result, i)
    }
  }
  return(result)
}

#d
# Using b looks messier than it is worth, to me
get_start_positions_of_all_start_codons_in_several_sequences <- function(sequences) {
  result = list()
  for (i in 1 : length(sequences[[1]])) {
    for (start_index in get_all_start_positions_of_start_codon_in_nucleotide_sequence(sequences[[1]][i])){
       result = append(result, list(c(i, start_index)))
  }
  }
  return(result)
  }
  
### Question 4

#Pretty sure I did this first time, though I may be misreading the question.
