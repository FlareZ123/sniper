import Lean

namespace HighLine22Agent116

-- All variables are integers; J and S are ordered collision counts.
theorem high_line_parameters
    (J S d a b t : Int)
    (hJ : J <= 22) (hS : 0 <= S) (hd : d <= 3)
    (ha : 0 <= a) (_hb : 0 <= b) (ht : 1 <= t)
    (hrel : t = 1 + b - a) (hcost : 2*b <= S)
    (hSlack : S + a*t <= J - 30 + 4*d)
    (hParity : S % 2 = 0) :
    2 <= d ∧ S <= 4 ∧ a <= 1 ∧
      (0 < a -> a = 1 ∧ b = 1 ∧ t = 1 ∧ S = 2 ∧ d = 3 ∧ 21 <= J) := by
  have hat : a <= a*t := by
    have h := Int.mul_nonneg ha (show 0 <= t-1 by omega)
    rw [Int.mul_sub] at h
    simp at h
    omega
  have hd2 : 2 <= d := by omega
  have hs4 : S <= 4 := by omega
  have ha1 : a <= 1 := by omega
  refine ⟨hd2, hs4, ha1, ?_⟩
  intro hp
  have haeq : a = 1 := by omega
  subst a
  simp at hSlack
  omega

theorem mass17_has_small_residue
    (d S J r : Int) (hd : 2 <= d) (hd3 : d <= 3)
    (hs : 0 <= S) (hj : J <= 22)
    (hmin : 0 <= r) (h : d*r <= J - 30 + 4*d - S) :
    r <= 1 ∧ (2 <= S -> r = 0) := by
  have hcases : d = 2 ∨ d = 3 := by omega
  rcases hcases with h2|h3 <;> subst d <;> omega

theorem zero_directions_bound (z n1 tsum : Int)
    (hn : n1 <= 4) (hT : tsum <= 18)
    (hcount : 2*(18-z)-n1 <= tsum) : 7 <= z := by omega

theorem grid_separator_degree (t : Int) :
    12 + 17*t - 18 - 17*(t-1) = 11 := by omega

#print axioms high_line_parameters
#print axioms mass17_has_small_residue
#print axioms zero_directions_bound
#print axioms grid_separator_degree
end HighLine22Agent116
