import Std.Tactic

theorem unequal_neighbor_case (d e s : Int)
    (hd : 3 ≤ d) (he : d < e) (hs : 0 < s)
    (h : s * (-21 + 10*d + 10*e - 4*d*e) = 6*d + 6*e - 18) :
    d = 3 ∧ e = 4 ∧ s = 24 := by
  have hp : 0 < -21 + 10*d + 10*e - 4*d*e := by
    by_cases hn : 0 < -21 + 10*d + 10*e - 4*d*e
    · exact hn
    have hnp : -21 + 10*d + 10*e - 4*d*e ≤ 0 := by omega
    have hm := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ s by omega) hnp
    omega
  have hd3 : d = 3 := by
    by_cases hn : d = 3
    · exact hn
    have hd4 : 4 ≤ d := by omega
    have he5 : 5 ≤ e := by omega
    have hm := Int.mul_nonneg (show 0 ≤ d-4 by omega) (show 0 ≤ e-5 by omega)
    have hb : -21 + 10*d + 10*e - 4*d*e ≤ 0 := by
      calc
        -21 + 10*d + 10*e - 4*d*e = -11 - 10*(d-4) - 6*(e-5) - 4*((d-4)*(e-5)) := by grind
        _ ≤ 0 := by omega
    omega
  subst d
  have he4 : e = 4 := by omega
  subst e
  omega

theorem exceptional_profile_impossible (a b : Int)
    (ha : 2 ≤ a) (hab : a ≤ b)
    (h : 5*((3*a-1)+(3*b-1)) = (3*a-1)*(3*b-1)) : False := by
  by_cases ha2 : a = 2
  · subst a
    omega
  by_cases ha3 : a = 3
  · subst a
    omega
  have ha4 : 4 ≤ a := by omega
  have hb4 : 4 ≤ b := by omega
  have hm := Int.mul_nonneg (show 0 ≤ 3*a-12 by omega) (show 0 ≤ 3*b-12 by omega)
  have heq : (3*a-12)*(3*b-12) = 133 - 18*a - 18*b := by grind
  omega

#print axioms unequal_neighbor_case
#print axioms exceptional_profile_impossible
