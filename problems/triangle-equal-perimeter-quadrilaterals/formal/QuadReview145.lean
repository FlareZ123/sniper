import Lean
import Std

namespace QuadReview145

-- The scaled dot product uses the Euclidean Gram matrix for the two
-- unit directions at A; all denominators cleared before checking.
def endpoint (a b c : Rat) : Rat :=
  (2*(a+b+c)-3*c)*(b*b+c*c-a*a) - 2*b*c*(3*c-(a+b+c))

theorem left_endpoint_identity (a b c : Rat) :
    endpoint a b c = (a+b-c)*(a+b+c)*(c+2*b-2*a) := by
  unfold endpoint
  grind

-- Multiply the Q-dot at s=h-a by 18*a*a*b*c, rather than divide by
-- h or the Gram denominator.  A1=3*a*c*(1-s/a), A2=3*b*s etc.
-- Here the four coordinates have common denominator 3*a.
def shortDotNumerator (a b c : Rat) : Rat :=
  let L := a+b+c
  let A1 := c*(6*a-L)
  let A2 := b*(L-3*a)
  let B2 := a*(L+3*a-3*c)
  let C1 := 3*a*(c-a)
  2*b*c*(A1*C1-(A2-B2)*B2) +
    (b*b+c*c-a*a)*((A2-B2)*C1-A1*B2)

def quartic (x y z : Rat) : Rat :=
  32*x^3*y+4*x^3*z+64*x^2*y^2+2*x^2*y*z+24*x^2*z^2+
  40*x*y^3+12*x*y^2*z+3*x*y*z^2+17*x*z^3+
  8*y^4+6*y^3*z-3*y^2*z^2+4*y*z^3+3*z^4

theorem short_dot_identity (x y z : Rat) :
    let a := 2*x+y+z
    let b := a+x
    let c := b+y
    shortDotNumerator a b c = a*(a+b+c)*quartic x y z := by
  dsimp [shortDotNumerator,quartic]
  grind

theorem quartic_sos_identity (x y z : Rat) :
    2*quartic x y z =
      64*x^3*y+8*x^3*z+128*x^2*y^2+4*x^2*y*z+48*x^2*z^2+
      80*x*y^3+24*x*y^2*z+6*x*y*z^2+34*x*z^3+
      3*(y*y-z*z)^2+13*y^4+12*y^3*z+8*y*z^3+3*z^4 := by
  unfold quartic
  grind

-- A second positive decomposition: avoid division by 2, using
-- 8*y^4 - 3*y^2*z^2 + 3*z^4 = 3*(z^2-y^2)^2 + 3*y^2*z^2 + 5*y^4.
theorem quartic_positive_decomp (x y z : Rat) :
    quartic x y z =
      32*x^3*y+4*x^3*z+64*x^2*y^2+2*x^2*y*z+24*x^2*z^2+
      40*x*y^3+12*x*y^2*z+3*x*y*z^2+17*x*z^3+
      3*(z*z-y*y)^2+3*y^2*z^2+5*y^4+6*y^3*z+4*y*z^3 := by
  unfold quartic
  grind

-- Geometric proof uses 0 <= x,y and 0 < z, so positivity follows
-- directly from the sum of nonnegative monomials plus the SOS block.
theorem positive_sos_block (y z : Rat) (hy : 0 <= y) (hz : 0 < z) :
    0 < 3*(y*y-z*z)^2+13*y^4+3*z^4 := by
  have hy2 : 0 <= y*y := Rat.mul_nonneg hy hy
  have hz2 : 0 < z*z := Rat.mul_pos hz hz
  have hy4 : 0 <= (y*y)*(y*y) := Rat.mul_nonneg hy2 hy2
  have hz4 : 0 < (z*z)*(z*z) := Rat.mul_pos hz2 hz2
  have hs : 0 <= (y*y-z*z)*(y*y-z*z) := by
    rcases Rat.le_total (a := 0) (b := y*y-z*z) with hp | hn
    · exact Rat.mul_nonneg hp hp
    · have hneg : 0 <= -(y*y-z*z) := by grind
      have hn2 := Rat.mul_nonneg hneg hneg
      grind
  grind

