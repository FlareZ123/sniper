import Lean.Elab.Tactic

-- Arithmetic core of the six-symbol, four-nearest-forbidden transition lemma.

theorem even_density_degree_six (q e : Nat)
    (hq4 : 4 ≤ q) (hqEven : q % 2 = 0)
    (hdeg : e ≤ 3*q) (hsimple : e ≤ q*(q-1)/2) :
    e ≤ 4*(q-2) := by
  by_cases hq8 : 8 ≤ q
  · omega
  · have hq : q = 4 ∨ q = 6 := by omega
    rcases hq with rfl | rfl <;> omega

theorem odd_density_degree_six (q e : Nat)
    (hq3 : 3 ≤ q) (hqOdd : q % 2 = 1)
    (hdeg : e ≤ 3*q) (hsimple : e ≤ q*(q-1)/2) :
    e ≤ 4*(q-1) := by
  by_cases hq5 : 5 ≤ q
  · omega
  · have hq : q = 3 := by omega
    subst q
    omega

theorem degree_six_second_step_good
    (a a' g' M : Nat)
    (ha4 : 4 ≤ a) (ha6 : a ≤ 6)
    (ha'4 : 4 ≤ a') (ha'6 : a' ≤ 6)
    (hM : 5*a - 8 ≤ M)
    (hcapacity : M ≤ a' + (a-1)*g') :
    2 ≤ g' := by
  have ha : a = 4 ∨ a = 5 ∨ a = 6 := by omega
  have ha' : a' = 4 ∨ a' = 5 ∨ a' = 6 := by omega
  rcases ha with rfl | rfl | rfl <;>
    rcases ha' with rfl | rfl | rfl <;> omega

theorem degree_six_transition_persistence
    (a g a' g' M : Nat)
    (ha4 : 4 ≤ a) (ha6 : a ≤ 6) (hg2 : 2 ≤ g) (hga : g ≤ a)
    (ha'6 : a' ≤ 6)
    (hM : 5*a + g - 8 ≤ M)
    (hcapacity : M ≤ a' + (a-1)*g') :
    3 ≤ g' := by
  have ha : a = 4 ∨ a = 5 ∨ a = 6 := by omega
  rcases ha with rfl | rfl | rfl <;> omega

theorem degree_six_midpoint_intersection
    (a b g h : Nat)
    (ha4 : 4 ≤ a) (ha6 : a ≤ 6)
    (hb4 : 4 ≤ b) (hb6 : b ≤ 6)
    (hg1 : 1 ≤ g) (hga : g ≤ a)
    (hh1 : 1 ≤ h) (hhb : h ≤ b) :
    8 + (a-g) + (b-h) < a*b := by
  have ha : a = 4 ∨ a = 5 ∨ a = 6 := by omega
  have hb : b = 4 ∨ b = 5 ∨ b = 6 := by omega
  rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl <;> omega

theorem degree_six_midpoint_intersection_n6
    (a b h : Nat)
    (ha4 : 4 ≤ a) (ha6 : a ≤ 6)
    (hb4 : 4 ≤ b) (hb6 : b ≤ 6)
    (hh2 : 2 ≤ h) (hhb : h ≤ b) :
    8 + a + (b-h) < a*b := by
  have ha : a = 4 ∨ a = 5 ∨ a = 6 := by omega
  have hb : b = 4 ∨ b = 5 ∨ b = 6 := by omega
  rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl <;> omega
