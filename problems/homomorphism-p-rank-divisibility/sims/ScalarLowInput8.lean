import Std
namespace Agent8ScalarLowInput

-- At the first nonzero coefficient F_K=B_K+1-A_K, the
-- affine and homogeneous counts are both at most p-1.
theorem leading_bounds (p a b : Int) (_hp : 3≤p)
    (ha0 : 0≤a) (ha : a≤p-1) (hb0 : 0≤b) (hb : b≤p-1) :
    2-p≤b+1-a ∧ b+1-a≤p := by omega

-- The only possible nonzero multiple of p in the leading interval is p.
theorem only_critical_multiple (p c k : Int) (hp : 3≤p)
    (hc : 2-p≤c ∧ c≤p) (hne : c≠0) (h : c=p*k) : c=p := by
  by_cases hk0 : k=0
  · simp [hk0] at h
    omega
  · have hk : k≤ -1 ∨ 1≤k := by omega
    rcases hk with hneg|hpos
    · have h1 := Int.mul_le_mul_of_nonneg_left hneg (show 0≤p by omega)
      simp at h1
      omega
    · have h1 := Int.mul_le_mul_of_nonneg_left hpos (show 0≤p by omega)
      simp at h1
      omega

-- If the leading coefficient equals p, it still separates at u>=2.
theorem separation_margin (u delta : Nat) (hu : 2≤u) (hd : delta≤1) : delta<u := by omega

-- A unit-input exceptional block pays the full d exponent by adding
-- exactly its actual short-rank deficit to the p-scaled rank budget.
theorem critical_rank_charge (p d inc sigma : Nat) (hp : 1≤p)
    (hi : inc≤d) (hs : d-inc≤sigma) : p*d≤(p-1)*d+inc+sigma := by
  have h : p-1+1=p := by omega
  have h2 : (p-1)*d+d=p*d := by
    calc
      (p-1)*d+d = (p-1+1)*d := by rw [Nat.add_mul, Nat.one_mul]
      _ = p*d := by rw [h]
  omega

-- In a high-gain interval seeded by a reset block, seed and suffix
-- budgets add; a maximal critical deficit is paid only once.
theorem seed_suffix_charge (seed suffix before sigma f g : Int)
    (h : seed+suffix≤before) (hf : 0≤f ∧ f≤1) (hg : 0≤g ∧ g≤1) :
    seed+sigma+1+suffix+f-g≤before+sigma+2 := by omega

#print axioms leading_bounds
#print axioms only_critical_multiple
#print axioms separation_margin
#print axioms critical_rank_charge
#print axioms seed_suffix_charge
end Agent8ScalarLowInput
