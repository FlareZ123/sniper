import Std

/-! Rational algebra for the acute equal-third boundary triangle and the
shortest-side strip continuation. The analytic geometry, intermediate value
argument and polynomial degree argument are in the accompanying manuscript. -/
namespace QuadPerimeters11

def G (d y : Rat) : Rat := 3*d^2+7*d*y+d+3*y-6

def H (d y : Rat) : Rat := (1+d)*(1+y)*(3+d)^2-2*(2+d-y)*(3-d)^2

def A (d : Rat) : Rat := (1+d)*(3+d)^2+2*(3-d)^2

def K (d : Rat) : Rat := 3*d^4+44*d^3+(6*d-3)^2+6*d^2+18

/-- The nonacute endpoint dot product, cleared of positive denominators.
BC=1, CA=b, AB=c, d=b+c-2, y=c-b; s=(1+b+c)/3.
q' = (b-s+1) C + (s-1) A, r=(s/c) A, B=0.
D = b^2*c * (Q-B) dot (Q-R). -/
def DotNum (b c s : Rat) : Rat :=
  let h := (1+c^2-b^2)/2
  let u := b-s+1
  let v := s-1
  c*(u^2+v^2*c^2+2*u*v*h) - s*b*(u*h+v*c^2)

theorem endpoint_dot_identity (b c : Rat) :
  36*DotNum b c ((1+b+c)/3) =
    b*(c-b-1)*(3+(b+c-2))*G (b+c-2) (c-b) := by
  simp only [DotNum, G]
  grind

theorem endpoint_nonacute (b c : Rat) (hb : 0 < b) (hbc : b ≤ c)
    (hy : c-b < 1) (hdot : DotNum b c ((1+b+c)/3) ≤ 0) :
    0 ≤ G (b+c-2) (c-b) := by
  have h := endpoint_dot_identity b c
  by_cases hn : 0 ≤ G (b+c-2) (c-b)
  · exact hn
  have hg : G (b+c-2) (c-b) < 0 := by grind
  have h1 : 0 < 1-(c-b) := by grind
  have h2 : 0 < 3+(b+c-2) := by grind
  have h3 : 0 < -G (b+c-2) (c-b) := by grind
  have hp := Rat.mul_pos (Rat.mul_pos (Rat.mul_pos hb h1) h2) h3
  have he : b*(1-(c-b))*(3+(b+c-2))*(-G (b+c-2) (c-b)) =
      b*(c-b-1)*(3+(b+c-2))*G (b+c-2) (c-b) := by grind
  grind

theorem positive_certificate_identity (d y : Rat) :
    (7*d+3)*H d y = A d * G d y + (3-d)*K d := by
  simp only [H,A,G,K]
  grind

private theorem sq_nonneg (x : Rat) : 0 ≤ x^2 := by
  by_cases h : 0 ≤ x
  · exact Rat.pow_nonneg h
  · have hh : 0 ≤ -x := by grind
    have hp : 0 ≤ (-x)^2 := Rat.pow_nonneg hh
    grind

private theorem pow3_nonneg (x : Rat) (hx : 0 ≤ x) : 0 ≤ x^3 :=
  Rat.pow_nonneg hx

theorem H_pos (d y : Rat) (hd : 0 ≤ d) (hd3 : d < 3) (hg : 0 ≤ G d y) :
    0 < H d y := by
  have hd4 : 0 ≤ d^4 := Rat.pow_nonneg hd
  have hd3' : 0 ≤ d^3 := Rat.pow_nonneg hd
  have hd2 : 0 ≤ d^2 := Rat.pow_nonneg hd
  have hs := sq_nonneg (6*d-3)
  have hk : 0 < K d := by
    unfold K
    grind
  have hA1 : 0 ≤ (1+d)*(3+d)^2 := Rat.mul_nonneg (by grind) (sq_nonneg _)
  have hA2 : 0 ≤ 2*(3-d)^2 := Rat.mul_nonneg (by decide) (sq_nonneg _)
  have ha : 0 ≤ A d := by unfold A; grind
  have hAg := Rat.mul_nonneg ha hg
  have hK := Rat.mul_pos (show 0 < 3-d by grind) hk
  have h := positive_certificate_identity d y
  by_cases hn : 0 < H d y
  · exact hn
  have hh : H d y ≤ 0 := by grind
  have hfac : 0 ≤ 7*d+3 := by grind
  have hn2 := Rat.mul_le_mul_of_nonneg_left hh hfac
  grind

