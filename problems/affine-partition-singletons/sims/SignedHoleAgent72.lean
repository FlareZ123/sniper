import Std

/-! Agent 72: arithmetic core of the signed residual argument for affine
hole sets. Integer signed counts are essential; the affine incidence
identities and projection lemma are proved in the companion manuscript. -/

namespace SignedHoleAgent72

private theorem sq_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · have hn : 0 ≤ -x := by omega
    have hp := Int.mul_nonneg hn hn
    grind

/-- There cannot be m+1 near-full lines. The geometric lower union bound
    is (m+1)(q+1-m) - m(m+1)/2. -/
theorem union_gap (m q : Int) (hm : 1 ≤ m) (hq : 2*m*m+2 ≤ q) :
    2*m*q < 2*(m+1)*(q+1-m)-m*(m+1) := by
  have h := Int.mul_nonneg (show 0 ≤ m by omega) (show 0 ≤ m-1 by omega)
  have he : 2*(m+1)*(q+1-m)-m*(m+1) - 2*m*q = 2*q - 3*m*m - m + 2 := by grind
  have hn : 0 ≤ m*m-m := by grind
  grind

/-- With t≤m long lines the total negative correction is bounded by the
    number of missing incidences and intersecting pairs. -/
theorem error_bound (m t e : Int) (ht : 0 ≤ t) (htm : t ≤ m)
    (hm : 1 ≤ m) (he : 2*e ≤ 2*t*(m-1)+t*(t-1)) :
    2*e ≤ 3*m*(m-1) := by
  have h1 := Int.mul_nonneg (show 0 ≤ m-t by omega) (show 0 ≤ m-1 by omega)
  have h2 := Int.mul_nonneg (show 0 ≤ m-t by omega) (show 0 ≤ m+t-1 by omega)
  have h3 : 3*m*(m-1) - (2*t*(m-1)+t*(t-1)) =
      2*((m-t)*(m-1))+(m-t)*(m+t-1) := by grind
  grind

/-- Enough parallel planes avoid the negative support. The square is
    stronger than q*m, uniformly including m=1,2,3. -/
theorem clean_square (m q e : Int) (hm : 1 ≤ m)
    (hq : 2*m*m+2 ≤ q) (he : 2*e ≤ 3*m*(m-1)) :
    0 < q-e ∧ m*q < (q-e)*(q-e) := by
  let u := q-(2*m*m+2)
  have hu : 0 ≤ u := by dsimp [u]; omega
  have hqeq : q = 2*m*m+2+u := by dsimp [u]; omega
  let v := m*m+3*m+4+2*u
  have hms := sq_nonneg m
  have hv : 0 < v := by dsimp [v]; omega
  have hd : v ≤ 2*(q-e) := by
    have heq : 2*q-3*m*(m-1) = v := by dsimp [v]; grind
    omega
  have hp : 0 < q-e := by omega
  have hmul := Int.mul_nonneg (show 0 ≤ 2*(q-e)-v by omega)
    (show 0 ≤ 2*(q-e)+v by omega)
  have hmul' : v*v ≤ 4*((q-e)*(q-e)) := by grind
  have ha := sq_nonneg (m-1)
  have hb := Int.mul_nonneg hms ha
  have hc := Int.mul_nonneg hu (show 0 ≤ m*m+2*m+4+u by omega)
  have hidentity : v*v - 4*m*q =
      m*m*((m-1)*(m-1))+16*m*m+16*m+16+4*(u*(m*m+2*m+4+u)) := by
    dsimp [v]; grind
  have hf : 4*m*q < v*v := by grind
  exact ⟨hp, by grind⟩

/-- A common least residue r and the clean-plane counting bound imply
    r<q-e. Any integer congruent to r and at least -e is nonnegative. -/
