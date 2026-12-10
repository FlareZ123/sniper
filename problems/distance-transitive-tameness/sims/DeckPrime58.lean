import Std

namespace DeckPrime58

-- All variables are exact integers. The graph-to-polynomial bridge is in
-- deck-prime-obstruction-agent58.md; these are the scalar reductions.

theorem kernel_gap (x a : Int) (hx : 2 ≤ x) (ha : 1 ≤ a) :
    2*x+a < x*(x+a)-(a+1)+2 := by
  have h : 0 ≤ x*(x-2) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ (x-2)*a := Int.mul_nonneg (by omega) (by omega)
  grind

theorem no_small_d (x a d r : Int)
    (hx : 2 ≤ x) (ha : 1 ≤ a) (hd : 1 ≤ d) (_hr : 0 < r)
    (hrel : r*(x+d-1)=d*(2*x+a+d))
    (hk : (a+1)*r ≤ x*(x+a))
    (hc : 0 < d*x-a*(x-1)) : ¬ d < a := by
  intro hda
  have hz : 1 ≤ a-d := by omega
  have hzx : x ≤ (a-d)*x := by
    have := Int.mul_le_mul_of_nonneg_right hz (show 0 ≤ x by omega)
    simpa using this
  have hax : x < a := by grind
  have hax' : x+1 ≤ a := by omega
  have hmul := Int.mul_le_mul_of_nonneg_right hax' (show 0 ≤ x-1 by omega)
  have hdge : x ≤ d := by
    by_cases hdx : x ≤ d
    · exact hdx
    ·
      have hdx' : d ≤ x-1 := by omega
      have hmul2 := Int.mul_le_mul_of_nonneg_right hdx' (show 0 ≤ x by omega)
      grind
  have hpos : 0 < d*(a-d+2) := Int.mul_pos (by omega) (by omega)
  have hfactor : (r-2*d)*(x+d-1) = d*(a-d+2) := by grind
  have hrd : 2*d < r := by
    by_cases h : 2*d < r
    · exact h
    · have hnon := Int.mul_nonpos_of_nonpos_of_nonneg (show r-2*d ≤ 0 by omega) (show 0 ≤ x+d-1 by omega)
      omega
  have hrx : 2*x < r := by omega
  have hmul3 := Int.mul_lt_mul_of_pos_left hrx (show 0 < a+1 by omega)
  have hmul4 := Int.mul_lt_mul_of_pos_left (show x+a < 2*(a+1) by omega) (show 0 < x by omega)
  grind

theorem no_next_d (x a d r : Int)
    (hx : 2 ≤ x) (ha : 1 ≤ a)
    (hrel : r*(x+d-1)=d*(2*x+a+d)) : d ≠ a+1 := by
  intro h
  have hfactor : (r-2*(a+1))*(x+a)=a+1 := by grind
  have hp : 0 < a+1 := by omega
  have hrpos : 0 < r-2*(a+1) := by
    by_cases hh : 0 < r-2*(a+1)
    · exact hh
    · have hnon := Int.mul_nonpos_of_nonpos_of_nonneg (show r-2*(a+1) ≤ 0 by omega) (show 0 ≤ x+a by omega)
      omega
  have hmul := Int.mul_le_mul_of_nonneg_right (show 1 ≤ r-2*(a+1) by omega) (show 0 ≤ x+a by omega)
  grind

theorem equal_d_forces_parameters (x a d r : Int)
    (hx : 2 ≤ x) (ha : 1 ≤ a)
    (hrel : r*(x+d-1)=d*(2*x+a+d)) (hd : d=a) :
    x=a+1 ∧ r=2*a+1 := by
  have hf : (r-2*a)*(x+a-1)=2*a := by grind
  have hpos : 0 < r-2*a := by
    by_cases hh : 0 < r-2*a
    · exact hh
    · have hnon := Int.mul_nonpos_of_nonpos_of_nonneg (show r-2*a ≤ 0 by omega) (show 0 ≤ x+a-1 by omega)
      omega
  have hlt : r-2*a < 2 := by
    by_cases hh : r-2*a < 2
    · exact hh
    · have hmul := Int.mul_le_mul_of_nonneg_right (show 2 ≤ r-2*a by omega) (show 0 ≤ x+a-1 by omega)
      grind
  have hr : r-2*a=1 := by omega
  grind

