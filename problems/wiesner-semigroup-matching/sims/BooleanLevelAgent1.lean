import Std

namespace BooleanLevelAgent1

/-- The selected amplification level is strictly above K and not above 2K. -/
theorem amplification_range (K k : Nat) (hK : 2 ≤ K)
    (hk : k ≤ K) (hhalf : K < 2*k) :
    let l := if 3*k ≤ 2*K then 3*k else 2*k
    K+2 ≤ l ∧ 4*K < 3*l ∧ l ≤ 2*K := by
  dsimp
  split <;> omega

/-- In the large-K branch both l and its complementary level exceed 4K/3. -/
theorem complementary_range (q K l : Nat) (hq : 10*K < 3*q)
    (hl : 4*K < 3*l) (hu : l ≤ 2*K) :
    K < l ∧ l < q ∧ 4*K < 3*(q-l) := by omega

/-- Exact rational comparison of the two-factor avoidance probabilities. -/
theorem avoidance_cross (q h k j : Nat) (hk : (h+1)*k < q)
    (hj : j < k) : h*k < q-j := by
  have he : (h+1)*k = h*k+k := by simp [Nat.add_mul]
  omega

/-- Relative numerator and denominator for the K=1 triple-amplification bound. -/
theorem triple_numerator (q : Nat) (hq : 6 ≤ q) :
    3*q*(q-1) ≥ 6*q + 2*(q-1)*(q-2) := by
  obtain ⟨r, rfl⟩ : ∃ r : Nat, q = r+4 := ⟨q-4, by omega⟩
  have h1 : r+4-1 = r+3 := by omega
  have h2 : r+4-2 = r+2 := by omega
  rw [h1,h2]
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc]
  omega

/-- Exact constants used in the analytic large-parameter estimates. -/
theorem rational_certificates :
    (2:Nat)*7^2 < 10^2 ∧ 2*79^3 < 100^3 ∧
    (1:Rat) + 7/10 + (7/10)^2/2 + (7/10)^3/6 > 2 ∧
    (16:Nat)^8 < 2*15^8 ∧ (64:Nat)^27 < 2*63^27 ∧
    ((3:Rat)/2)^9/16 > 2 ∧ ((486*485:Rat)/(27*28))/64 > 2 := by decide +kernel

/-- Positive transformed coefficients for the three avoidance-polynomial checks. -/
def bernstein1 : List Rat := [2/3,19/30,2/75]
def bernstein2 : List Rat := [1,77/15,7397/675,1684/135,135362/16875,
  236366/84375,186586/421875,28397/2109375]
def bernstein3 : List Rat := [1/3,89/90,103/100,53/125,31/625]

theorem positive_transforms :
    (bernstein1 ++ bernstein2 ++ bernstein3).all (fun x => decide (0 < x)) = true := by decide +kernel

#print axioms amplification_range
#print axioms complementary_range
#print axioms avoidance_cross
#print axioms triple_numerator
#print axioms rational_certificates
#print axioms positive_transforms

end BooleanLevelAgent1
