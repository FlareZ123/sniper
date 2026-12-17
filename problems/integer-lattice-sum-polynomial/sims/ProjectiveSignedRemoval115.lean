import Std

set_option maxHeartbeats 0
set_option maxRecDepth 4096

namespace ProjectiveSignedRemoval115

/-- The gap between the two adjacent values of an integral congruence class. -/
theorem adjacent_nonnegative (q eta k f : Int) (hq : 1 < q)
    (hf : f = q*k-eta) : 0 <= (f+eta)*(f-(q-eta)) := by
  have hq0 : 0 <= q := by omega
  have hF1 : f+eta = q*k := by omega
  have hF2 : f-(q-eta) = q*(k-1) := by
    rw [Int.mul_sub]
    omega
  rw [hF1,hF2]
  by_cases hk : k <= 0
  · exact Int.mul_nonneg_of_nonpos_of_nonpos
      (Int.mul_nonpos_of_nonneg_of_nonpos hq0 hk)
      (Int.mul_nonpos_of_nonneg_of_nonpos hq0 (show k-1 <= 0 by omega))
  · exact Int.mul_nonneg (Int.mul_nonneg hq0 (show 0 <= k by omega))
      (Int.mul_nonneg hq0 (show 0 <= k-1 by omega))

/-- Zero-residue tail comparison, with positive denominators cleared. -/
theorem tail_zero (C F U : Int) (hC : 0 < C) (hF : C < F) (hU : F <= U) :
    U*(F-C)*F <= (U-C)*F*F := by
  have h := Int.mul_nonneg (Int.mul_nonneg (show 0 <= C by omega)
    (show 0 <= F by omega)) (show 0 <= U-F by omega)
  grind

/-- Adjacent-congruence tail comparison, with positive denominators cleared. -/
theorem tail_adjacent (q eta C F U : Int)
    (heta : 0 < eta) (hC : q-eta <= C) (hC0 : 0 <= C)
    (hF : C < F) (hU : F <= U) :
    (U-(q-eta))*(F-C)*(F+eta) <= (U-C)*(F+eta)*(F-(q-eta)) := by
  have h := Int.mul_nonneg (Int.mul_nonneg (show 0 <= C-(q-eta) by omega)
    (show 0 <= U-F by omega)) (show 0 <= F+eta by omega)
  grind

/-- Uniform arithmetic gap required by the adjacent-residue estimate. -/
theorem adjacent_gap (q eta k : Int) (hq : 2 <= q) (hk : 0 <= k)
    (he : 1 <= eta) (heq : eta < q) :
    (q-1)*(q*k+eta)-eta*(q-eta) <= 2*(q-1)*((q-1)*k+eta-1) := by
  have hp := Int.mul_nonneg (show 0 <= q-2 by omega) hk
  by_cases h : eta=1
  · subst eta
    have h1 := Int.mul_nonneg (show 0 <= q-1 by omega) hp
    grind
  · have h2 := Int.mul_nonneg (show 0 <= q-1 by omega)
      (show 0 <= (q-2)*k+eta-2 by omega)
    have h3 := Int.mul_nonneg (show 0 <= eta by omega) (show 0 <= q-eta by omega)
    grind

/-- A unified aggregate moment rearrangement, with expectation denominators
    cleared: A is the target, L the congruence floor, B the mass slope. -/
theorem moment_aggregate (D M V R L A B : Int)
    (hD : 0 <= D) (hM : 0 <= M) (hDen : 0 < D+M)
    (hV : A+B*M <= V) (hGap : A-L <= B*D)
    (hR : (D+M)*R <= M*(V-L)) : A <= V-R := by
  have h1 := Int.mul_nonneg hD (show 0 <= V-A-B*M by omega)
  have h2 := Int.mul_nonneg hM (show 0 <= B*D-(A-L) by omega)
  have h3 : 0 <= (D+M)*(V-R-A) := by grind
  by_cases hn : A <= V-R
  · exact hn
  · have h4 := Int.mul_neg_of_pos_of_neg hDen (show V-R-A < 0 by omega)
    omega

/-- The gap after clearing the common expectation denominator, zero residue. -/
theorem zero_gap_scaled (q s D N : Int) (hq : 2 <= q)
    (hD : s <= 2*D) (hN : 0 <= N) : N*(q-1)*s <= 2*N*(q-1)*D := by
  have h := Int.mul_nonneg (Int.mul_nonneg hN (show 0 <= q-1 by omega))
    (show 0 <= 2*D-s by omega)
  grind

/-- The adjacent gap also survives any nonnegative common denominator. -/
theorem adjacent_gap_scaled (q eta k N : Int) (hq : 2 <= q) (hk : 0 <= k)
    (he : 1 <= eta) (heq : eta < q) (hN : 0 <= N) :
    N*(q-1)*(q*k+eta)-N*eta*(q-eta) <= 2*N*(q-1)*((q-1)*k+eta-1) := by
  have h := adjacent_gap q eta k hq hk he heq
  have h1 := Int.mul_nonneg hN (show 0 <= 2*(q-1)*((q-1)*k+eta-1)-
    ((q-1)*(q*k+eta)-eta*(q-eta)) by omega)
  grind

/-- The p-divisibility reduction in the equality classification leads to
    an impossible equation when the remaining scale T is at least q. -/
theorem large_rank_exclusion (q k T b : Int) (hq : 2 <= q)
    (hk1 : 1 <= k) (hk2 : k < q) (hT : q <= T)
    (hb1 : 2 <= b) (hb2 : b < q) :
    Not (k*((q-k)*T-1) = (b-1)*(q-b)) := by
  have h0 := Int.mul_nonneg (show 0 <= k-1 by omega) (show 0 <= q-1-k by omega)
  have h1 : q-1 <= k*(q-k) := by grind
  have h2 := Int.mul_nonneg (show 0 <= T by omega) (show 0 <= k*(q-k)-(q-1) by omega)
  have h3 := Int.mul_nonneg (show 0 <= q-1 by omega) (show 0 <= T-q by omega)
  have h4 : (q-1)*(q-1) <= k*((q-k)*T-1) := by grind
  have h5 := Int.mul_nonneg (show 0 <= b-1 by omega) (show 0 <= q-1 by omega)
  have h6 := Int.mul_nonneg (show 0 <= b-1 by omega) (show 0 <= b-1 by omega)
  have h7 : 0 < (q-1)*(q-1)-(b-1)*(q-b) := by
    have h8 := Int.mul_pos (show 0 < q-b by omega) (show 0 < q-b by omega)
    grind
  intro heq
  omega

#print axioms adjacent_nonnegative
#print axioms tail_zero
#print axioms tail_adjacent
#print axioms adjacent_gap
#print axioms moment_aggregate
#print axioms zero_gap_scaled
#print axioms adjacent_gap_scaled
#print axioms large_rank_exclusion
end ProjectiveSignedRemoval115
