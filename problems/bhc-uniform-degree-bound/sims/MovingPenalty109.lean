import Std

/-! Ordered-field cores of the multiscale penalty and sphere-to-ball bridge.
The Chebyshev/trigonometric kernel and finite-dimensional analytic arguments
are proved in the accompanying manuscript, not formalized here. -/
namespace MovingPenalty109
open Lean.Grind Std
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def geom (r : R) : Nat → R
  | 0 => 0
  | n+1 => 1 + r * geom r n

theorem geom_bound (r : R) (hr : 0 ≤ r) (hr' : r ≤ 3/4) (n : Nat) :
    0 ≤ geom r n ∧ geom r n ≤ 4 := by
  induction n with
  | zero => simp [geom]; grind
  | succ n ih =>
    obtain ⟨hl,hu⟩ := ih
    have h0 := OrderedRing.mul_nonneg hr hl
    have h1 := OrderedRing.mul_nonneg hr (show 0 ≤ 4-geom r n by grind)
    simp [geom]; grind

theorem ratio_bound (r : R) (hr : 0 ≤ r) (he : r^2=1/2) : r ≤ 3/4 := by
  by_cases h : r ≤ 3/4
  · exact h
  · have hpos := OrderedRing.mul_pos (show 0 < r-3/4 by grind) (show 0 < r+3/4 by grind)
    have hmul := OrderedRing.mul_pos (show 0 < 4*r-3 by grind) (show 0 < 4*r+3 by grind)
    have he2 : 2*r^2=1 := by grind
    have hid : (4*r-3)*(4*r+3)=16*r^2-9 := by grind
    grind

theorem window_bound (l r : R) (hl : 0 ≤ l) (hl' : l ≤ 1) (hr : 0 ≤ r) (hr' : r ≤ 1) :
    0 ≤ l*(1-r) ∧ l*(1-r) ≤ 1 := by
  have h0 := OrderedRing.mul_nonneg hl (show 0 ≤ 1-r by grind)
  have h1 := OrderedRing.mul_nonneg hl hr
  grind

theorem window_core (l r e : R) (he : 0 ≤ e) (he' : e ≤ 1/2)
    (hl : 1-e ≤ l) (hr : r ≤ e) : 1/4 ≤ l*(1-r) := by
  have h1 := OrderedRing.mul_nonneg (show 0 ≤ l-1/2 by grind) (show 0 ≤ 1-r by grind)
  grind

theorem gain (b : R) (hb : 1/4 ≤ b) : 2 ≤ 32*b^2 := by
  have h := OrderedRing.mul_nonneg (show 0 ≤ b-1/4 by grind) (show 0 ≤ b+1/4 by grind)
  grind

theorem bounded_penalty (b : R) (hb : 0 ≤ b) (hb' : b ≤ 16) : 32*b^2 ≤ 8192 := by
  have h := OrderedRing.mul_nonneg (show 0 ≤ 16-b by grind) (show 0 ≤ 16+b by grind)
  grind

theorem leakage (b e : R) (hb : 0 ≤ b) (hb' : b ≤ 8*e) (he : 0 ≤ e) :
    32*b^2 ≤ 2048*e^2 := by
  have h := OrderedRing.mul_nonneg (show 0 ≤ 8*e-b by grind) (show 0 ≤ 8*e+b by grind)
  grind

theorem leakage_budget (e m mu : R) (hm : 0 ≤ m) (he : 8192*m*e^2 ≤ mu) :
    m*(2048*e^2) ≤ mu/4 := by grind

theorem near_feasible (h p mu : R) (hh : mu/2 ≤ h) (hp : -(mu/4) ≤ p) :
    mu/4 ≤ h+p := by grind

theorem far_feasible (h p a mu : R) (hh : -1 ≤ h) (hp : -(mu/4) ≤ p)
    (ha : 2 ≤ a) (hm : mu ≤ 1) : mu/4 ≤ h+p+a := by grind

theorem penalty_norm (h p m : R) (hh : h ≤ 1) (hp : p ≤ 8192*m) :
    h+p ≤ 1+8192*m := by grind

theorem penalty_norm_neg (h p m : R) (hh : -1 ≤ h) (hp : -(8192*m) ≤ p) :
    -(1+8192*m) ≤ h+p := by grind

theorem even_odd_square (e o y : R) :
    ((e+y*o)^2+(e-y*o)^2)/2=e^2+y^2*o^2 := by grind

theorem inverse_error (err eta norm H : R) (he : 0 ≤ err) (hn : 0 ≤ norm)
    (hsmall : err ≤ 1/4) (hrel : 4*err*norm ≤ eta)
    (hH : 0 ≤ H) (hine : (1-err)*H ≤ err*norm) : H ≤ eta/2 := by
  have h := OrderedRing.mul_nonneg (show 0 ≤ 1/2-err by grind) hH
  grind

theorem adaptive_gain (h a b beta mu : R) (hh : mu-b ≤ h) (hh2 : -1 ≤ h)
    (ha : 2*beta ≤ a) (hm : mu ≤ 1) (hb0 : 0 ≤ b)
    (hb : b ≤ 1 → b ≤ beta) (hb' : 1 < b → beta=1) : mu ≤ h+a := by
  by_cases hcase : b ≤ 1
  · have hbeta := hb hcase
    grind
  · have hbeta := hb' (show 1 < b by grind)
    grind

theorem weighted_scale (L deltaPow mu : R) (h : L*deltaPow=mu/2) :
    2*L*deltaPow=mu := by grind

theorem weighted_geom (r mu : R) (hr : 0 ≤ r) (hr' : r ≤ 3/4)
    (hm : 0 ≤ mu) (n : Nat) : mu*geom r n ≤ 4*mu := by
  have hu := (geom_bound r hr hr' n).2
  have h := OrderedRing.mul_nonneg hm (show 0 ≤ 4-geom r n by grind)
  grind

theorem scale_dominates_degree (delta L d mu : R) (hd : 0 ≤ d) (hL : d ≤ L)
    (hm : 0 ≤ mu) (hm' : mu ≤ 1) (hdelta : 0 ≤ delta) (hgap : 2*L*delta ≤ mu) :
    4*d^2*delta^2 ≤ mu := by
  have h1 := OrderedRing.mul_nonneg (show 0 ≤ L-d by grind) hdelta
  have h2 : 0 ≤ 2*d*delta := by
    have := OrderedRing.mul_nonneg hd hdelta
    grind
  have h3 : 2*d*delta ≤ mu := by grind
  have h4 := OrderedRing.mul_nonneg (show 0 ≤ mu-2*d*delta by grind)
    (show 0 ≤ mu+2*d*delta by grind)
  have h5 := OrderedRing.mul_nonneg hm (show 0 ≤ 1-mu by grind)
  grind

#print axioms geom_bound
#print axioms ratio_bound
#print axioms window_bound
#print axioms window_core
#print axioms gain
#print axioms bounded_penalty
#print axioms leakage
#print axioms leakage_budget
#print axioms near_feasible
#print axioms far_feasible
#print axioms penalty_norm
#print axioms penalty_norm_neg
#print axioms even_odd_square
#print axioms inverse_error
#print axioms adaptive_gain
#print axioms weighted_scale
#print axioms weighted_geom
#print axioms scale_dominates_degree
end MovingPenalty109
