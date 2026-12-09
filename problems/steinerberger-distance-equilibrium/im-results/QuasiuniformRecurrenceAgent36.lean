import Std

namespace QuasiuniformRecurrenceAgent36

-- The dimensionless interior energy a_j is F(r_j)/(h^(2s) r_j^(1-2s)).
-- Once the initial dilation A is large enough, the proven analytic recurrence
-- gives a_{j+1} <= q_j a_j + C, with 0 <= q_j <= 1/2.
theorem uniform_normalized_energy
    (a q : Nat → Rat) (C : Rat) (hC : 0 ≤ C)
    (ha : a 0 ≤ 2*C) (hq : ∀ j, 0 ≤ q j ∧ q j ≤ 1/2)
    (hstep : ∀ j, a (j+1) ≤ q j * a j + C) (j : Nat) :
    a j ≤ 2*C := by
  induction j with
  | zero => exact ha
  | succ j ih =>
    have h1 := Rat.mul_le_mul_of_nonneg_left ih (hq j).1
    have h2 := Rat.mul_le_mul_of_nonneg_right (hq j).2 (show 0 ≤ 2*C by grind)
    have h3 := hstep j
    grind

-- Finite geometric tail without using any approximation of a real exponent.
def geoTail (q : Rat) : Nat → Rat
  | 0 => 0
  | n+1 => 1 + q * geoTail q n

theorem geoTail_bound (q M : Rat) (hq : 0 ≤ q) (hM : 1 + q*M ≤ M)
    (hM0 : 0 ≤ M) (n : Nat) : geoTail q n ≤ M := by
  induction n with
  | zero => exact hM0
  | succ n ih =>
    have h := Rat.mul_le_mul_of_nonneg_left ih hq
    simp only [geoTail]
    grind

-- Layer energy decays geometrically in the integer-order case. This lemma
-- isolates the exact algebra of F_inner <= C(F_outer-F_inner).
theorem layer_contraction (F G C q : Rat) (hF : 0 ≤ F) (hC : 0 ≤ C)
    (h : G ≤ C*(F-G)) (hq : C ≤ q*(1+C)) : G ≤ q*F := by
  have h1 : (1+C)*G ≤ C*F := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_right hq hF
  have h3 : 0 < 1+C := by grind
  by_cases hn : G ≤ q*F
  · exact hn
  · have hg : q*F < G := by grind
    have h4 := Rat.mul_lt_mul_of_pos_left hg h3
    grind

-- The duality estimate uses 2ab <= eps*a^2 + b^2/eps.  The normalization
-- below is the rational absorption at eps=1/2, in exact arithmetic.
theorem absorb_energy (E A B : Rat) (h : E ≤ A + B + E/2) :
    E ≤ 2*(A+B) := by grind

#print axioms uniform_normalized_energy
#print axioms geoTail_bound
#print axioms layer_contraction
#print axioms absorb_energy

end QuasiuniformRecurrenceAgent36
