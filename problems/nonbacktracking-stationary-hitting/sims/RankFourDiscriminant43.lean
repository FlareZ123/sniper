import Std

abbrev F23 := Fin 23
abbrev IsSquare23 (z : F23) : Prop := ∃ x : F23, x * x = z

theorem inverse_eight : (8 : F23) * 3 = 1 := by decide

theorem negative_inverse_eight : -(3 : F23) = 20 := by decide

theorem minus_one_over_eight_is_nonsquare :
    ¬ IsSquare23 (20 : F23) := by decide
