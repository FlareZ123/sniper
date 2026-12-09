import Std
open Lean.Grind Std
namespace SmoothPenalty25
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- Polynomial jet identities; analytic differentiation is outside this module.
theorem weightedJet (a s h h1 h2 : R) :
    a * (2 * h * h1 + 2 * h * h1 + 2 * s * (h1*h1 + h*h2)) =
    a * (4*h*h1 + 2*s*h1^2 + 2*s*h*h2) := by grind

theorem composedSecondJet (a s h h1 h2 g1 g2 : R) :
    a * ((4*h*h1 + 2*s*h1^2 + 2*s*h*h2)*g1^2 +
      (h^2 + 2*s*h*h1)*g2) =
    a * (4*h*h1*g1^2 + 2*s*h1^2*g1^2 + 2*s*h*h2*g1^2 +
      h^2*g2 + 2*s*h*h1*g2) := by grind

theorem gain (l a s h w : R) (hl : 0 <= l) (hs : 0 <= s)
    (ha : 0 <= a) (hh : w <= a*h^2) : l*s*w <= l*a*s*h^2 := by
  have hls := OrderedRing.mul_nonneg hl hs
  have hx := OrderedRing.mul_nonneg hls (show 0 <= a*h^2-w by grind)
  grind

theorem nearPositive (h mu loss : R) (hh : 3*mu/4 <= h)
    (hl : -(mu/4) <= loss) : mu/2 <= h + loss := by grind

theorem farPositive (h mu b gain loss : R) (hh : mu-b <= h)
    (hg : 2*b <= gain) (hb : 0 <= b) (hl : -(mu/4) <= loss)
    (hm : 0 <= mu) : mu/2 <= h+gain+loss := by grind

def total : List R -> R
  | [] => 0
  | x :: xs => x + total xs

def budget (e : R) : List R -> R
  | [] => 0
  | _ :: xs => e + budget e xs

theorem finiteLeakage (xs : List R) (e : R)
    (hx : forall x, x ∈ xs -> -e <= x) :
    -(budget e xs) <= total xs := by
  induction xs with
  | nil => simp [total, budget]; grind
  | cons x xs ih =>
    have h := hx x (by simp)
    have ht : forall y, y ∈ xs -> -e <= y := by
      intro y hy
      exact hx y (by simp [hy])
    have hi := ih ht
    simp [total, budget]
    grind

theorem ratioBound (a b u delta : R) (hd : 0 < delta)
    (ha : delta <= a) (hb : delta <= b) (hu : 0 <= u)
    (hab : a <= b+u) (hba : b <= a+u) :
    a*delta <= b*(delta+u) /\ b*delta <= a*(delta+u) := by
  have h1 := OrderedRing.mul_nonneg (show 0 <= b+u-a by grind) (show 0 <= delta by grind)
  have h2 := OrderedRing.mul_nonneg (show 0 <= b-delta by grind) hu
  have h3 := OrderedRing.mul_nonneg (show 0 <= a+u-b by grind) (show 0 <= delta by grind)
  have h4 := OrderedRing.mul_nonneg (show 0 <= a-delta by grind) hu
  grind

theorem quadraticCurvatureBudget (mu d l m : R) (hm : 0 < mu)
    (hd : 0 <= d) (hl : 0 <= l)
    (hbudget : 16*(d^2+l) <= mu*m^2) :
    2*(d^2+l) <= mu*m^2/8 := by grind

theorem inverseBudget (mu x e : R) (hx : 0 <= x)
    (he : e <= 1/2) (hb : (1-e)*x <= mu/16) : x <= mu/8 := by
  have h := OrderedRing.mul_nonneg (show 0 <= 1/2-e by grind) hx
  grind

theorem positiveInverse (q w mu : R) (hq : mu/2 <= q)
    (hw : q-w <= mu/8) : 3*mu/8 <= w := by grind

theorem exactPenalty (h q s c : R) (hh : q = h - s*c^2) :
    h = q + s*c^2 := by grind

theorem reflectSquare (e o y : R) :
    ((e+y*o)^2+(e-y*o)^2)/2=e^2+y^2*o^2 := by grind

#print axioms weightedJet
#print axioms composedSecondJet
#print axioms gain
#print axioms nearPositive
#print axioms farPositive
#print axioms finiteLeakage
#print axioms ratioBound
#print axioms quadraticCurvatureBudget
#print axioms inverseBudget
#print axioms positiveInverse
#print axioms exactPenalty
#print axioms reflectSquare
end SmoothPenalty25
