import Std
namespace PureSaturation17

-- Exact numerator after subtracting the adjacent pure singleton term.
theorem baseIdentity (M d C : Rat) :
    (M-d)*(C*(M-2*d)+2*(M-d+1)) =
    (M-2*d-2)*((C+2)*M-C*d+2*C+6)+(d+2)*(2*C+2*d+6) := by
  grind

theorem maximalMassGap (d C : Rat) (hC : C=d-2) :
    (-C*d+2*C+6)+C*d=2*(d+1) := by
  grind

-- Exact last-factor change of the beta ratio.
theorem adjacentLinearFactor (a j : Rat) :
    a*(a-2*j-2) = (a-2*j)*(a-2)-4*j := by
  grind

-- Decreasing cardinality envelope for the pure subset containing L.
theorem cardinalityDecrease (q : Rat) (hq : 1 ≤ q) :
    (q+1)^3 ≤ q*(q+2)^2 := by
  have h := Rat.mul_nonneg (show 0 ≤ q-1 by grind) (show 0 ≤ q+1 by grind)
  grind

-- Central tail of the cardinality envelope: for K>=3 the loss 8^(K-1)
-- is more than the maximum number 4K+3 of possible indices.
theorem geometricTail (K : Nat) (hK : 3 ≤ K) : 4*K+3 ≤ 8^(K-1) := by
  obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le hK
  rw [hk]
  clear hk hK K
  induction k with
  | zero => decide
  | succ k ih =>
    have hp : (3+(k+1)-1 : Nat) = (3+k-1)+1 := by omega
    rw [hp, Nat.pow_succ]
    have h1 : 4*(3+(k+1))+3 ≤ 8*(4*(3+k)+3) := by omega
    exact Nat.le_trans h1 (by simpa [Nat.mul_comm] using Nat.mul_le_mul_left 8 ih)

theorem pairMargin (t : Rat) (ht : 0 ≤ t) (hmax : t ≤ 1/1024) :
    4 ≤ 5*(1-2*t)^2 ∧ 4 ≤ 5*(1-2*t)^3 := by
  have hsq := Rat.mul_nonneg ht ht
  have h1 : 1-4*t ≤ (1-2*t)*(1-2*t) := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_right h1 (show 0 ≤ 1-2*t by grind)
  have h3 : 1-6*t ≤ (1-4*t)*(1-2*t) := by grind
  simp only [Rat.pow_succ, Rat.pow_zero, Rat.one_mul]
  constructor <;> grind

theorem finalGap (d r : Rat) (hd : 0 < d) (hr : 256*d ≤ r) :
    468*d < 2*r := by grind

end PureSaturation17
#print axioms PureSaturation17.baseIdentity
#print axioms PureSaturation17.maximalMassGap
#print axioms PureSaturation17.adjacentLinearFactor
#print axioms PureSaturation17.cardinalityDecrease
#print axioms PureSaturation17.geometricTail
#print axioms PureSaturation17.pairMargin
#print axioms PureSaturation17.finalGap
