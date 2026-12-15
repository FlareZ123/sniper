import Std
namespace RankTen2248Scalar53

theorem parseval_nonzero : 4*(512*48-48*48)+32*32 = 512*176 := by decide

theorem parseval_zero : 4*(1024*48-48*48)+32*32 = 1024*184 := by decide

theorem projected_energy (q F2 : Nat) (h1 : 176 ≤ F2) (h2 : F2 ≤ 2*q) : 88 ≤ q := by omega

theorem zero_xor_contradiction (q : Nat) (h1 : 184 ≤ q) (h2 : q ≤ 152) : False := by omega

theorem peak_bound : ∀ k : Fin 23, 32 ≥ k.val-1 + k.val*(k.val-1)/2 → k.val ≤ 7 := by decide

theorem repeated_edge_cap : ∀ m h : Fin 34, 2 ≤ m.val → 2*m.val ≤ h.val → m.val ≤ h.val/2 := by decide

theorem odd_budget : (11-2)*16 < 512-48 := by decide

theorem proper_span_size : 22*23 < 512 ∧ 22*24 ≥ 512 ∧ 48*10 < 512 ∧ 48*11 ≥ 512 := by decide

#print axioms parseval_nonzero
#print axioms parseval_zero
#print axioms projected_energy
#print axioms zero_xor_contradiction
#print axioms peak_bound
#print axioms repeated_edge_cap
#print axioms odd_budget
#print axioms proper_span_size
end RankTen2248Scalar53