theorem signed_plane_nonneg (m q e r a z : Int) (hm : 1 ≤ m)
    (hq : 2*m*m+2 ≤ q) (he : 2*e ≤ 3*m*(m-1))
    (hr : 0 ≤ r) (ha : r*(q-e) ≤ a) (ha' : a ≤ m*q)
    (hz : -e ≤ z) (hcong : ∃ k : Int, z = r+q*k) : 0 ≤ z := by
  obtain ⟨hd,hds⟩ := clean_square m q e hm hq he
  have hrlt : r < q-e := by
    by_cases hn : r < q-e
    · exact hn
    · have hmul := Int.mul_le_mul_of_nonneg_right (show q-e ≤ r by omega) (show 0 ≤ q-e by omega)
      omega
  have hqpos : 0 < q := by
    have hh := sq_nonneg m
    grind
  obtain ⟨k,hk⟩ := hcong
  by_cases hk' : 0 ≤ k
  · have hh := Int.mul_nonneg (show 0 ≤ q by omega) hk'
    omega
  · have hh := Int.mul_le_mul_of_nonneg_left (show k ≤ -1 by omega) (show 0 ≤ q by omega)
    grind

/-- Comparison of the lower and upper rich-plane pair incidences.
    a is the remaining number of positive points; i is the ordered
    pair count across rich planes. -/
theorem rich_pair_contradiction (m q a i : Int) (hm : 1 ≤ m)
    (hq : 2*m*m+2 ≤ q) (ha : 0 < a) (ham : a ≤ m*q)
    (hl : (q-1)*(q-1)*a ≤ i) (hu : i ≤ 2*m*a*(a-1)) : False := by
  have hms := sq_nonneg m
  have hq0 : 0 ≤ q := by grind
  have h1 := Int.mul_nonneg hq0 (show 0 ≤ q-2*m*m-2 by omega)
  have h2 : (q-1)*(q-1) - 2*m*m*q = q*(q-2*m*m-2)+1 := by grind
  have h3 : 2*m*m*q < (q-1)*(q-1) := by grind
  have h4 := Int.mul_le_mul_of_nonneg_left ham (show 0 ≤ 2*m by omega)
  have h5 : 2*m*(a-1) ≤ 2*m*m*q := by grind
  have h6 := Int.mul_lt_mul_of_pos_right (show 2*m*(a-1) < (q-1)*(q-1) by omega) ha
  grind

/-- The nonrich-plane square subtraction identity in AG(3,q). Here w
    is the residual total divided by q; S is the sum of squared
    point weights (including the negative ones). -/
theorem residual_square_identity (q w S : Int) :
    (q+1)*(w*q)*(w*q)+q*q*S - w*(q*q+q+1)*(w*q) =
      q*q*S-w*w*q := by grind

/-- The weighted second moment is at least that of a positive support
    of size a, and the residual total w*q is no larger than a. These
    give the exact ordered-pair lower bound after multiplying by q. -/
theorem square_to_pairs (q w S a R i : Int) (hq : 1 ≤ q)
    (hw : 0 ≤ w) (hwq : w ≤ q) (ha : w*q ≤ a) (hS : a ≤ S)
    (hR : q*q*S-w*w*q ≤ R)
    (hi : (q-1)*R ≤ q*i) : (q-1)*(q-1)*a ≤ i := by
  have h1 := Int.mul_le_mul_of_nonneg_left hwq hw
  have h2 : w*w ≤ a := by omega
  have h3 := Int.mul_le_mul_of_nonneg_left hS (sq_nonneg q)
  have h4 := Int.mul_le_mul_of_nonneg_right h2 (show 0 ≤ q by omega)
  have h5 : (q*q-q)*a ≤ R := by grind
  have h6 := Int.mul_le_mul_of_nonneg_left h5 (show 0 ≤ q-1 by omega)
  have h7 : q*((q-1)*(q-1)*a) ≤ q*i := by grind
  exact Int.le_of_mul_le_mul_left h7 (by omega)

#print axioms union_gap
#print axioms error_bound
#print axioms clean_square
#print axioms signed_plane_nonneg
#print axioms rich_pair_contradiction
#print axioms residual_square_identity
#print axioms square_to_pairs

end SignedHoleAgent72
