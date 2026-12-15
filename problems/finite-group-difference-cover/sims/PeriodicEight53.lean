import Std
namespace PeriodicEight53

theorem weighted64_candidates : ∀ h d : Fin 4,
  h.val ≤ 2 →
  (64/2^h.val)*12 ≤ 12*12 + 16*(64/2^h.val/2^d.val-1) →
  (64/2^h.val)*22 ≤ 22*22 + 4*(64/2^h.val-1) ∨ d.val ≠ 0 →
  (64/2^h.val/2^d.val=16 ∧ h.val=1) ∨
    (h.val=2 ∧ d.val ≤ 2) := by decide

theorem weighted128_rank11_candidates : ∀ h d : Fin 4,
  h.val ≤ 2 →
  (128/2^h.val)*20 ≤ 20*20 + 16*(128/2^h.val/2^d.val-1) →
  (128/2^h.val)*26 ≤ 26*26 + 4*(128/2^h.val-1) ∨ d.val ≠ 0 →
  h.val=2 ∧ d.val=1 := by decide

theorem rank11_energy : 20*20+15*16=32*20 := by decide

theorem rank10_energy : (12*12+15*16=32*12) ∧
  (12*12+7*16=16*16) ∧ (12*12+3*16=16*12) ∧
  (22*22+15*4=16*34) := by decide

theorem pair_budget_strict (a b : Nat) (hab : 2*a*b ≤ 32) (he : a*b ≠ 16) : a*b ≤ 15 := by
  rw [Nat.mul_assoc] at hab
  omega

theorem odd_count_bound : ∀ n : Fin 23, n.val % 2=0 → n.val ≤1 → n.val=0 := by decide

theorem mass4_q10 : ∀ n1 n2 n3 n4 : Fin 5,
  n1.val+2*n2.val+3*n3.val+4*n4.val=4 →
  10 ≤ n1.val+4*n2.val+9*n3.val+16*n4.val →
  (n1.val=1 ∧ n3.val=1) ∨ n4.val=1 := by decide

theorem odd_terminal : 64*12-12*12+16=64*10 ∧ 11*11+63 < 64*11 := by decide

#print axioms weighted64_candidates
#print axioms weighted128_rank11_candidates
#print axioms rank11_energy
#print axioms rank10_energy
#print axioms pair_budget_strict
#print axioms odd_count_bound
#print axioms mass4_q10
#print axioms odd_terminal
end PeriodicEight53