/-- Algebraic form of sin(C/2) > (3-d)/(3+d). This yields
s*(1+sin(C/2)) > 2 when the shortest side is 1. -/
theorem angular_lower_bound (d y z : Rat) (hd : 0 ≤ d) (hd3 : d < 3)
    (hy : y < 1) (hz : 0 ≤ z) (hg : 0 ≤ G d y)
    (hs : 2*(2+d-y)*z^2 = (1+d)*(1+y)) :
    6 < (3+d)*(1+z) := by
  have hH := H_pos d y hd hd3 hg
  have hF : 0 < 2*(2+d-y) := by grind
  have hL : 0 ≤ (3+d)*z := Rat.mul_nonneg (by grind) hz
  by_cases hn : 6 < (3+d)*(1+z)
  · exact hn
  have hle : (3+d)*z ≤ 3-d := by grind
  have hplus : 0 ≤ 3-d+(3+d)*z := by grind
  have hminus : 0 ≤ 3-d-(3+d)*z := by grind
  have hprod := Rat.mul_nonneg hplus hminus
  have hsquares : 0 ≤ (3-d)^2-(3+d)^2*z^2 := by grind
  have hmult := Rat.mul_nonneg (Rat.le_of_lt hF) hsquares
  have hEq : 2*(2+d-y)*((3-d)^2-(3+d)^2*z^2) = -H d y := by
    unfold H
    grind
  grind

/-- Exact choice of the top similar triangle when the fixed 3-piece perimeter
q exceeds twice the shortest side. r represents rho^k for k>=1. -/
theorem choose_scale (a q r : Rat) (ha : 0 < a) (hq : 2*a < q)
    (hr1 : r < 1) :
    ∃ t : Rat, 0 < t ∧ t < 1 ∧ t*q*(1-r) = 2*a*(1-r*t) := by
  let den := q*(1-r)+2*a*r
  have hp := Rat.mul_pos (show 0 < q-2*a by grind) (show 0 < 1-r by grind)
  have hden : 2*a < den := by dsimp [den]; grind
  have hden0 : 0 < den := by grind
  have hdenne : den ≠ 0 := by grind
  let t := 2*a/den
  have hmul : t*den = 2*a := Rat.div_mul_cancel hdenne
  have ht : 0 < t := (Rat.mul_pos_iff_of_pos_right hden0).mp (by grind)
  have hlt : t < 1 := by
    by_cases hn : t < 1
    · exact hn
    have h1 : 0 ≤ t-1 := by grind
    have h2 := Rat.mul_nonneg h1 (Rat.le_of_lt hden0)
    grind
  refine ⟨t, ht, hlt, ?_⟩
  dsimp [den] at hmul
  grind

/-- Formula for successive parallel strips: L*y - M*x = p. -/
theorem strip_perimeter (a b c x y : Rat) :
    a*(x+y)+(b+c)*(y-x) = (a+b+c)*y-(b+c-a)*x := by grind

/-- Recursion x' = fixed-rho*(fixed-x); the next cut strictly advances
while remaining below the fixed point. -/
theorem strip_advance (f x rho : Rat) (hxf : x < f)
    (hr0 : 0 < rho) (hr1 : rho < 1) :
    x < f-rho*(f-x) ∧ f-rho*(f-x) < f := by
  have h1 := Rat.mul_pos hr0 (show 0 < f-x by grind)
  have h2 := Rat.mul_pos (show 0 < 1-rho by grind) (show 0 < f-x by grind)
  grind

end QuadPerimeters11

#print axioms QuadPerimeters11.endpoint_dot_identity
#print axioms QuadPerimeters11.endpoint_nonacute
#print axioms QuadPerimeters11.positive_certificate_identity
#print axioms QuadPerimeters11.H_pos
#print axioms QuadPerimeters11.angular_lower_bound
#print axioms QuadPerimeters11.choose_scale
#print axioms QuadPerimeters11.strip_perimeter
#print axioms QuadPerimeters11.strip_advance
