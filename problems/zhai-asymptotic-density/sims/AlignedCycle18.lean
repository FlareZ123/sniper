import Lean

namespace AlignedCycle18

theorem sqNonneg (x : Rat) : 0 <= x^2 := by
  by_cases h : 0 <= x
  · have hm := Rat.mul_nonneg h h
    grind
  · have hn : 0 <= -x := by grind
    have hm := Rat.mul_nonneg hn hn
    grind

/-- The nonnegative quadratic interpolation remainder used to maximize each
    coordinate of the two-level downset moment over an interval. -/
theorem convexInterpolation (a b c lo hi t : Rat)
    (ha : 0 <= a) (hlt : lo <= t) (hth : t <= hi) :
    (hi-lo)*(a*t^2+b*t+c) <=
      (hi-t)*(a*lo^2+b*lo+c)+(t-lo)*(a*hi^2+b*hi+c) := by
  have h := Rat.mul_nonneg (a := a*(hi-lo)) (b := (t-lo)*(hi-t))
    (Rat.mul_nonneg ha (by grind)) (Rat.mul_nonneg (by grind) (by grind))
  grind

/-- Saturated two-level continuous L-shape: t=A+z, u=A*z.
    Its normalized mean is at most 5/9. -/
theorem saturatedL (t u : Rat) (ht : 0 <= t) (ht1 : t <= 1)
    (hu : 0 <= u) (hu4 : 4*u <= t^2) :
    9*u*(1-t) <= t-t^2+u := by
  by_cases h : 0 <= 8-9*t
  · have hm := Rat.mul_le_mul_of_nonneg_right hu4 h
    have hsq := sqNonneg (3*t-2)
    have hp := Rat.mul_nonneg ht hsq
    grind
  · have hp := Rat.mul_nonneg hu (show 0 <= 9*t-8 by grind)
    have hp2 := Rat.mul_nonneg ht (show 0 <= 1-t by grind)
    grind

/-- Half a discrete step is the exact increase in the mean upon thickening. -/
theorem thickening (M H a : Rat) (_ha : 0 <= a) (haH : a <= H)
    (h : M+a/2 <= 5*(H+a)/9) : M <= 11*H/18 := by grind

/-- D_low and M_high in the aligned, single-extra-cycle regime. -/
theorem alignedFactor (q x : Rat) :
    let D := 1+q*(2*x-x^2)-3*x+2*x^2
    let M := q*(x-x^2/2+x^3/6)+(1-x)/2-x/(6*q)
    q != 0 -> 6*q^2*((2/3-1/(6*q^2))*D-M) =
      (1-x)*(q^3*x^2+(2*q^3-8*q^2-q+2)*x+q^2-1) := by
  dsimp
  intro hq
  grind

/-- Positivity of the factor for q=3. -/
theorem factorThree (x : Rat) : 0 < 27*x^2-19*x+8 := by
  have hs := sqNonneg (54*x-19)
  grind

theorem factorFour (x : Rat) (hx : x <= 1) : 0 < 64*x^2-2*x+15 := by
  have hs := sqNonneg x
  grind

theorem factorLarge (q x : Rat) (hq : 5 <= q) (hx : 0 <= x) :
    0 < q^3*x^2+(2*q^3-8*q^2-q+2)*x+q^2-1 := by
  have hq0 : 0 <= q := by grind
  have hq2 := sqNonneg q
  have hq3 : 0 <= q^3 := by
    have h := Rat.mul_nonneg hq2 hq0
    grind
  have hx2 := sqNonneg x
  have h1 := Rat.mul_nonneg (a := 2*q^2) (b := q-5) (by grind) (by grind)
  have h2 := Rat.mul_nonneg (a := q) (b := 2*q-1) hq0 (by grind)
  have hc : 0 <= 2*q^3-8*q^2-q+2 := by grind
  have hp := Rat.mul_nonneg hc hx
  have hp2 := Rat.mul_nonneg hq3 hx2
  have hqpos := Rat.mul_pos (a := q-1) (b := q+1) (by grind) (by grind)
  grind

