import Std

namespace HalfQuadratic35

-- All analytic counting, geometry and binomial-coefficient estimates reduce
-- to these explicit integer/rational comparisons; those premises are separate.
theorem affine_gap (D d m : Int) (hD : 33 ≤ D) (hd : 2 ≤ d) (hdD : d ≤ D)
    (hm : D*(D+1)+2 ≤ 2*m) :
    0 < m*m-(d*(D-d+6)-3)*m-d^3+4*d^2+d*(D-1) := by
  have hD0 : 0 ≤ D := by omega
  have hd0 : 0 ≤ d := by omega
  have hsq := Int.sq_nonneg (D+6-2*d)
  have hquad := Int.mul_nonneg (show 0 ≤ D-20 by omega) hD0
  have hm0 : 0 ≤ m := by
    have := Int.mul_nonneg hD0 (show 0 ≤ D+1 by omega)
    grind
  have hg : 2*D ≤ m-(d*(D-d+6)-3) := by grind
  have hprod := Int.mul_le_mul_of_nonneg_left hg hm0
  have hmb := Int.mul_le_mul_of_nonneg_left hm hD0
  have hdc2 := Int.mul_self_le_mul_self hd0 hdD
  have hdc3a := Int.mul_le_mul_of_nonneg_right hdc2 hd0
  have hdc3b := Int.mul_le_mul_of_nonneg_left hdD (Int.mul_nonneg hD0 hD0)
  have hdc3 : d^3 ≤ D^3 := by grind
  have hpos := Int.mul_nonneg hd0 (show 0 ≤ D-1 by omega)
  have hdsq := Int.sq_nonneg d
  grind

-- The function g(K)=rK-(K-1)(K-2)/2 is concave, and the endpoints
-- below exclude K≥D+2 once a child-shadow bound gives K≤5D+4.
theorem quotient_left (D r : Int) (hr : D*(D+1) ≤ 2*r) :
    2*r*(D+1) ≤ 2*r*(D+2)-(D+1)*D := by grind

theorem quotient_right (D r : Int) (hD : 33 ≤ D)
    (hr : D*(D+1) ≤ 2*r) :
    2*r*(D+1) < 2*r*(5*D+4)-(5*D+3)*(5*D+2) := by
  have h1 := Int.mul_le_mul_of_nonneg_right hr (show 0 ≤ 4*D+3 by omega)
  have h2 := Int.mul_nonneg (show 0 ≤ D-6 by omega) (Int.mul_nonneg (show 0 ≤ D by omega) (show 0 ≤ D by omega))
  have h3 := Int.mul_nonneg (show 0 ≤ D-6 by omega) (show 0 ≤ D by omega)
  grind

theorem quotient_concavity (D r K : Int) (hD : 33 ≤ D)
    (hr : D*(D+1) ≤ 2*r) (hlo : D+2 ≤ K) (hhi : K ≤ 5*D+4) :
    2*r*(D+1) ≤ 2*r*K-(K-1)*(K-2) := by
  let F (x : Int) := 2*r*x-(x-1)*(x-2)-2*r*(D+1)
  have hl : 0 ≤ F (D+2) := by
    have := quotient_left D r hr
    unfold F
    grind
  have hh : 0 ≤ F (5*D+4) := by
    have := quotient_right D r hD hr
    unfold F
    grind
  have ha := Int.mul_nonneg (show 0 ≤ K-(D+2) by omega) (show 0 ≤ (5*D+4)-K by omega)
  have hb := Int.mul_nonneg hl (show 0 ≤ (5*D+4)-K by omega)
  have hc := Int.mul_nonneg hh (show 0 ≤ K-(D+2) by omega)
  have hd := Int.mul_nonneg (show 0 ≤ 4*D+2 by omega) ha
  have he : (4*D+2)*F K = F (D+2)*(5*D+4-K) + F (5*D+4)*(K-(D+2)) + (4*D+2)*((K-(D+2))*(5*D+4-K)) := by
    unfold F
    grind
  have hsum : 0 ≤ (4*D+2)*F K := by omega
  have hz : (4*D+2)*0 ≤ (4*D+2)*F K := by simpa using hsum
  have hF := Int.le_of_mul_le_mul_left hz (show 0 < 4*D+2 by omega)
  unfold F at hF
  grind

-- For the weighted comparison, let H be the sum of geometric-series
-- majorants, λ=(D-1)/R and τ=(D-2)/(R-D+2). The proof uses
-- H≤D/2, τ≤2/D, λH≤(D-1)/(D+1). The next lemma verifies the
-- final comparison in multiplication-only form (no division conventions).
theorem comb_weight (D H tau lam : Rat) (hD : 4 ≤ D)
    (hH0 : 0 ≤ H) (hH : 2*H ≤ D) (ht0 : 0 ≤ tau) (ht : D*tau ≤ 2)
    (hl0 : 0 ≤ lam) (hl : D*(D+1)*lam ≤ 2*(D-1)) :
    lam*H < 1-H*tau^2/2 := by
  have hD0 : 0 ≤ D := by grind
  have hD1 : 0 ≤ D+1 := by grind
  have ht2 := Rat.mul_nonneg ht0 ht0
  have hA := Rat.mul_le_mul_of_nonneg_right hH ht2
  have hB := Rat.mul_le_mul_of_nonneg_right ht ht0
  have htH : H*tau^2 ≤ tau := by grind
  have hC := Rat.mul_le_mul_of_nonneg_left htH hD0
  have hDHT : D*(H*tau^2) ≤ 2 := by grind
  have hE := Rat.mul_le_mul_of_nonneg_right hH hl0
  have hF := Rat.mul_le_mul_of_nonneg_left hE hD1
  have hL : (D+1)*lam*H ≤ D-1 := by grind
  have hG := Rat.mul_le_mul_of_nonneg_left hL hD0
  have hJ := Rat.mul_le_mul_of_nonneg_left hDHT hD1
  have hK : 0 < D*(D+1) := Rat.mul_pos (by grind) (by grind)
  have hZ : (D*(D+1))*(lam*H) < (D*(D+1))*(1-H*tau^2/2) := by grind
  exact Rat.lt_of_mul_lt_mul_left hZ (Rat.le_of_lt hK)

theorem repeated_ratio (D r a : Int) (hD : 33 ≤ D) (ha : 0 ≤ a) (haD : a ≤ D-1)
    (hr : D*(D+1) ≤ 2*r) :
    16*D < r-D+1 ∧ D*a ≤ 2*(r-a+1) := by
  have h1 := Int.mul_le_mul_of_nonneg_left (show 34 ≤ D+1 by omega) (show 0 ≤ D by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left haD (show 0 ≤ D by omega)
  grind

theorem comb_ratio (D r b : Int) (hD : 4 ≤ D) (hb : 0 ≤ b)
    (hr : D*(D+1) ≤ 2*r) :
    D*(D-2) ≤ 2*(r+b-D+2) ∧ 0 < r+b-D+2 := by
  have h1 := Int.mul_nonneg (show 0 ≤ D by omega) (show 0 ≤ D-1 by omega)
  grind

theorem sharp_boundary (D r : Int) (hD : 33 ≤ D) (hr : 2*r=D*(D+1)-2) :
    2*(r-D)=(D+1)*(D-2) ∧ 18 < D-2 := by grind

#print axioms affine_gap
#print axioms quotient_left
#print axioms quotient_right
#print axioms quotient_concavity
#print axioms comb_weight
#print axioms repeated_ratio
#print axioms comb_ratio
#print axioms sharp_boundary
end HalfQuadratic35
