import Std

theorem laminar_three_region_count (x y z : Nat)
    (hxy : x + y = 4) (hyz : y + z = 4)
    (hmiddle : 4 <= x + z) (hedge : 1 <= y) :
    x = 2 \/ x = 3 := by
  omega

theorem laminar_three_region_resistance (x : Nat)
    (hx : x = 2 \/ x = 3) :
    (2 : Rat) / ((6 - x : Nat) : Rat) >= (1 : Rat) / 2 := by
  rcases hx with h | h <;> subst x <;> decide

theorem laminar_four_cut_unit_credit :
    (1 : Rat) / 3 - (84 : Rat) / 305 - (3 : Rat) / 80
      = (299 : Rat) / 14640 := by
  decide

theorem laminar_four_cut_three_cut_credit :
    (2 : Rat) / 5 - (84 : Rat) / 305 - (3 : Rat) / 80
      = (85 : Rat) / 976 := by
  decide