/-- Low total cycle cost: q=3 uses H >= 3x. -/
theorem lowThree (H x : Rat) (hx : 0 < x) (hH : 3*x <= H) :
    11*H/18+2*x < (35/54)*(H+3*x) := by grind

/-- For q>=4, use the smaller uniform ratio 21/32. -/
theorem lowLarge (q H x : Rat) (hq : 4 <= q) (hH : 0 < H) (hx : 0 <= x) :
    11*H/18+(q-1)*x < (21/32)*(H+(2*q-3)*x) := by
  have hc : 0 <= (21/32)*(2*q-3)-(q-1) := by grind
  have hp := Rat.mul_nonneg hc hx
  grind

/-- The q=2 branch where the first cycle is active in the unit subcircle. -/
theorem twoActive (H x : Rat) (_hH : 0 <= H) (hx : 0 <= x) :
    11*H/18+x <= (11/18)*(H+2*x) := by grind

/-- For fixed x the q=2 maximum is at the balanced phase phi=x. -/
theorem phaseTwo (x d : Rat) (hx : 0 <= x) (hx1 : x <= 1)
    (hd : 0 <= d) (hd1 : d <= 1/2) :
    let M := 1/2+x-x^2/4
    (M+d^2/4)*(1+x) <= M*(1+x+d) := by
  dsimp
  have hp := Rat.mul_nonneg (a := x) (b := 2-x) hx (by grind)
  have hM : (1+x)/2 <= 1/2+x-x^2/4 := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hM hd
  have h2 := Rat.mul_le_mul_of_nonneg_right hd1 hd
  have h3 := Rat.mul_le_mul_of_nonneg_right h2 (show 0 <= 1+x by grind)
  have h4 := Rat.mul_nonneg (a := d) (b := 1+x) hd (by grind)
  grind

/-- Completion of the square for the algebraic maximum, with s^2=3. -/
theorem twoMaximum (x s : Rat) :
    ((3-s)/2)*(1+x)-(1/2+x-x^2/4) = (x-(s-1))^2/4+(3-s^2)/4 := by grind

/-- Exact rational obstruction to extending the q=2 sharp constant 5/8. -/
theorem obstruction : (5/8 : Rat) < 71/112 ∧ (71/112 : Rat) < 2/3 := by grind

/-- Explicit shortest-distance certificate on Z/2 x Z/16. -/
def cert : List Nat := [0,1,2,3,4,5,6,7,8,9,10,11,12,13,12,13,
  11,12,13,6,7,8,9,10,11,12,13,6,7,8,9,10]
def nxt (v r p : Nat) : Nat := ((v/16+r)%2)*16+(v%16+p)%16
def w (v : Nat) : Nat := cert[v]!
def bellman : Bool := (List.range 32).all fun v =>
  (w (nxt v 0 1) <= w v+1) && (w (nxt v 1 3) <= w v+6) &&
  (w (nxt v 1 11) <= w v+6)
def incoming : Bool := (List.range 32).all fun v =>
  v==0 || (List.range 32).any fun u =>
    ((nxt u 0 1==v) && (w u+1==w v)) ||
    ((nxt u 1 3==v) && (w u+6==w v)) ||
    ((nxt u 1 11==v) && (w u+6==w v))
theorem finiteCertificate : bellman = true ∧ incoming = true ∧
    w 0 = 0 ∧ cert.length = 32 ∧ cert.sum = 268 ∧ cert.foldl max 0 = 13 := by decide

#print axioms sqNonneg
#print axioms convexInterpolation
#print axioms saturatedL
#print axioms thickening
#print axioms alignedFactor
#print axioms factorThree
#print axioms factorFour
#print axioms factorLarge
#print axioms lowThree
#print axioms lowLarge
#print axioms twoActive
#print axioms phaseTwo
#print axioms twoMaximum
#print axioms obstruction
#print axioms finiteCertificate

end AlignedCycle18
