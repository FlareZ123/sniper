import Std

namespace RoldanGrid26

-- All arithmetic in integers; geometric reductions are proved in prose.
-- Let l and h denote the square of the lower and upper area-band endpoints.
-- The two diagonal population products x,y have a common area product.
theorem product_gate (l h x y z : Int)
    (hl : 0 < l) (hh : l <= h) (_hx : 0 <= x) (_hy : 0 <= y)
    (hxl : l*x <= z) (hxh : z <= h*x)
    (hyl : l*y <= z) (hyh : z <= h*y)
    (hsmall : (h-l)*x < l) : x = y := by
  by_cases hxy : x < y
  · have hstep : x+1 <= y := by omega
    have hm := Int.mul_le_mul_of_nonneg_left hstep (by omega : 0 <= l)
    have he : l*(x+1) = l*x+l := by grind
    have hf : h*x = l*x+(h-l)*x := by grind
    omega
  · by_cases hyx : y < x
    · have hstep : y+1 <= x := by omega
      have hm := Int.mul_le_mul_of_nonneg_left hstep (by omega : 0 <= h)
      have he : h*(y+1) = h*y+h := by grind
      have hf : h*x = l*x+(h-l)*x := by grind
      omega
    · omega

-- The convenient 3D gate when A >= D.
theorem threeD_gate (A D a d : Int)
    (hA : 0 < A) (hD : 0 <= D) (hDA : D <= A)
    (ha : 0 <= a) (hd : 0 <= d) (hs : 3*D*a*d < A) :
    ((A+D)*(A+D)-A*A)*(a*d) < A*A := by
  have h1 := Int.mul_le_mul_of_nonneg_left hDA hD
  have h2 : (A+D)*(A+D)-A*A <= 3*A*D := by grind
  have h3 := Int.mul_le_mul_of_nonneg_right h2 (Int.mul_nonneg ha hd)
  have h4 := Int.mul_lt_mul_of_pos_left hs hA
  have h5 : 3*A*D*(a*d) = A*(3*D*a*d) := by grind
  omega

-- Exact cap expansion; useful for the separate bridge obstruction.
theorem cap_identity (n r m h : Int) :
    (2*n+h)*((2*r+3*m)*h-6*m*n) =
      3*m*h*h+2*(r*h*(2*n+h)-6*m*n*n) := by grind

-- Cross multiplication of row and complement average areas.
theorem row_identity (u U v a s : Int) :
    (2*u*v)*(s-a)-(2*(U-u)*v)*a = 2*v*(s*u-U*a) := by grind

-- If the row counts factor with common b, cancel it before the
-- prime/coprime determinant lower bound.
theorem row_factor_identity (u U v a A b : Int) :
    (2*u*v)*(A*b-a*b)-(2*(U-u)*v)*(a*b) =
      b*(2*v*(A*u-U*a)) := by grind

-- Two-dimensional rank-one population lower bound in cross-multiplied form.
theorem rank_one_bound (U V D s a b : Int)
    (hU : 0 < U) (_hV : 0 < V) (hD : 0 < D) (hs : 0 < s)
    (ha : 0 <= a) (_hb : 0 <= b)
    (hrow : 2*V <= D*s*a) (hcol : 2*U <= D*s*b) :
    4*U*V <= D*D*s*s*(a*b) := by
  have h1 : 0 <= 2*U := by omega
  have h2 : 0 <= D*s*a := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) ha
  have h3 := Int.mul_le_mul_of_nonneg_right hrow h1
  have h4 := Int.mul_le_mul_of_nonneg_left hcol h2
  have h5 : 2*V*(2*U) = 4*U*V := by grind
  have h6 : D*s*a*(D*s*b) = D*D*s*s*(a*b) := by grind
  omega

-- A genuine proper cut cannot have exactly proportional widths/counts
-- when the parent length and total count are coprime.
theorem coprime_determinant (U s m u : Nat)
    (hc : Nat.Coprime s U) (hm : 0 < m) (hms : m < s) :
    s*u ≠ U*m := by
  intro he
  have hd : s ∣ U*m := he ▸ Nat.dvd_mul_right s u
  have hdm := hc.dvd_of_dvd_mul_left hd
  have hle := Nat.le_of_dvd hm hdm
  omega

-- The nonzero integer determinant of a row forces a lower population.
theorem row_population_bound (V D s a b T : Int)
    (hV : 0 < V) (hD : 0 <= D) (_hs : 0 <= s)
    (_ha : 0 <= a) (_hb : 0 <= b) (hT : 1 <= T)
    (hfactor : a*b <= s)
    (hcut : 2*V*T <= D*b*a) :
    2*V <= D*s := by
  have h1 := Int.mul_le_mul_of_nonneg_left hT (by omega : 0 <= 2*V)
  have h2 := Int.mul_le_mul_of_nonneg_left hfactor hD
  have h3 : 2*V*1 = 2*V := by grind
  have h4 : D*b*a = D*(a*b) := by grind
  omega

-- Successive possible areas of smaller chord-side caps have a large gap.
theorem cap_step (n h : Int) (hh : 1 <= h) :
    2*n+3 <= (h+1)*(2*n+h+1)-h*(2*n+h) := by grind

#print axioms product_gate
#print axioms threeD_gate
#print axioms cap_identity
#print axioms row_identity
#print axioms row_factor_identity
#print axioms rank_one_bound
#print axioms coprime_determinant
#print axioms row_population_bound
#print axioms cap_step
end RoldanGrid26
