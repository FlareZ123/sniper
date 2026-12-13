import Std

namespace LiftingCongruence65

structure Term where
  exponent : Nat
  unit : Nat
  residual : Nat

def base (p : Nat) (t : Term) : Nat := p^t.exponent * t.unit

def weight (p c : Nat) (t : Term) : Nat := base p t * (c+p*t.residual)

def correction (p : Nat) (t : Term) : Nat := p^(t.exponent+1) * (t.unit*t.residual)

theorem weight_decomp (p c : Nat) (t : Term) :
    weight p c t = c*base p t + correction p t := by
  simp only [weight, base, correction, Nat.mul_add, Nat.pow_succ]
  congr 1 <;> ac_rfl

theorem sum_decomp (p c : Nat) (xs : List Term) :
    (xs.map (weight p c)).sum = c*(xs.map (base p)).sum + (xs.map (correction p)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, weight_decomp, ih, Nat.mul_add]
    ac_rfl

theorem correction_divisible (p q : Nat) (xs : List Term)
    (h : ∀ t ∈ xs, q ≤ t.exponent+1) :
    p^q ∣ (xs.map (correction p)).sum := by
  induction xs with
  | nil => simp
  | cons t xs ih =>
    simp only [List.map_cons, List.sum_cons]
    have ht : q ≤ t.exponent+1 := h t (by simp)
    have hh : ∀ u ∈ xs, q ≤ u.exponent+1 := by
      intro u hu; exact h u (by simp [hu])
    exact Nat.dvd_add (Nat.dvd_trans (Nat.pow_dvd_pow p ht)
      (Nat.dvd_mul_right _ _)) (ih hh)

/-- The extra common mod-p residue cancels the leading orbit layer
    whenever the base relation sum has the required divisibility. -/
theorem lift_congruence (p q c : Nat) (xs : List Term)
    (hT : p^q ∣ (xs.map (base p)).sum)
    (h : ∀ t ∈ xs, q ≤ t.exponent+1) :
    p^q ∣ (xs.map (weight p c)).sum := by
  rw [sum_decomp]
  exact Nat.dvd_add (Nat.dvd_mul_left_of_dvd hT c) (correction_divisible p q xs h)

/-- Truncating at the zero-character exponent gives the stated uniform
    lower bound without requiring any further orbit divisibility. -/
theorem truncate_zero (p d q c n : Nat) (xs : List Term)
    (hd : q < d)
    (hT : p^q ∣ (xs.map (base p)).sum)
    (h : ∀ t ∈ xs, q ≤ t.exponent+1) :
    p^(d+1+q) ∣ p^(2*d)*n + p^(d+1)*(xs.map (weight p c)).sum := by
  have hz : d+1+q ≤ 2*d := by omega
  have h1 := Nat.dvd_trans (Nat.pow_dvd_pow p hz) (Nat.dvd_mul_right (p^(2*d)) n)
  have h2 := lift_congruence p q c xs hT h
  rw [Nat.pow_add]
  exact Nat.dvd_add (by simpa [Nat.pow_add] using h1)
    (Nat.mul_dvd_mul_left _ h2)

end LiftingCongruence65

#print axioms LiftingCongruence65.weight_decomp
#print axioms LiftingCongruence65.sum_decomp
#print axioms LiftingCongruence65.correction_divisible
#print axioms LiftingCongruence65.lift_congruence
#print axioms LiftingCongruence65.truncate_zero
