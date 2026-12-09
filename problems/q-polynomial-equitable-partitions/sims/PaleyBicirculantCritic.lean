import Std

/-! Independent arithmetic and adjacency bridge for the Paley bicirculant.
The finite-field and cyclic-orbit proof is analytic, not formalized here. -/
namespace PaleyBicirculantCritic

set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- Finite bounded arithmetic, using kernel reduction and no native_decide.
theorem sumSquares239Scan : ∀ a b : Fin 240,
    a.val*a.val + b.val*b.val = 57121 → b.val % 2 = 1 →
    a.val = 0 ∧ b.val = 239 := by
  decide +kernel

theorem rowSumAbs239 (a b : Nat) (hs : a*a + b*b = 57121) (hb : b % 2 = 1) :
    a = 0 ∧ b = 239 := by
  have ha : a < 240 := by
    by_cases h : a < 240
    · exact h
    · have hl : 239 < a := by omega
      have := Nat.mul_self_lt_mul_self hl
      omega
  have hb' : b < 240 := by
    by_cases h : b < 240
    · exact h
    · have hl : 239 < b := by omega
      have := Nat.mul_self_lt_mul_self hl
      omega
  exact sumSquares239Scan ⟨a, ha⟩ ⟨b, hb'⟩ hs hb

-- Quotient of a symmetric block conference matrix: diagonals are a and -a.
theorem quotientOffDiagonal (a b c : Int) (h : a*b+b*c=0) (hn : b ≠ 0) : c = -a := by
  have h' : (a+c)*b=0 := by
    rw [Int.add_mul, Int.mul_comm c b]
    exact h
  rcases Int.mul_eq_zero.mp h' with h0 | h0
  · omega
  · contradiction

-- Exact scalar bridge for i != j; s is the number of common neighbors.
-- The sum over all other vertices of 1-C_iu-C_uj+C_iu*C_uj is
-- (v-2)-2x+2c, where c = C_ij, x = row sum, and C^2_ij=0.
theorem commonNeighbors (m s c : Int) (_hc : c = 1 ∨ c = -1)
    (h : 4*s = (4*m*m+4*m+2)-2-2*(2*m+1)+2*c) :
    (c = -1 → s = m*m-1) ∧ (c = 1 → s = m*m) := by
  have h' : 4*s = 4*(m*m)-2+2*c := by
    rw [h, Int.mul_assoc]
    omega
  constructor <;> intro he <;> omega

theorem exactParameters : (239 : Nat)^2 = 2*13^4-1 ∧
    2*13^4 = 57122 ∧ 119*239 = 28441 ∧ 119^2 = 14161 ∧ 119^2-1 = 14160 := by decide

#print axioms sumSquares239Scan
#print axioms rowSumAbs239
#print axioms quotientOffDiagonal
#print axioms commonNeighbors
#print axioms exactParameters
end PaleyBicirculantCritic
