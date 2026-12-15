import Std

/-! Independent exact rational audit of A119's frozen acute-trisection proof
(blob 72fae51d6c94c5a7e731b12790c58512cbbc1ba5).
These declarations are universal scalar lemmas, not a formalization of
Euclidean geometry, Sperner's lemma, IVT, or scissors congruence. -/
namespace AcuteTrisection142

-- Dot product at R, cleared of the positive denominator 18bc/h.
theorem endpoint_factor (a b c : Rat) :
    (2*(a+b+c)-3*c)*(b^2+c^2-a^2) - 2*b*c*(3*c-(a+b+c)) =
      (a+b-c)*(a+b+c)*(c+2*b-2*a) := by grind

theorem endpoint_positive (a b c : Rat) (ha : 0 < a) (hab : a <= b)
    (hbc : b <= c) (htri : c < a+b) :
    0 < (2*(a+b+c)-3*c)*(b^2+c^2-a^2) - 2*b*c*(3*c-(a+b+c)) := by
  rw [endpoint_factor]
  exact Rat.mul_pos (Rat.mul_pos (by grind) (by grind)) (by grind)

-- Variables x=b-a, y=c-b, z=4a-L. Independent denominator clearing.
def quartic (x y z : Rat) : Rat :=
    32*x^3*y+4*x^3*z+64*x^2*y^2+2*x^2*y*z+24*x^2*z^2+
    40*x*y^3+12*x*y^2*z+3*x*y*z^2+17*x*z^3+
    8*y^4+6*y^3*z-3*y^2*z^2+4*y*z^3+3*z^4

def clearedDot (x y z : Rat) : Rat :=
  let a := 2*x+y+z
  let b := a+x
  let c := b+y
  let L := a+b+c
  let U := c*(4*x+2*y+3*z)
  let V := b*(2*x+y)-a*(L-3*c+3*a)
  let W := a*(L-3*c+3*a)
  let Z := 3*a*(c-a)
  2*b*c*(U*Z-V*W)+(b^2+c^2-a^2)*(V*Z-U*W)

set_option maxHeartbeats 2000000 in
theorem quartic_identity (x y z : Rat) :
    clearedDot x y z = (2*x+y+z)*(8*x+4*y+3*z)*quartic x y z := by
  simp only [clearedDot, quartic]
  grind

theorem tail_squares (y z : Rat) :
    2*(8*y^4-3*y^2*z^2+3*z^4) = 3*(y^2-z^2)^2+13*y^4+3*z^4 := by grind

theorem quartic_positive (x y z : Rat) (hx : 0 <= x) (hy : 0 <= y) (hz : 0 < z) :
    0 < quartic x y z := by
  have hz0 := Rat.le_of_lt hz
  have hx2 := Rat.pow_nonneg (n:=2) hx
  have hx3 := Rat.pow_nonneg (n:=3) hx
  have hy2 := Rat.pow_nonneg (n:=2) hy
  have hy3 := Rat.pow_nonneg (n:=3) hy
  have hy4 := Rat.pow_nonneg (n:=4) hy
  have hz2 := Rat.pow_nonneg (n:=2) hz0
  have hz3 := Rat.pow_nonneg (n:=3) hz0
  have hz4 := Rat.pow_pos (n:=4) hz
  have hs : 0 <= (y^2-z^2)^2 := by
    by_cases h0 : 0 <= y^2-z^2
    · exact Rat.pow_nonneg h0
    · have h1 := Rat.pow_nonneg (n:=2) (show 0 <= -(y^2-z^2) by grind)
      grind
  have ht := tail_squares y z
  have h1 := Rat.mul_nonneg hx3 hy
  have h2 := Rat.mul_nonneg hx3 hz0
  have h3 := Rat.mul_nonneg hx2 hy2
  have h4 := Rat.mul_nonneg (Rat.mul_nonneg hx2 hy) hz0
  have h5 := Rat.mul_nonneg hx2 hz2
  have h6 := Rat.mul_nonneg hx hy3
  have h7 := Rat.mul_nonneg (Rat.mul_nonneg hx hy2) hz0
  have h8 := Rat.mul_nonneg (Rat.mul_nonneg hx hy) hz2
  have h9 := Rat.mul_nonneg hx hz3
  have h10 := Rat.mul_nonneg hy3 hz0
  have h11 := Rat.mul_nonneg hy hz3
  simp only [quartic]
  grind

theorem short_dot_positive (x y z : Rat) (hx : 0 <= x) (hy : 0 <= y) (hz : 0 < z) :
    0 < clearedDot x y z := by
  rw [quartic_identity]
  exact Rat.mul_pos (Rat.mul_pos (by grind) (by grind)) (quartic_positive x y z hx hy hz)

-- Short-perimeter parameter s*=h-a strictly belongs to the admissible interval.
theorem short_parameter (a b c : Rat) (ha : 0 < a) (hab : a <= b)
    (_hbc : b <= c) (hne : a < c) (hshort : a+b+c < 4*a) :
    0 < (a+b+c)/3-a ∧ (a+b+c)/3-a < a ∧
      (a+b+c)/3-a < a+b-(a+b+c)/3 := by grind

-- For any chord length d >= h-2s, the high-perimeter conclusion.
theorem short_perimeter (a h s d rho : Rat) (hs : s < h-a)
    (hd : h-2*s <= d) (hr : d <= 2*rho) : 2*a < h+2*rho := by grind

-- Exact recurrence for k strips, with explicitly proved positivity and bound.
def scales (lam F t : Rat) (j : Nat) : Rat := F-lam^j*(F-t)

theorem scale_start (lam F t : Rat) : scales lam F t 0 = t := by simp [scales]; grind

theorem scale_step (lam F t : Rat) (j : Nat) :
    scales lam F t (j+1) = lam*scales lam F t j + (1-lam)*F := by
  simp only [scales, Rat.pow_succ]
  grind

theorem scale_strict (lam F t : Rat) (hl : 0 < lam) (hl1 : lam < 1)
    (hFt : t < F) (j : Nat) : scales lam F t j < scales lam F t (j+1) := by
  have hp := Rat.pow_pos (n:=j) hl
  have h := Rat.mul_pos (Rat.mul_pos hp (show 0 < F-t by grind)) (show 0 < 1-lam by grind)
  simp only [scales, Rat.pow_succ]
  grind

theorem scale_end (lam F t : Rat) (k : Nat)
    (h : lam^k*t+(1-lam^k)*F=1) : scales lam F t k=1 := by
  simp only [scales]
  grind

theorem strip_perimeter (a L lam F t : Rat) (h : L*(1-lam)=2*a) (j : Nat) :
    L*(scales lam F t (j+1)-lam*scales lam F t j)=2*a*F := by
  rw [scale_step]
  grind

end AcuteTrisection142

#print axioms AcuteTrisection142.endpoint_factor
#print axioms AcuteTrisection142.endpoint_positive
#print axioms AcuteTrisection142.quartic_identity
#print axioms AcuteTrisection142.tail_squares
#print axioms AcuteTrisection142.quartic_positive
#print axioms AcuteTrisection142.short_dot_positive
#print axioms AcuteTrisection142.short_parameter
#print axioms AcuteTrisection142.short_perimeter
#print axioms AcuteTrisection142.scale_start
#print axioms AcuteTrisection142.scale_step
#print axioms AcuteTrisection142.scale_strict
#print axioms AcuteTrisection142.scale_end
#print axioms AcuteTrisection142.strip_perimeter
