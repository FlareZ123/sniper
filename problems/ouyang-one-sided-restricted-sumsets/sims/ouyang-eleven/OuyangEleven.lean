import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace OuyangEleven

def layers (p d t : Nat) : Nat := ((List.range t).map fun i => min p (1+(i/9)*(d-1))).sum

theorem diff_bound : ∀ d : Fin 40, 9+6*d.val ≤ 225 → d.val ≤ 36 := by decide
theorem saturation17 : layers 37 35 17 = 289 := by decide
theorem saturation18 : layers 37 35 18 = 324 := by decide
theorem obstruction19 : layers 41 35 19 > 361 := by decide
theorem gap_step : 3*17-41 > 8 := by decide
theorem large23 : layers 257 23 46 > 46*46 := by decide
theorem large25 : layers 257 25 31 > 31*31 := by decide
theorem large27 : layers 257 27 28 > 28*28 := by decide
theorem large29 : layers 257 29 22 > 22*22 := by decide
theorem large31 : layers 257 31 20 > 20*20 := by decide
theorem large33 : layers 257 33 19 > 19*19 := by decide

theorem core_extension (k r R : Nat) (hr : k ≤ r+1) (h : R+1<2*k) : R<r+k := by omega

theorem rank9_cutoffs : 38*(12-9)+18 = 132 ∧ 23*(14-9)+18 = 133 ∧
  20*(16-9)+18 = 158 ∧ 14*(18-9)+18 = 144 ∧
  12*(22-9)+18 = 174 ∧ 11*(26-9)+18 = 205 := by decide

def nonedges (s r : Nat) := s*(s-1)/2-r*(s-9)
theorem graph_budgets : nonedges 18 15 = 18 ∧ nonedges 19 15 = 21 ∧ nonedges 18 16 = 9 := by decide
theorem anchor_budget : (2*nonedges 18 15)/18 = 2 ∧ (2*nonedges 19 15)/19 = 2 ∧
  (2*nonedges 18 16)/18 = 1 := by decide
theorem short_span_checks : 5*49<257 ∧ 5*22<257 ∧ 4*62<257 ∧ 2*(2*5*1*5)<257 ∧ 2*(2*4*2*4)<257 := by decide

theorem one_hole_scalar (n G S : Nat) (hn : 3≤n) (hG : 2*n≤G)
    (hS : G+4≤S+2*n) (hcharge : n*S≤2*G) : G=2*n ∧ S=4 := by
  let k := G-2*n
  have he : G=2*n+k := by omega
  have hs : k+4≤S := by omega
  have hm := Nat.mul_le_mul_left n hs
  have hk : n*(k+4)≤2*G := Nat.le_trans hm hcharge
  rw [Nat.mul_add, he, Nat.mul_add] at hk
  have h3 : 3*k≤n*k := Nat.mul_le_mul_right k hn
  have hz : k=0 := by omega
  have hg : G=2*n := by omega
  constructor
  · exact hg
  · by_cases h : S=4
    · exact h
    · have h5 : 5≤S := by omega
      have ht := Nat.mul_le_mul_left n h5
      rw [hg] at hcharge
      omega

theorem one_hole_parity (n p : Nat) (h : p=2*n+4) : p%2=0 := by omega

#print axioms diff_bound
#print axioms saturation17
#print axioms saturation18
#print axioms obstruction19
#print axioms gap_step
#print axioms large23
#print axioms large25
#print axioms large27
#print axioms large29
#print axioms large31
#print axioms large33
#print axioms core_extension
#print axioms rank9_cutoffs
#print axioms graph_budgets
#print axioms anchor_budget
#print axioms short_span_checks
#print axioms one_hole_scalar
#print axioms one_hole_parity
end OuyangEleven
