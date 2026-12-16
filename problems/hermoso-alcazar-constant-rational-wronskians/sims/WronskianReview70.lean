import Std

/- Review A, independent degree-optimal n=3 counterexample.
   Polynomials use ascending integer coefficients; derivative is the
   actual coefficientwise formal derivative, not a free jet variable.
   Rational derivatives are represented by their cleared quotient-rule
   numerators, with denominators Q, Q^2, Q^3. -/
namespace WronskianReview70

abbrev Poly := List Int

def ev : Poly → Rat → Rat
  | [], _ => 0
  | a :: as, x => (a : Rat) + x * ev as x

def diffFrom : Nat → Poly → Poly
  | _, [] => []
  | k, a :: as => (Int.ofNat k * a) :: diffFrom (k+1) as

def diff (p : Poly) : Poly := diffFrom 1 p.tail

def q : Poly := [-1,0,1]
def a : Poly := [2,0,12,0,2]
def b : Poly := [3,-4,18,-4,3]
def c : Poly := [3,0,10,0,3]

def jet1 (p : Poly) (x : Rat) : Rat :=
  ev (diff p) x * ev q x - ev p x * ev (diff q) x

def jet2 (p : Poly) (x : Rat) : Rat :=
  (ev (diff (diff p)) x * ev q x - ev p x * ev (diff (diff q)) x) *
    ev q x - 2 * jet1 p x * ev (diff q) x

def det3 (a b c d e f g h i : Rat) : Rat :=
  a*(e*i-f*h) - b*(d*i-f*g) + c*(d*h-e*g)

def clearedW (x : Rat) : Rat :=
  det3 (ev a x) (ev b x) (ev c x)
    (jet1 a x) (jet1 b x) (jet1 c x)
    (jet2 a x) (jet2 b x) (jet2 c x)

def rationalW (x : Rat) : Rat :=
  let v := ev q x
  det3 (ev a x / v) (ev b x / v) (ev c x / v)
    (jet1 a x / v^2) (jet1 b x / v^2) (jet1 c x / v^2)
    (jet2 a x / v^3) (jet2 b x / v^3) (jet2 c x / v^3)

theorem exact_poles :
  ev q 1 = 0 ∧ ev q (-1) = 0 ∧
  ev (diff q) 1 = 2 ∧ ev (diff q) (-1) = -2 ∧
  ev a 1 = 16 ∧ ev a (-1) = 16 ∧
  ev b 1 = 16 ∧ ev b (-1) = 32 ∧
  ev c 1 = 16 ∧ ev c (-1) = 16 := by
  simp [q,a,b,c,diff,diffFrom,ev]
  grind

theorem cleared_identity (x : Rat) :
    clearedW x = -128 * (ev q x)^6 := by
  simp [clearedW,det3,jet1,jet2,q,a,b,c,diff,diffFrom,ev]
  grind

theorem rational_identity (x : Rat) (h : ev q x ≠ 0) :
    rationalW x = -128 := by
  have hh := cleared_identity x
  unfold clearedW det3 at hh
  unfold rationalW det3
  dsimp only
  grind

#print axioms exact_poles
#print axioms cleared_identity
#print axioms rational_identity

/- Unbalanced sharp-degree example n=3, pole orders 3 and 1.
   The numerator polynomials have degree at most seven. -/
def qU : Poly := [0,0,0,-1,1]
def aU : Poly := [-8,35,-56,35,0,0,0,1]
def bU : Poly := [-8,35,-56,35,0,1]
def cU : Poly := [-8,35,-56,35,0,1,0,1]

def jet1U (p : Poly) (x : Rat) : Rat :=
  ev (diff p) x * ev qU x - ev p x * ev (diff qU) x

def jet2U (p : Poly) (x : Rat) : Rat :=
  (ev (diff (diff p)) x * ev qU x - ev p x * ev (diff (diff qU)) x) *
    ev qU x - 2 * jet1U p x * ev (diff qU) x

def clearedWU (x : Rat) : Rat :=
  det3 (ev aU x) (ev bU x) (ev cU x)
    (jet1U aU x) (jet1U bU x) (jet1U cU x)
    (jet2U aU x) (jet2U bU x) (jet2U cU x)

def rationalWU (x : Rat) : Rat :=
  let v := ev qU x
  det3 (ev aU x / v) (ev bU x / v) (ev cU x / v)
    (jet1U aU x / v^2) (jet1U bU x / v^2) (jet1U cU x / v^2)
    (jet2U aU x / v^3) (jet2U bU x / v^3) (jet2U cU x / v^3)

theorem unbalanced_denominator (x : Rat) : ev qU x = x^3 * (x-1) := by
  simp [qU,ev]
  grind

theorem unbalanced_pole_numerators :
  ev aU 0 = -8 ∧ ev bU 0 = -8 ∧ ev cU 0 = -8 ∧
  ev aU 1 = 7 ∧ ev bU 1 = 7 ∧ ev cU 1 = 8 := by
  simp [aU,bU,cU,ev]
  grind

theorem unbalanced_cleared_identity (x : Rat) :
    clearedWU x = 560 * (ev qU x)^6 := by
  simp [clearedWU,det3,jet1U,jet2U,qU,aU,bU,cU,diff,diffFrom,ev]
  grind

theorem unbalanced_rational_identity (x : Rat) (h : ev qU x ≠ 0) :
    rationalWU x = 560 := by
  have hh := unbalanced_cleared_identity x
  unfold clearedWU det3 at hh
  unfold rationalWU det3
  dsimp only
  grind

#print axioms unbalanced_denominator
#print axioms unbalanced_pole_numerators
#print axioms unbalanced_cleared_identity
#print axioms unbalanced_rational_identity

end WronskianReview70
