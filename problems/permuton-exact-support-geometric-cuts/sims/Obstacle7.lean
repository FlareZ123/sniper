import Std

theorem cap_mix (a b c p : Rat) (hp : 0 ≤ p) (hq : p ≤ 1) :
    p * min a b + (1-p) * min a c ≤ min a (p*b + (1-p)*c) := by
  have hq' : 0 ≤ 1-p := by grind
  have hb : min a b ≤ b := by rw [Rat.min_def]; split <;> grind
  have hc : min a c ≤ c := by rw [Rat.min_def]; split <;> grind
  have ha1 : min a b ≤ a := by rw [Rat.min_def]; split <;> grind
  have ha2 : min a c ≤ a := by rw [Rat.min_def]; split <;> grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hb hp
  have h2 := Rat.mul_le_mul_of_nonneg_left hc hq'
  have h3 := Rat.mul_le_mul_of_nonneg_left ha1 hp
  have h4 := Rat.mul_le_mul_of_nonneg_left ha2 hq'
  have h5 : p*a + (1-p)*a = a := by
    rw [← Rat.add_mul]
    have h : p+(1-p)=1 := by grind
    rw [h]
    grind
  rw [Rat.min_def]
  split <;> grind

#print axioms cap_mix

theorem hit_reduction (A p d : Rat) (hA : 0 ≤ A) (hd : d ≤ p) :
    A * (1-p/2) ≤ A * (1-d/2) := by
  apply Rat.mul_le_mul_of_nonneg_left _ hA
  grind

theorem two_outcome_lower (u q : Rat) (hu : 0 ≤ u) (hq : q ≤ 1/2) :
    u/2 ≤ u * (1-q) := by
  have h : (1/2 : Rat) ≤ 1-q := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left h hu
  grind

#print axioms hit_reduction
#print axioms two_outcome_lower
