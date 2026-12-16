import Std

namespace RootCliqueAgent28

-- Twice the edge-capacity bound, expressed over integers to avoid division.
theorem d_capacity (c n R k : Int)
    (hc : 3 <= c) (hpar : c = 2*k ∨ c = 2*k+1)
    (hcap : 2*c*n <= 2*c*(R-c)+c*(c-1)+2) : R >= n+k+1 := by
  apply Classical.byContradiction
  intro h
  have hR : R <= n+k := by omega
  have hmul := Int.mul_le_mul_of_nonneg_left hR (show 0 <= 2*c by omega)
  have he1 : 2*c*(R-c)+c*(c-1)+2 = 2*c*R-c*c-c+2 := by grind
  have he2 : 2*c*(n+k) = 2*c*n+c*(2*k) := by grind
  have h2k : 2*k <= c := by omega
  have hmul2 := Int.mul_le_mul_of_nonneg_left h2k (show 0<=c by omega)
  rw [he1] at hcap
  rw [he2] at hmul
  omega

theorem edge_capacity (c n R k : Int)
    (hc : 3 <= c) (hpar : c = 2*k ∨ c = 2*k+1)
    (hcap : 2*c*n <= 2*c*(R-c)+c*(c-1)) : R >= n+k+1 := by
  apply d_capacity c n R k hc hpar
  omega

theorem tetra_capacity (n R : Int) (h : 4*n <= 4*(R-3)+4) : n+2<=R := by omega
theorem external_rank (c n k : Int) (hc : 3 <= c) (hpar : c = 2*k ∨ c=2*k+1) : n+k <= (n-1)+(c-1) := by omega

-- Core-count arithmetic in the constant-intersection sunflower lemma.
theorem sunflower_count (s m H lam : Int) (hs : 1 <= s) (hm : 4*s*s < m)
    (hH : H <= 2*s) (hl : 0<=lam) (hHi : lam<=H)
    (hsum : H*(m-2*s) <= lam*m) : H=lam := by
  apply Classical.byContradiction
  intro hne
  have hdiff : 1 <= H-lam := by omega
  have hnon := Int.mul_nonneg (show 0<=4*s by omega) (show 0<=s by omega)
  have hmpos : 0 <= m := by omega
  have hh := Int.mul_le_mul_of_nonneg_right hdiff hmpos
  have hh2 := Int.mul_le_mul_of_nonneg_left hH (show 0<=2*s by omega)
  have he1 : (H-lam)*m = H*m-lam*m := by grind
  have he2 : H*(m-2*s) = H*m-(2*s)*H := by grind
  have he3 : (2*s)*(2*s) = 4*s*s := by grind
  rw [he1] at hh
  rw [he2] at hsum
  rw [he3] at hh2
  simp at hh
  omega

#print axioms edge_capacity
#print axioms d_capacity
#print axioms tetra_capacity
#print axioms external_rank
#print axioms sunflower_count
end RootCliqueAgent28
