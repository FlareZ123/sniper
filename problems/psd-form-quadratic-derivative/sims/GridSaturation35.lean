import Std
def k (c a b : Rat) (s e2 e3 e4 : Rat) : Rat :=
  c*(s^4-4*s^2*e2)+a*s*e3+b*e4
theorem forced_coefficient (c a : Rat) (h : -16*c+2*a=0) : a=8*c := by
  grind
theorem all_equal (c b : Rat) : k c (8*c) b 4 6 4 1 = b := by
  unfold k
  grind
theorem one_negative (c b : Rat) : k c (8*c) b 2 0 (-2) (-1) = -16*c-b := by
  unfold k
  grind
theorem saturated_grid_quartic_impossible (c a b : Rat)
    (hc : 0 < c) (hd : -16*c+2*a=0)
    (h1 : 0 <= k c a b 4 6 4 1)
    (h2 : 0 <= k c a b 2 0 (-2) (-1)) : False := by
  have ha := forced_coefficient c a hd
  subst a
  rw [all_equal] at h1
  rw [one_negative] at h2
  grind
def sparse_path (c a b t : Rat) := k c a b (2+t) (1+2*t) t 0
theorem sparse_path_expansion (c a b t : Rat) :
  sparse_path c a b t = (-16*c+2*a)*t+(-12*c+a)*t^2+c*t^4 := by
  unfold sparse_path k
  grind
#print axioms forced_coefficient
#print axioms all_equal
#print axioms one_negative
#print axioms saturated_grid_quartic_impossible
#print axioms sparse_path_expansion
