import Std.Tactic

namespace ForcedOrbitAgent72

-- A path of length divisible by p has zero separated-terminal weight mod p.
theorem forced_path_weight (p L : Int) (hp : 0 < p) (h : L % p = 0) :
    (-L) % p = 0 ∧ (1 - L) % p = 1 % p := by
  constructor
  · exact Int.emod_eq_zero_of_dvd (Int.dvd_neg.mpr (Int.dvd_of_emod_eq_zero h))
  · rw [Int.sub_emod, h, Int.sub_zero]
    exact Int.emod_emod _ _

-- A length-two path contributes -1 to the sum of all allowed states.
theorem two_path_total (p : Int) (hp : 2 < p) :
    (1 - 2 : Int) % p ≠ 0 := by
  intro hz
  have he : (1 : Int) % p = 2 % p := Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr hz
  rw [Int.emod_eq_of_lt (by omega : 0 ≤ (1 : Int)) (by omega : (1 : Int) < p), Int.emod_eq_of_lt (by omega : 0 ≤ (2 : Int)) (by omega : (2 : Int) < p)] at he
  omega

-- The auxiliary ring factor is not lost by splitting a bad ring.
theorem split_ring_p_ge_five (p u : Int) (hp : 5 ≤ p) (hu : 4 ≤ u)
    (hbad : (2*u+1)%p=0) :
    0 < u-1 ∧ (2*1+1)%p ≠ 0 ∧ (2*(u-1)+1)%p ≠ 0 := by
  refine ⟨by omega, ?_, ?_⟩
  · change (3 : Int) % p ≠ 0
    rw [Int.emod_eq_of_lt (by omega : 0 ≤ (3 : Int)) (by omega : (3 : Int) < p)]
    omega
  · intro hz
    have he : (2*u+1)%p = (2*(u-1)+1+2)%p := by congr 1 <;> omega
    rw [he, Int.add_emod, hz, Int.zero_add, Int.emod_emod, Int.emod_eq_of_lt (by omega : 0 ≤ (2 : Int)) (by omega : (2 : Int) < p)] at hbad
    omega

theorem split_ring_p_three (u : Int) (hu : 4 ≤ u) (hbad : (2*u+1)%3=0) :
    0 < u-2 ∧ (2*2+1)%3 ≠ 0 ∧ (2*(u-2)+1)%3 ≠ 0 := by
  omega

-- Two auxiliary cycles may share one pure block in the divisible case.
theorem split_main_ring_p_ge_five (p t : Int) (hp : 5 ≤ p) (ht : 5 ≤ t)
    (hbad : (2*t-1)%p=0) :
    2 ≤ t-1 ∧ (2*2-1)%p ≠ 0 ∧ (2*(t-1)-1)%p ≠ 0 := by
  refine ⟨by omega, ?_, ?_⟩
  · change (3 : Int) % p ≠ 0
    rw [Int.emod_eq_of_lt (by omega : 0 ≤ (3 : Int)) (by omega : (3 : Int) < p)]
    omega
  · intro hz
    have he : (2*t-1)%p = (2*(t-1)-1+2)%p := by congr 1 <;> omega
    rw [he, Int.add_emod, hz, Int.zero_add, Int.emod_emod, Int.emod_eq_of_lt (by omega : 0 ≤ (2 : Int)) (by omega : (2 : Int) < p)] at hbad
    omega

theorem split_main_ring_p_three (t : Int) (ht : 5 ≤ t)
    (hbad : (2*t-1)%3=0) :
    2 ≤ t-2 ∧ (2*3-1)%3 ≠ 0 ∧ (2*(t-2)-1)%3 ≠ 0 := by omega

-- Hard rounding: if a nonnegative difference is a positive multiple of s,
-- at least one further fixed Y vertex is available beyond r.
theorem hard_core_capacity (s r diff R : Int) (hs : 0 < s) (hd : 0 < diff)
    (h : diff = s*(R-r)) : r < R := by
  apply Classical.byContradiction
  intro hn
  have hnon : R-r ≤ 0 := by omega
  have hm := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ s by omega) hnon
  omega

-- If the slack is congruent to r*n modulo s but strictly smaller, r cannot
-- be zero or one (the latter uses n<s).
theorem hard_residue_not_small (s n r delta : Int) (hs : 0 < s)
    (hn : 0 < n ∧ n < s) (hr : 0 ≤ r) (hd : 0 ≤ delta)
    (h : delta < r*n) (hmod : (r*n-delta)%s=0) : 2 ≤ r := by
  apply Classical.byContradiction
  intro hlt
  have hcases : r=0 ∨ r=1 := by omega
  rcases hcases with h0|h1
  · simp [h0] at h; omega
  · simp [h1] at h hmod
    have ht : (n-delta)%s = n-delta := Int.emod_eq_of_lt (by omega) (by omega)
    omega

-- The forced theta port's common-neighbour estimate in the hard case.
theorem hard_port_common (s r a : Int) (hs : 3 ≤ s) (hr : 2 ≤ r) (ha : 2 ≤ a) :
    s ≤ 2*(s-2)+(a-2+r) := by omega

-- Count all fixed Y leaves and free Y orbits in the special chain.
theorem special_count (s L m a r : Int) :
    s*(L*m-1)+(s+a+L*r) = L*(s*m+r)+a := by
  grind

-- All special blocks and the backbone use the same residue of X size.
theorem backbone_size (s p N n q : Int) (hN : N=n+s*q) :
    N*(s*(2*p-1)+1) = n+s*(N*(2*p-1)+q) := by
  grind

#print axioms forced_path_weight
#print axioms two_path_total
#print axioms split_ring_p_ge_five
#print axioms split_ring_p_three
#print axioms split_main_ring_p_ge_five
#print axioms split_main_ring_p_three
#print axioms hard_core_capacity
#print axioms hard_residue_not_small
#print axioms hard_port_common
#print axioms special_count
#print axioms backbone_size
end ForcedOrbitAgent72
