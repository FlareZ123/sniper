import Std

namespace ExponentModulus4576

/-- The (4576,550,66) scalar trace-residue constraints are inconsistent
    for q=Q=11, N=4, L=13, d=32, M=1. -/
theorem no_scalar_solution (P K : Nat)
    (hN : 4 <= P)
    (hKleP : K <= P)
    (hPleK : P <= K)
    (hBudget : 121 * P - 11 * K <= 792)
    (hResidue : K * K % 11 = 4) : False := by
  have hKlo : 4 <= K := by omega
  have hKhi : K <= 7 := by omega
  have hcases : K = 4 ∨ K = 5 ∨ K = 6 ∨ K = 7 := by omega
  rcases hcases with h | h | h | h <;> subst K <;> omega

end ExponentModulus4576
