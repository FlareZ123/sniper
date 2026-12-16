import Std

namespace RareFootprintRadius30

-- C is the ordinary intersection bound, B is the sharp global bound.
-- At most K exceptional partners per transverse footprint add (B-C)K a
-- to the ordered-pair estimate. Horizontal footprints have weight two.
theorem weighted_exceptions (p q a b C D K : Int)
    (_hp : 3 ≤ p) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hC : p+2 ≤ C) (hD : 0 ≤ D) (hK : 0 ≤ K)
    (hlarge : b = 0 ∨ q-p+2 ≤ a+2*b)
    (hnlarge : 1 ≤ a+2*b) :
    q*(a+4*b)+C*a*(a-1)+4*(p+1)*a*b+4*p*b*(b-1)+D*K*a
      ≤ C*(a+2*b)*(a+2*b)+(q-C+D*K)*(a+2*b) := by
  have hDK := Int.mul_nonneg hD hK
  have hdelta :
      C*(a+2*b)*(a+2*b)+(q-C)*(a+2*b)
        -(q*(a+4*b)+C*a*(a-1)+4*(p+1)*a*b+4*p*b*(b-1))
        = b*(4*(C-p-1)*a+4*(C-p)*b-2*q-2*C+4*p) := by grind
  have hdelta_nonneg : 0 ≤ b*(4*(C-p-1)*a+4*(C-p)*b-2*q-2*C+4*p) := by
    rcases hlarge with hb0 | hlarge
    · rw [hb0]; simp
    · have h1 := Int.mul_nonneg (show 0 ≤ C-p-2 by omega) ha
      have h2 := Int.mul_nonneg (show 0 ≤ C-p-2 by omega) (show 0 ≤ a+2*b-1 by omega)
      have heq : 4*(C-p-1)*a+4*(C-p)*b-2*q-2*C+4*p =
          2*((C-p-2)*a+(C-p-2)*(a+2*b-1)+2*(a+2*b)-q+p-2) := by grind
      have hbr : 0 ≤ 4*(C-p-1)*a+4*(C-p)*b-2*q-2*C+4*p := by omega
      exact Int.mul_nonneg hb hbr
  have hextra := Int.mul_le_mul_of_nonneg_left (show a ≤ a+2*b by omega) hDK
  have hfinal : (q-C+D*K)*(a+2*b) = (q-C)*(a+2*b)+D*K*(a+2*b) := by grind
  omega

-- Cancel a positive total footprint weight from Cauchy-Schwarz.
theorem cancel_weight (q r C E n : Int) (hn : 0 < n)
    (h : q*q*n*n ≤ r*(C*n*n+E*n)) : q*q*n ≤ r*(C*n+E) := by
  by_cases hgood : q*q*n ≤ r*(C*n+E)
  · exact hgood
  · exfalso
    have hp := Int.mul_pos hn (show 0 < q*q*n-r*(C*n+E) by omega)
    have heq : q*q*n*n-r*(C*n*n+E*n)=n*(q*q*n-r*(C*n+E)) := by grind
    omega

-- A smaller positive weight gives a weaker but explicit radius lower bound.
theorem radius_from_weight (q r C E n N : Int)
    (hr : 0 ≤ r) (hE : 0 ≤ E) (hN : 0 ≤ N) (hn : N ≤ n)
    (h : q*q*n ≤ r*(C*n+E)) : q*q*N ≤ r*(C*N+E) := by
  have he := Int.mul_nonneg hr hE
  by_cases hc : 0 ≤ q*q-r*C
  · have hm := Int.mul_le_mul_of_nonneg_left hn hc
    have h1 : (q*q-r*C)*n = q*q*n-r*(C*n+E)+r*E := by grind
    have h2 : (q*q-r*C)*N = q*q*N-r*(C*N+E)+r*E := by grind
    omega
  · have hm := Int.mul_nonpos_of_nonpos_of_nonneg (show q*q-r*C ≤ 0 by omega) hN
    have h2 : (q*q-r*C)*N = q*q*N-r*(C*N+E)+r*E := by grind
    omega

-- The exact quadratic exclusion is stronger than the fixed lower weight.
theorem radius_quadratic (q r C E n : Int)
    (hr : 0 ≤ r) (hE : 0 ≤ E) (hmin : 0 ≤ r-q+3)
    (hn : r-q+3 ≤ n) (h : q*q*n ≤ r*(C*n+E)) :
    (r-q+3)*(q*q-C*r) ≤ E*r := by
  have h1 := radius_from_weight q r C E n (r-q+3) hr hE hmin hn h
  have heq : (r-q+3)*(q*q-C*r)-E*r = q*q*(r-q+3)-r*(C*(r-q+3)+E) := by grind
  omega

-- A simple exact integer predicate: no solving or rounding of the quadratic
-- is required. If f(L),f(U)>0 then all integer radii in [L,U] are excluded.
theorem quadratic_between (q C E L U r : Int) (hC : 0 ≤ C)
    (hL : L ≤ r) (hU : r ≤ U) (hne : L < U)
    (fL : 0 < (L-q+3)*(q*q-C*L)-E*L)
    (fU : 0 < (U-q+3)*(q*q-C*U)-E*U) :
    0 < (r-q+3)*(q*q-C*r)-E*r := by
  have h1 := Int.mul_nonneg (show 0 ≤ C by omega) (show 0 ≤ r-L by omega)
  have h2 := Int.mul_nonneg h1 (show 0 ≤ U-r by omega)
  have h3 := Int.mul_nonneg h2 (show 0 ≤ U-L by omega)
  have hf1 := Int.mul_nonneg (show 0 ≤ U-r by omega) (show 0 ≤ (L-q+3)*(q*q-C*L)-E*L by omega)
  have hf2 := Int.mul_nonneg (show 0 ≤ r-L by omega) (show 0 ≤ (U-q+3)*(q*q-C*U)-E*U by omega)
  have hsum : 0 < (U-r)*((L-q+3)*(q*q-C*L)-E*L)+(r-L)*((U-q+3)*(q*q-C*U)-E*U) := by
    by_cases hrL : r=L
    · have hpos := Int.mul_pos (show 0 < U-r by omega) fL
      omega
    · have hpos := Int.mul_pos (show 0 < r-L by omega) fU
      omega
  have heq : (U-L)*((r-q+3)*(q*q-C*r)-E*r) =
      (U-r)*((L-q+3)*(q*q-C*L)-E*L)+(r-L)*((U-q+3)*(q*q-C*U)-E*U)+C*(r-L)*(U-r)*(U-L) := by grind
  by_cases hgood : 0 < (r-q+3)*(q*q-C*r)-E*r
  · exact hgood
  · exfalso
    have hn := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ U-L by omega) (show (r-q+3)*(q*q-C*r)-E*r ≤ 0 by omega)
    omega

#print axioms weighted_exceptions
#print axioms cancel_weight
#print axioms radius_from_weight
#print axioms radius_quadratic
#print axioms quadratic_between

end RareFootprintRadius30
