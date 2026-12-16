import Std

namespace FootprintRadius30

-- The diagonal cost of weighting horizontal footprints twice is absorbed by
-- their strictly smaller intersections. All arithmetic is over integers.
theorem weighted_second_moment (p q a b : Int)
    (hp : 3 ≤ p) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hlarge : q + 2 ≤ (p+2)*(a+2*b)) :
    q*(a+4*b)+(2*p+2)*a*(a-1)+4*(p+1)*a*b+4*p*b*(b-1)
      ≤ (2*p+2)*(a+2*b)*(a+2*b)+(q-(2*p+2))*(a+2*b) := by
  have h1 : 0 ≤ 2*p*a := Int.mul_nonneg (by omega) ha
  have h2 : 0 ≤ 2*((p+2)*(a+2*b)-(q+2)) := Int.mul_nonneg (by decide) (by omega)
  have heq : 4*(p+1)*a+4*(p+2)*b-2*q-4 =
      2*((p+2)*(a+2*b)-(q+2))+2*p*a := by grind
  have h3 : 0 ≤ 4*(p+1)*a+4*(p+2)*b-2*q-4 := by omega
  have h4 := Int.mul_nonneg hb h3
  have heq2 : (2*p+2)*(a+2*b)*(a+2*b)+(q-(2*p+2))*(a+2*b)
      -(q*(a+4*b)+(2*p+2)*a*(a-1)+4*(p+1)*a*b+4*p*b*(b-1))
      = b*(4*(p+1)*a+4*(p+2)*b-2*q-4) := by grind
  omega

theorem large_weight (p q r n : Int) (hp : 3 ≤ p) (hq : q=p*p)
    (hr : 2*q-(p+1) ≤ r) (hn : r-q+3 ≤ n) :
    q+2 ≤ (p+2)*n := by
  have h1 : q-p+2 ≤ n := by omega
  have h2 := Int.mul_le_mul_of_nonneg_left h1 (show 0 ≤ p+2 by omega)
  have heq : (p+2)*(q-p+2) = q+2+(p*q+2) := by grind
  have hq0 : 0 ≤ q := by rw [hq]; exact Int.mul_nonneg (by omega) (by omega)
  have h3 := Int.mul_nonneg (show 0 ≤ p by omega) hq0
  omega

theorem radius_product (p q R : Int) (hq : q=p*p) (hR : 2*R=q*(p-1)) :
    (2*p+2)*R=q*q-q := by grind

theorem radius_factor (q B R r : Int) (hR : B*R=q*q-q) :
    (r-q+3)*(q*q-B*r)-(q-B)*r = 2*q+B*(R-r)*(r-q+2) := by grind

theorem exclude_small_radius (q B R r n : Int)
    (hq : 0 < q) (hB : 0 ≤ B) (hR : B*R=q*q-q)
    (hr : q ≤ r) (hn : 0 < n) (htarget : r-q+3 ≤ n)
    (hcauchy : q*q*n*n ≤ r*(B*n*n+(q-B)*n)) : R < r := by
  by_cases h : R < r
  · exact h
  · exfalso
    have hrR : r ≤ R := by omega
    have hmul := Int.mul_le_mul_of_nonneg_left hrR hB
    have hc : 0 < q*q-B*r := by omega
    have hfactor : q*q*n*n-r*(B*n*n+(q-B)*n) = n*((q*q-B*r)*n-(q-B)*r) := by grind
    have hsmall : (q*q-B*r)*n ≤ (q-B)*r := by
      by_cases hgood : (q*q-B*r)*n ≤ (q-B)*r
      · exact hgood
      · exfalso
        have hpos := Int.mul_pos hn (show 0 < (q*q-B*r)*n-(q-B)*r by omega)
        omega
    have hmul2 := Int.mul_le_mul_of_nonneg_left htarget (show 0 ≤ q*q-B*r by omega)
    have hF : (r-q+3)*(q*q-B*r)-(q-B)*r ≤ 0 := by
      have hs : (q*q-B*r)*(r-q+3)=(r-q+3)*(q*q-B*r) := by grind
      omega
    have hnon := Int.mul_nonneg hB (show 0 ≤ R-r by omega)
    have hnon2 := Int.mul_nonneg hnon (show 0 ≤ r-q+2 by omega)
    have hfac := radius_factor q B R r hR
    omega

theorem boundary_factor (q B R : Int) (hR : B*R=q*q-q) :
    (R+1-q+3)*(q*q-B*(R+1))-(q-B)*(R+1) = (q-B)*(3-q) := by grind

#print axioms weighted_second_moment
#print axioms large_weight
#print axioms radius_product
#print axioms radius_factor
#print axioms exclude_small_radius
#print axioms boundary_factor

end FootprintRadius30
