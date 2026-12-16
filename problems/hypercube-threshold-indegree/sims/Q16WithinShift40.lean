import Lean.Elab.Tactic.Omega

namespace Q16WithinShift40
theorem signed_count (z k : Int) (h : 11*z = -1-4*k) (e : k % 2 = 0) :
    k ≤ -8 ∨ 8 ≤ k := by omega
theorem volume_contradiction : ¬ (24*8 ≤ 136) := by decide
theorem volume_identity : 16 + 136*30 = 4096 := by decide
theorem q16_count : 2^15 = 15*2184+8 := by decide
theorem q64_count : 2^63 % 63 = 8 := by decide
#print axioms signed_count
#print axioms volume_contradiction
#print axioms volume_identity
#print axioms q16_count
#print axioms q64_count
end Q16WithinShift40
