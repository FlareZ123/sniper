import Lean
import Std

/-- The order-only core of the shifted four-witness criterion, using exact
    integer positions and a cut with left+right=length.  The same proof is
    valid in any ordered additive group; no Hilbert-space facts encoded. -/
theorem shiftedOrder (a b c d left right : Int)
    (cut : left ≤ right) (h1 : a < d) (h2 : b < c)
    (hL : right < a ∨ right < b) (hR : c < left ∨ d < left)
    (bad1 : ¬ (a ≤ left ∧ d ≤ left))
    (bad2 : ¬ (b ≤ left ∧ c ≤ left)) : False := by
  rcases hL with ha | hb <;> rcases hR with hc | hd <;> omega

theorem rationalParameterChecks :
    let h : Rat := 487 / 2000
    let H : Rat := 5671 / 20000
    let alpha : Rat := 27 / 125
    let s : Rat := 259 / 500
    let delta := H - h
    0 < h ∧ h < H ∧ 1/2 ≤ s ∧ s ≤ 1 ∧
    1/(4*H)-H+delta/alpha ≥ 1/(4*h)-h ∧
    H+h ≥ 1/2 ∧ H+h-delta*(1-s) ≥ 1/2 ∧
    16*h*h*(1+delta*delta) ≥ (1-4*h*delta)*(1-4*h*delta) ∧
    delta*alpha/2 = 21627/5000000 ∧
    delta*alpha/2 - 6111/4000000 = 55953/20000000 := by grind

theorem reversedDiscriminant (h delta x : Rat) :
    4*(1+delta^2)*((2*h+delta*x)^2-x*(1-x)) =
      (2*(1+delta^2)*x+4*h*delta-1)^2 +
      16*h^2*(1+delta^2)-(1-4*h*delta)^2 := by grind

/-- P1,P2,P3 are the common-denominator polynomials checked by each leaf. -/
theorem weightedClear (w t T U A B C D N M : Rat)
    (hn : N=D*T) (hm : M=D*U) :
    w^2*(N^2-D^2*A)+t^2*(M^2-D^2*B)+w*t*(2*N*M+2*D^2*C) =
      D^2*((w*T+t*U)^2-(w^2*A+t^2*B-2*w*t*C)) := by grind

#print axioms reversedDiscriminant
#print axioms weightedClear
#print axioms shiftedOrder
#print axioms rationalParameterChecks
