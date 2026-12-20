### Question 1

#a
very_simple_alignment_scorer <- function(sequence1, sequence2, match_score = 1, mismatch_score = -1, gap_penalty = 2) {
  #linear gap penalty, match-mismatch scoring
  stopifnot(nchar(sequence1) == nchar(sequence2))
  score = 0
  for (i in 1 : nchar(sequence1)) {
    if (substr(sequence1, i, i) == "-" | substr(sequence2, i, i) == "-") {
      score = score - gap_penalty
    }
    else if ((substr(sequence1, i, i) == substr(sequence2, i, i))) {
      score = score + match_score
    }
    else {
      score = score + mismatch_score #negative
    }
  }
  return(score)
}

seqA = "MTCKWMIC"
seqB = "ITCM--IC"

very_simple_alignment_scorer(seqA, seqB)