theorem quartic_pos (x y z : Rat) (hx : 0 <= x) (hy : 0 <= y) (hz : 0 < z) :
    0 < quartic x y z := by
  have hz0 : 0 <= z := Rat.le_of_lt hz
  have hs := positive_sos_block y z hy hz
  have he := quartic_sos_identity x y z
  have h0 : 0 <= 64*x^3*y := (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) <= 64) (Rat.pow_nonneg (n := 3) hx)) hy)
  have h1 : 0 <= 8*x^3*z := (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) <= 8) (Rat.pow_nonneg (n := 3) hx)) hz0)
  have h2 : 0 <= 128*x^2*y^2 := (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) <= 128) (Rat.pow_nonneg (n := 2) hx)) (Rat.pow_nonneg (n := 2) hy))
  have h3 : 0 <= 4*x^2*y*z := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) <= 4) (Rat.pow_nonneg (n := 2) hx)) hy) hz0)
  have h4 : 0 <= 48*x^2*z^2 := (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) <= 48) (Rat.pow_nonneg (n := 2) hx)) (Rat.pow_nonneg (n := 2) hz0))
  have h5 : 0 <= 80*x*y^3 := (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) <= 80) hx) (Rat.pow_nonneg (n := 3) hy))
  have h6 : 0 <= 24*x*y^2*z := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) <= 24) hx) (Rat.pow_nonneg (n := 2) hy)) hz0)
  have h7 : 0 <= 6*x*y*z^2 := (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) <= 6) hx) hy) (Rat.pow_nonneg (n := 2) hz0))
  have h8 : 0 <= 34*x*z^3 := (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) <= 34) hx) (Rat.pow_nonneg (n := 3) hz0))
  have h9 : 0 <= 12*y^3*z := (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) <= 12) (Rat.pow_nonneg (n := 3) hy)) hz0)
  have h10 : 0 <= 8*y*z^3 := (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0 : Rat) <= 8) hy) (Rat.pow_nonneg (n := 3) hz0))
  grind

-- Exact endpoint signs and interior inequalities with the common denominator 3.
theorem endpoint_pos (a b c : Rat) (ha : 0 < a) (hab : a <= b)
    (hbc : b <= c) (htri : c < a+b) : 0 < endpoint a b c := by
  have h1 : 0 < a+b-c := by grind
  have h2 : 0 < a+b+c := by grind
  have h3 : 0 < c+2*b-2*a := by grind
  rw [left_endpoint_identity]
  exact Rat.mul_pos (Rat.mul_pos h1 h2) h3

theorem short_dot_strict (x y z : Rat) (hx : 0 <= x) (hy : 0 <= y) (hz : 0 < z) :
    let a := 2*x+y+z
    let b := a+x
    let c := b+y
    0 < shortDotNumerator a b c := by
  dsimp
  rw [short_dot_identity x y z]
  have ha : 0 < 2*x+y+z := by grind
  have hl : 0 < (2*x+y+z) + (2*x+y+z+x) + (2*x+y+z+x+y) := by grind
  have hp := quartic_pos x y z hx hy hz
  exact Rat.mul_pos (Rat.mul_pos ha hl) hp

theorem short_parameter_bounds (a b c h : Rat) (ha : 0 < a) (hab : a <= b)
    (_hbc : b <= c) (hne : a < c) (hL : 3*h = a+b+c) (hs : a+b+c < 4*a) :
    0 < h-a ∧ h-a < a ∧ h-a < a+b-h ∧ 2*a-h < h := by
  grind

-- If each moving endpoint has moved at most s, the reverse-triangle
-- lower bound h-2s suffices for the q>2a conclusion.
theorem high_perimeter_margin (a h s chord diameter : Rat)
    (hs : s < h-a) (hchord : h-2*s <= chord) (hd : chord <= diameter) :
    2*a < h+diameter := by grind

-- Abstract monotone strip step.  In the geometry 0<lambda<1,
-- kappa>1, and F(r)=lambda*r+(1-lambda)*kappa.
theorem strip_monotone (lam cap r : Rat) (_hl : 0 < lam) (hL : lam < 1)
    (hc : 1 < cap) (hr : r <= 1) :
    r < lam*r+(1-lam)*cap := by
  have h1 : 0 < 1-lam := by grind
  have h2 : 0 < cap-r := by grind
  have h3 : 0 < (1-lam)*(cap-r) := Rat.mul_pos h1 h2
  grind

theorem strip_solution (lam power t cap : Rat) :
    lam*(power*t+(1-power)*cap)+(1-lam)*cap =
    (lam*power)*t+(1-lam*power)*cap := by grind

-- No division: this is exactly the identity obtained from
-- t = 2a/(q(1-w)+2aw), p=tq, cap=p/(2a), w=lambda^k.
theorem strip_end (a q w t p : Rat)
    (ht : t*(q*(1-w)+2*a*w) = 2*a) (hp : p=t*q) :
    2*a*w*t + p*(1-w) = 2*a := by grind

theorem strip_denom_bound (a q w : Rat) (_ha : 0 < a) (hq : 2*a < q)
    (_hw : 0 <= w) (hW : w < 1) :
    2*a < q*(1-w)+2*a*w := by
  have h1 : 0 < q-2*a := by grind
  have h2 : 0 < 1-w := by grind
  have h3 : 0 < (q-2*a)*(1-w) := Rat.mul_pos h1 h2
  grind

#print axioms left_endpoint_identity
#print axioms short_dot_identity
#print axioms quartic_sos_identity
#print axioms quartic_positive_decomp
#print axioms positive_sos_block
#print axioms quartic_pos
#print axioms endpoint_pos
#print axioms short_dot_strict
#print axioms short_parameter_bounds
#print axioms high_perimeter_margin
#print axioms strip_monotone
#print axioms strip_solution
#print axioms strip_end
#print axioms strip_denom_bound
end QuadReview145
