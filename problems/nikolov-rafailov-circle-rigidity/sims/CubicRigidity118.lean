import Std

set_option warningAsError true
set_option maxHeartbeats 1500000

namespace CubicRigidity118

-- Algebraic identities for the weighted real cubic moment argument.
-- The linear algebra dimension lemma is used in the written proof; the
-- arithmetic consequences below do not claim a formalization of real rank.

theorem odd_cubic (p : Rat) :
    (1-p)^3-(1+p)^3 = -2*(3*p+p^3) := by grind

theorem even_cubic (p : Rat) :
    (1-p)^3+(1+p)^3 = 2+6*p^2 := by grind

theorem polar_cube (x y z : Rat) :
    (x+y+z)^3-(x+y)^3-(y+z)^3-(z+x)^3+x^3+y^3+z^3 =
      6*x*y*z := by grind

-- Polarization of ||x||^2 mu.x, with arbitrary scalar entries of a symmetric
-- bilinear form. Diagonal norms of x,y,z are a,b,c; cross products d,e,f.
theorem polar_metric_linear (a b c d e f l m n : Rat) :
    (a+b+c+2*d+2*e+2*f)*(l+m+n) -
      (a+b+2*d)*(l+m) - (b+c+2*e)*(m+n) -
      (c+a+2*f)*(n+l) + a*l + b*m + c*n =
      2*(d*n+e*l+f*m) := by grind

-- The rank-two restricted diagonal form factors through the two displayed
-- functionals (x.y) and alpha*c-mu.y.
theorem radical_form (alpha X Y M N c e : Rat) :
    -M*Y-N*X+alpha*(c*Y+e*X) = X*(alpha*e-N)+Y*(alpha*c-M) := by grind

private theorem sq_nonneg (x : Rat) : 0 <= x^2 := by
  rcases (Rat.le_total : 0 <= x ∨ x <= 0) with h | h
  · exact Rat.pow_nonneg h
  · have hn : 0 <= -x := by grind
    have H : 0 <= (-x)^2 := Rat.pow_nonneg hn
    have he : (-x)^2 = x^2 := by grind
    rwa [he] at H

-- One-axis obstruction, after the affine graph has been proved horizontal.
-- W is the total non-axis weight; w is the single positive axis weight.
theorem single_axis_impossible (alpha L W w T t : Rat)
    (hL : 0 < L) (hW : 0 < W) (hw : 0 < w)
    (hT : T < 0) (hTa : T*alpha = -L)
    (h2 : W*T^2+w*t^2 = alpha)
    (h3 : W*T^3+w*t^3 = -3*L)
    (h1 : W*T+w*t = L) : False := by
  have fact : w*t^2*(t-T) = (W*T^3+w*t^3)-T*(W*T^2+w*t^2) := by grind
  rw [h3, h2, hTa] at fact
  clear h2 h3 hTa
  have hsq : 0 <= t^2 := sq_nonneg t
  have hp : 0 <= w*t^2 := Rat.mul_nonneg (by grind) hsq
  have htT : t < T := by
    rcases (Rat.le_total : T <= t ∨ t <= T) with h | h
    · have hq : 0 <= t-T := by grind
      have hm : 0 <= w*t^2*(t-T) := Rat.mul_nonneg hp hq
      grind
    · rcases Rat.le_iff_lt_or_eq.mp h with hh | hh
      · exact hh
      · have hz : w*t^2*(t-T) = 0 := by grind
        grind
  have ht : t < 0 := by grind
  have hWT := Rat.mul_lt_mul_of_pos_left hT hW
  have hwt := Rat.mul_lt_mul_of_pos_left ht hw
  grind

-- The contradiction in the one-axis case leaves only the arithmetic cases
-- of the quotient-space rank bound (dim E=n+1, radical dim n-1).
theorem quotient_dimension (n m z r : Nat)
    (hn : 2 <= n) (hr : r <= 1) (hz : z <= m)
    (hsmall : z <= 1 → r = 0)
    (hbound : (n+1-r)+(n-1-r) <= m-z) : 2*n <= m := by
  by_cases h : z <= 1
  · have := hsmall h
    omega
  · omega

-- The exact low-degree Fisher test polynomials and their first deflations.
-- L_s f=(1-t^2) f''-s*t*f'. All identities have cleared denominators.
theorem quadratic_deflation (s t : Rat) :
    2*(s+1)*(1+(s+1)*t)^2 + (1-t^2)*2*(s+1)^2 -
      s*t*2*(s+1)*(1+(s+1)*t) = 2*(s+1)*(s+2)*(1+t) := by grind

theorem cubic_deflation (s t : Rat) :
    3*(s+2)*(t^2+t^3) + (1-t^2)*(2+6*t)-s*t*(2*t+3*t^2) =
      (s+4)*t^2+6*t+2 := by grind