-- If d is larger than a by at least 2, the positive swap equality
-- cannot hold: its left side exceeds 2*d*k*delta.
theorem no_large_d (x a d r n k delta C rhs : Int)
    (hx : 2 ≤ x) (ha : 1 ≤ a) (hr : 2 ≤ r)
    (hd : 0 < d) (hdr : d < r) (hda : a+2 ≤ d)
    (hk : k=x*(x+a)) (hkr : (a+1)*r ≤ k)
    (hdelta : delta=2*x+a) (hC : C=d*x-a*(x-1))
    (hn : n*r=r*(1+k)+k*(k-a-1))
    (hbound : rhs < 2*k) (hEq : n*r*C=d*delta*rhs) : False := by
  have hkpos : 0 < k := by
    have := Int.mul_pos (show 0 < x by omega) (show 0 < x+a by omega)
    omega
  have hdelpos : 0 < delta := by omega
  have hCge : delta ≤ C := by
    have hmul := Int.mul_le_mul_of_nonneg_right hda (show 0 ≤ x by omega)
    grind
  have hCpos : 0 < C := by omega
  have har := Int.mul_nonneg (show 0 ≤ a-1 by omega) (show 0 ≤ r-2 by omega)
  have hkr2 : 2*r ≤ k-a-1+r := by grind
  have hnr : 2*k*d < n*r := by
    have hm1 := Int.mul_le_mul_of_nonneg_left hkr2 (show 0 ≤ k by omega)
    have hm2 := Int.mul_lt_mul_of_pos_left hdr (show 0 < 2*k by omega)
    grind
  have hm3 := Int.mul_lt_mul_of_pos_right hnr hCpos
  have hm4 := Int.mul_le_mul_of_nonneg_left hCge (show 0 ≤ 2*k*d by exact Int.mul_nonneg (by omega) (by omega))
  have hdp : 0 < d*delta := Int.mul_pos hd hdelpos
  have hm5 := Int.mul_lt_mul_of_pos_left hbound hdp
  grind

-- Nonswap residue equality is impossible throughout triangular c2=1.
theorem no_nonswap (x a d r n k delta rhs : Int)
    (hx : 2 ≤ x) (ha : 1 ≤ a) (hd : 0 < d) (hr : 2 ≤ r)
    (hnpos : 0 < n)
    (hk : k=x*(x+a)) (hdelta : delta=2*x+a)
    (hn : n*r=r*(1+k)+k*(k-a-1))
    (hbound : rhs < 2*k) (heq : n*(a*d+r*x)=delta*rhs) : False := by
  have hkpos : 0 < k := by
    have := Int.mul_pos (show 0 < x by omega) (show 0 < x+a by omega)
    omega
  have hdelpos : 0 < delta := by omega
  have hg := kernel_gap x a hx ha
  have hg' : delta < k-a-1+r := by omega
  have hm := Int.mul_lt_mul_of_pos_left hg' hkpos
  have hnr : k*delta < n*r := by grind
  have hm2 := Int.mul_lt_mul_of_pos_right hnr (show 0 < x by omega)
  have hkdpos : 0 ≤ k*delta := Int.mul_nonneg (by omega) (by omega)
  have hm3 := Int.mul_le_mul_of_nonneg_left hx hkdpos
  have had : 0 ≤ n*(a*d) := Int.mul_nonneg (by omega) (Int.mul_nonneg (by omega) (by omega))
  have hm4 := Int.mul_lt_mul_of_pos_left hbound hdelpos
  grind

-- In the equal-d case, the remaining equality forces a=1 (s=2).
theorem equal_d_small (a x r k delta n rhs : Int)
    (ha : 1 ≤ a) (hx : x=a+1) (hr : r=2*a+1)
    (hk : k=x*(x+a)) (hdelta : delta=2*x+a)
    (hn : n*r=r*(1+k)+k*(k-a-1))
    (hbound : rhs < 2*k) (heq : n*r=delta*rhs) : a=1 := by
  by_cases h : a=1
  · exact h
  · have ha2 : 2 ≤ a := by omega
    have hgap := Int.mul_nonneg (show 0 ≤ a-2 by omega) (show 0 ≤ 2*a by omega)
    have hg0 : k-a-1+r-2*delta = (a-2)*(2*a)+2*a-3 := by
      rw [hk, hr, hdelta, hx]
      grind
    have hg : 2*delta < k-a-1+r := by omega
    have hkpos : 0 < k := by
      have := Int.mul_pos (show 0 < x by omega) (show 0 < x+a by omega)
      omega
    have hm := Int.mul_lt_mul_of_pos_left hg hkpos
    have hnr : 2*k*delta < n*r := by grind
    have hm2 := Int.mul_lt_mul_of_pos_left hbound (show 0 < delta by omega)
    grind

#print axioms kernel_gap
#print axioms no_small_d
#print axioms no_next_d
#print axioms equal_d_forces_parameters
#print axioms no_large_d
#print axioms no_nonswap
#print axioms equal_d_small
end DeckPrime58
