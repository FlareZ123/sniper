import Std
namespace DegreeFourScalar113
theorem full_cutoff_large (n E : Int) (hn : 46 ≤ n) (hE : E ≤ -4)
    (hcert : 100000 * E ≥ 12952 * n - 4397 * 210) : False := by omega
theorem full_cutoff_45 (l s t q E c : Int)
    (_hl : 0 ≤ l) (hs : 0 ≤ s) (ht : 0 ≤ t) (hq : 0 ≤ q)
    (hn : l+s+t+q = 45) (hE : E = -5*l-2*s+t+4*q)
    (hdef : E = 2*(3*c-45)-6) (hbad : 3*c-45 ≤ 1)
    (hcert : 100000*E ≥ 12952*45 - 4397*210 - (6963*l+5863*s+1757*t)) : False := by omega
theorem leafless_cutoff (n s t q D c : Int) (hn : 39 ≤ n)
    (hs : 0 ≤ s) (ht : 0 ≤ t) (hq : 0 ≤ q) (hcount : n = s+t+q)
    (hD : 2*D = 6-2*s+t+4*q) (hmod : D = 3*c-n) (hbad : D ≤ 1)
    (hcert : 23*2*s*(n-3) ≤ 912*2*s+774*(2*D-6)) : False := by
  by_cases hn43 : 43 ≤ n
  · have hm : 0 ≤ s*(n-43) := Int.mul_nonneg hs (by omega)
    have heq : s*(n-3) = s*(n-43)+40*s := by rw [show n-3 = n-43+40 by omega, Int.mul_add]; omega
    rw [show 23*2*s*(n-3) = 46*(s*(n-3)) by simp [Int.mul_assoc]] at hcert
    rw [heq] at hcert
    omega
  · have hcases : n=39 ∨ n=40 ∨ n=41 ∨ n=42 := by omega
    rcases hcases with h|h|h|h <;> rw [h] at hcert hcount hmod <;> omega
end DegreeFourScalar113
#print axioms DegreeFourScalar113.full_cutoff_large
#print axioms DegreeFourScalar113.full_cutoff_45
#print axioms DegreeFourScalar113.leafless_cutoff
