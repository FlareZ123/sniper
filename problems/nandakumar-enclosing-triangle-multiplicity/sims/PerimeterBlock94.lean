import Std.Tactic

/-! Scalar and counting core of the stronger perimeter multiplicity bound.
The real convex support calculus and cyclic incidence bridge are analytic. -/
namespace PerimeterBlock94
set_option maxHeartbeats 3000000

open Lean.Grind
variable {F : Type} [Field F]

-- The two contact-height ratios cannot pass through an isosceles pair.
theorem contactDifference (u v : F) :
    v*u*u*(1+v*v) - u*v*v*(1+u*u) = u*v*(u-v)*(1-u*v) := by grind

theorem denominatorExpansion (u v : F) :
    (1+u*u)*(1+v*v) = 1+u*u+v*v+(u*v)*(u*v) := by grind

theorem ratioGap (v w : F) : v*(1+w*w)-w*(1+v*v)=(v-w)*(1-v*w) := by grind

theorem productGap (a b c d : F) : a*d-c*b=(a-c)*d-c*(b-d) := by grind

theorem pairProduct (p q d e : F) :
    (q*d)*(p*e)-(4*p)*(4*q) = p*q*(d*e-16) := by grind

-- These ordered rational lemmas have polynomial hypotheses, after clearing
-- strictly positive denominators. They are valid also over the real field by
-- the same ring calculations and ordered-field inequalities.
theorem activeHeightOrder (k l p q a b : Rat) (hkl : l < k)
    (h1 : a+p*k >= b+q*k) (h2 : b+q*l >= a+p*l) : p >= q := by
  apply Classical.byContradiction
  intro hn
  have hp : 0 < (q-p)*(k-l) := Rat.mul_pos (by grind) (by grind)
  grind

theorem sameLargeEndpoint (p q r s : Rat) (hp : p < q)
    (hpr : r <= p) (hqs : q <= s) : r < s := by grind

theorem productIncreases (u U v V : Rat) (hu : 0 < u) (hv : 0 < V)
    (hVV : V < v) (hvprod : v*V < 1)
    (hq : u*v*v*(1+V*V) <= U*V*V*(1+v*v)) : u*v < U*V := by
  have hgap := Rat.mul_pos (show 0 < v-V by grind) (show 0 < 1-v*V by grind)
  have hp : 0 < u*v := Rat.mul_pos hu (by grind)
  have hpos : 0 < V*(1+v*v) := Rat.mul_pos hv (by
    have hs : 0 <= v*v := Rat.mul_nonneg (by grind) (by grind)
    grind)
  have hmul := Rat.mul_pos hp hgap
  apply Classical.byContradiction
  intro hn
  have hmul2 := Rat.mul_nonneg (show 0 <= u*v-U*V by grind) (show 0 <= V*(1+v*v) by grind)
  grind

theorem denominatorIncreases (u U v V : Rat) (hu : 0 < u) (hv : 0 < V)
    (h1 : V < v) (h2 : v <= u) (h3 : u*v < U*V) :
    (1+u*u)*(1+v*v) < (1+U*U)*(1+V*V) := by
  have huU : u < U := by
    have ha := Rat.mul_pos hu (show 0 < v-V by grind)
    apply Classical.byContradiction
    intro hn
    have hb := Rat.mul_nonneg (show 0 <= u-U by grind) (show 0 <= V by grind)
    grind
  have hd : v-V < U-u := by
    apply Classical.byContradiction
    intro hn
    have ha := Rat.mul_nonneg (show 0 <= v-V-(U-u) by grind) (show 0 <= V by grind)
    have hb := Rat.mul_nonneg (show 0 <= u-V by grind) (show 0 <= v-V by grind)
    grind
  have hsq : v*v-V*V < U*U-u*u := by
    have ha := Rat.mul_pos (show 0 < U-u-(v-V) by grind) (show 0 < U+u by grind)
    have hb := Rat.mul_nonneg (show 0 <= U+u-(v+V) by grind) (show 0 <= v-V by grind)
    grind
  have hprod := Rat.mul_pos (show 0 < U*V-u*v by grind) (show 0 < U*V+u*v by
    have ha := Rat.mul_pos hu (show 0 < v by grind)
    grind)
  grind

theorem pairDenominators (p q d e : Rat) (hp : 0 < p) (hq : 0 < q)
    (hd : 0 < d) (he : 0 < e) (h1 : 4*p <= q*d) (h2 : 4*q <= p*e) : 16 <= d*e := by
  have hprod := Rat.mul_nonneg (show 0 <= q*d-4*p by grind) (show 0 <= p*e by exact Rat.mul_nonneg (by grind) (by grind))
  have hprod2 := Rat.mul_nonneg (show 0 <= p*e-4*q by grind) (show 0 <= 4*p by grind)
  have hpq := Rat.mul_pos hp hq
  apply Classical.byContradiction
  intro hn
  have hbad := Rat.mul_pos hpq (show 0 < 16-d*e by grind)
  grind

-- A path component of the shared-edge adjacency graph has exactly t-1 links.
-- Each long edge contributes length(block)-1 links, each link uniquely labeled.
-- Thus E = incidences - (t-1). Interior nodes cannot be one-flush minima.
theorem componentBound (t E I S : Nat) (ht : 0 < t)
    (hS : S <= 2) (hI : 2*t <= I+S) (hE : E+t-1=I) : t <= E+1 := by omega

theorem positiveComponent (t E I S : Nat) (ht : 0 < t)
    (hS : S <= 2) (hI : 2*t <= I+S) (hE : E+t-1=I)
    (hexcess : E < t) (hDistinct : S <= E) : S=2 ∧ E>=2 ∧ t=E+1 := by omega

theorem globalBound (M N used bad : Nat) (hu : used <= N)
    (hcount : M <= used+bad) (hbudget : 2*bad <= used) : M <= N+N/2 := by omega

theorem cycleBound (M E I : Nat) (hI : 2*M<=I) (hE : E+M=I) : M<=E := by omega

#print axioms contactDifference
#print axioms denominatorExpansion
#print axioms ratioGap
#print axioms productGap
#print axioms pairProduct
#print axioms activeHeightOrder
#print axioms sameLargeEndpoint
#print axioms productIncreases
#print axioms denominatorIncreases
#print axioms pairDenominators
#print axioms componentBound
#print axioms positiveComponent
#print axioms globalBound
#print axioms cycleBound
end PerimeterBlock94
