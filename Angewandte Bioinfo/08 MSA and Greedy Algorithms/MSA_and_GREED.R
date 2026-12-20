### Question 3

#b

greedy_atm <- function(desired_amount, available_notes) {
  notes_to_dispense <- c()
  money_left_to_dispense <- desired_amount
  while (money_left_to_dispense > 0) { #watch out for floating point nonsense
    next_note_to_dispense = biggest_note_under_target(money_left_to_dispense, available_notes)
    notes_to_dispense <- append(notes_to_dispense, next_note_to_dispense)
    money_left_to_dispense <- money_left_to_dispense - next_note_to_dispense
  }
  return(notes_to_dispense)
}

biggest_note_under_target <- function(target, available_notes) {
  notes_in_decreasing_order <- sort(available_notes, decreasing = TRUE)
  for (note in notes_in_decreasing_order) {
    if (note <= target) {
      return(note)
    }
  }
  stop("no note found under target :(")
}

greedy_atm(15, c(11, 5, 1))