theorem cubic_deflation_sos (s t : Rat) :
    (s+4)*((s+4)*t^2+6*t+2) = ((s+4)*t+3)^2+2*s-1 := by grind

theorem cubic_deflation_nonneg (s t : Rat) (hs : 1 <= s) :
    0 <= (s+4)*t^2+6*t+2 := by
  have H := cubic_deflation_sos s t
  have hsq : 0 <= ((s+4)*t+3)^2 := sq_nonneg _
  have hsp : 0 < s+4 := by grind
  have hprod : 0 < (s+4)*((s+4)*t^2+6*t+2) := by grind
  rcases (Rat.le_total :
    0 <= (s+4)*t^2+6*t+2 ∨ (s+4)*t^2+6*t+2 <= 0) with h | h
  · exact h
  · have hh := Rat.mul_le_mul_of_nonneg_left h (by grind : 0 <= s+4)
    grind

theorem cubic_second_deflation (s t : Rat) :
    2*(s+1)*((s+4)*t^2+6*t+2)+(1-t^2)*2*(s+4)-
      s*t*(2*(s+4)*t+6) = 6*(s+2)*(1+t) := by grind

-- A deflated chain is invariant under the original T_D. This identity is
-- scalar at each evaluation point and is the convex-combination mechanism.
theorem chain_convex (v w a b : Rat) (hb : b = v+a) :
    w*b+(1-w)*v = v+w*a := by
  rw [hb]
  grind

-- Construction of a non-cross-polytope equality case in every dimension.
-- X,Y are the two scalar eliminants for the positive/negative axis nodes.
theorem construction_moments (L a b W A B X Y : Rat)
    (hX : X = A*a*(a+L)) (hY : Y = B*b*(b-L))
    (hs : X+Y = 1+L^2) (hd : a*X-b*Y = -2*L)
    (hW : W*L = A*a-B*b-L) :
    -W*L+A*a-B*b = L ∧ W*L^2+A*a^2+B*b^2 = 1 ∧
      -W*L^3+A*a^3-B*b^3 = -3*L := by
  have h1 : A*a-B*b = W*L+L := by grind
  have eq2 : A*a^2+B*b^2+L*(A*a-B*b) = X+Y := by grind
  rw [h1, hs] at eq2
  have h2 : W*L^2+A*a^2+B*b^2 = 1 := by grind
  have eq3 : A*a^3-B*b^3+L*(A*a^2+B*b^2) = a*X-b*Y := by grind
  rw [hd] at eq3
  refine ⟨?_, h2, ?_⟩
  · grind
  · have H : A*a^2+B*b^2 = 1-W*L^2 := by grind
    rw [H] at eq3
    grind

theorem construction_elimination (a b L : Rat) :
    (b*(1+L^2)-2*L)*(b-L) - (a*(1+L^2)+2*L)*(a+L) -
      L*(a+b)*(a+L)*(b-L) = (a+b)*(b-a-(3+a*b)*L) := by grind

theorem construction_numerator_lower (L : Rat) (hL : L <= 1/64) :
    1/8 <= 1/4-25/8*L := by grind

theorem construction_denominator_upper (L : Rat) (hL : 0 <= L) (hU : L <= 1/64) :
    (1/4+L)*(1/2-L) <= 1/4 := by
  have h1 : 1/4+L <= 1/2 := by grind
  have h2 : 1/2-L <= 1/2 := by grind
  have hp : 0 <= 1/2-L := by grind
  have H := Rat.mul_le_mul_of_nonneg_right h1 hp
  have H' := Rat.mul_le_mul_of_nonneg_left h2 (by grind : (0:Rat) <= 1/2)
  grind

theorem construction_weight_large (L W D N : Rat)
    (hD : 0 < D) (hD' : D <= 1/4)
    (hN : 1/8 <= N) (he : W*L*D = N) : 1/2 <= W*L := by
  rcases (Rat.le_total : 1/2 <= W*L ∨ W*L <= 1/2) with h | h
  · exact h
  · rcases Rat.le_iff_lt_or_eq.mp h with hl | heq
    · have hlt := Rat.mul_lt_mul_of_pos_right hl hD
      have hle := Rat.mul_le_mul_of_nonneg_left hD' (by grind : (0:Rat) <= 1/2)
      grind
    · grind

#print axioms odd_cubic
#print axioms even_cubic
#print axioms polar_cube
#print axioms polar_metric_linear
#print axioms radical_form
#print axioms single_axis_impossible
#print axioms quotient_dimension
#print axioms quadratic_deflation
#print axioms cubic_deflation
#print axioms cubic_deflation_sos
#print axioms cubic_deflation_nonneg
#print axioms cubic_second_deflation
#print axioms chain_convex
#print axioms construction_moments
#print axioms construction_elimination
#print axioms construction_numerator_lower
#print axioms construction_denominator_upper
#print axioms construction_weight_large

end CubicRigidity118
