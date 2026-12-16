import Std

/-! Arithmetic core of the complement-class obstruction in PG(2,17).
The incidence and tangent arguments are proved in the accompanying manuscript.
These lemmas do not formalize that geometry. -/

theorem complement_min_class (e s t : Nat)
    (he : 21 ≤ e) (he' : e ≤ 26) (hs : 3*s ≤ e)
    (ht : 1 ≤ t) (hdef : t+e = 18+s)
    (hgrid : 35-e ≤ 6+(t-1)*(t-1)) : e=21 ∧ s=7 ∧ t=4 := by
  have ht4 : t ≤ 4 := by omega
  have cases : t=1 ∨ t=2 ∨ t=3 ∨ t=4 := by omega
  rcases cases with h|h|h|h <;> subst t <;> simp at hgrid <;> omega

theorem all_complement_classes_large (s t : Nat)
    (ht : 1 ≤ t) (hdef : t+21 = 18+s)
    (hgrid : 14 ≤ 6+(t-1)*(t-1)) : 7 ≤ s := by
  by_cases h : 7 <= s
  · exact h
  have ht3 : t ≤ 3 := by omega
  have cases : t=1 ∨ t=2 ∨ t=3 := by omega
  rcases cases with h1|h1|h1 <;> subst t <;> simp at hgrid <;> omega

theorem joining_line_essential (r : Nat) (h : 14 ≤ r+9) : 5 ≤ r := by omega

theorem at_most_two_joining_lines (a b c : Nat)
    (ha : 5 ≤ a) (hb : 5 ≤ b) (hc : 5 ≤ c) : ¬ (a+b+c ≤ 14) := by omega

theorem collinear_class_contradiction (r : Nat) (hr : 5 ≤ r) : ¬ (7+2*r ≤ 15) := by omega

theorem improved_collision_budget (d c J V D : Nat)
    (hc : c ≤ 13) (hJ : J ≤ 10) (hV : V=2*c)
    (hD : D=J+V) (hd : D=2*d) : d ≤ 18 ∧ D ≤ 36 := by omega

#print axioms complement_min_class
#print axioms all_complement_classes_large
#print axioms joining_line_essential
#print axioms at_most_two_joining_lines
#print axioms collinear_class_contradiction
#print axioms improved_collision_budget
