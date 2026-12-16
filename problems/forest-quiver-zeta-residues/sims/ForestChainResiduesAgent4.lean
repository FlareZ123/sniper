import Std

namespace ForestChainResiduesAgent4

-- A connected good hull block not meeting a junction costs k units.
theorem junction_budget (k h j J L : Int)
    (hk : 1 ≤ k) (hj : j ≤ J)
    (hm : k * (h-j) + j ≤ L-1) :
    k*h ≤ L-1+(k-1)*J := by
  have hmul := Int.mul_le_mul_of_nonneg_left hj (by omega : 0 ≤ k-1)
  simp only [Int.mul_sub, Int.sub_mul] at hm hmul ⊢
  omega

-- For a primitive witness l≡1 mod k, write L=1+k*t.
theorem spider_hull_cap (k h t : Int) (hk : 1 ≤ k)
    (hm : k*(h-1)+1 ≤ k*t) : h ≤ t := by
  by_cases hn : h ≤ t
  · exact hn
  · have hh : t ≤ h-1 := by omega
    have hm' := Int.mul_le_mul_of_nonneg_left hh (by omega : 0 ≤ k)
    omega

-- A strictly positive valuation demand forces u>=k*V+1.
theorem primitive_exponent (k l u V : Int) (hk : 1 ≤ k) (hl : 2 ≤ l)
    (hval : (l-1)*(k*V)+k ≤ (l-1)*u) : k*V+1 ≤ u := by
  by_cases hn : k*V+1 ≤ u
  · exact hn
  · have hu : u ≤ k*V := by omega
    have hmul := Int.mul_le_mul_of_nonneg_left hu (by omega : 0 ≤ l-1)
    omega

-- At the smallest ramification exponent when l=k+1, the mass
-- outside transit blocks is at most (k+1) units.
theorem saturated_transit_mass (k t h s W M : Int)
    (hk : 1 ≤ k) (hs : 0 ≤ s) (hh : t ≤ h)
    (hW : (k*(h-1))*s ≤ W) (hM : M = (1+k*t)*s) :
    M-W ≤ (k+1)*s := by
  have h1 := Int.mul_le_mul_of_nonneg_left (show t-1 ≤ h-1 by omega)
    (show 0 ≤ k by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right h1 hs
  simp only [Int.mul_sub, Int.add_mul, Int.sub_mul, Int.one_mul, Int.mul_one] at h2 hW hM ⊢
  omega

-- The exact scalar junction cap is attained at C0 when l>=k+1.
theorem scalar_threshold_bracket (k l A : Int)
    (hk : 2 ≤ k) (hl : k+1 ≤ l) (hA : 1 ≤ A) :
    A-1-k ≤ (k+1)*(A-1) ∧ (k+1)*(A-1) ≤ l*A-1-k := by
  have hm := Int.mul_le_mul_of_nonneg_right hl (show 0 ≤ A by omega)
  have hm' := Int.mul_nonneg (show 0 ≤ k by omega) (show 0 ≤ A-1 by omega)
  simp only [Int.add_mul, Int.mul_sub, Int.one_mul, Int.mul_one] at hm hm' ⊢
  omega

-- At a small aligned step a lattice point cannot be skipped.
theorem aligned_grid (w H X : Int) (_hw : 0 < w)
    (hH : w ∣ H) (hX : w ∣ X) (hlo : X ≤ H) (hhi : H-X < w) : H = X := by
  have hd : w ∣ H-X := Int.dvd_sub hH hX
  have hz : (H-X) % w = 0 := Int.emod_eq_zero_of_dvd hd
  have he : (H-X) % w = H-X := Int.emod_eq_of_lt (by omega) hhi
  omega

#print axioms junction_budget
#print axioms spider_hull_cap
#print axioms primitive_exponent
#print axioms saturated_transit_mass
#print axioms scalar_threshold_bracket
#print axioms aligned_grid
end ForestChainResiduesAgent4
