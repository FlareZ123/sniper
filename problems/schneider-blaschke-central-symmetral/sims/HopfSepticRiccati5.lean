import Lean
import Std

/-! A coefficient checker for the universal Riccati obstruction in the
conjugate-paired septic residual. All arithmetic is kernel-checked;
real support geometry and the differential inequality integration are
separate in the manuscript. -/
namespace HopfSepticRiccati5
open Lean.Grind
attribute [local instance] Ring.intCast
abbrev Key := Nat × Nat × Nat
abbrev Term := Key × Int
abbrev Poly := List Term

def insertTerm (t : Term) : Poly → Poly
  | [] => [t]
  | u :: us => if t.1 = u.1 then (u.1, t.2 + u.2) :: us else u :: insertTerm t us

def plus (p q : Poly) : Poly := p.foldr insertTerm q

def termMul (t u : Term) : Term :=
  ((t.1.1 + u.1.1, t.1.2.1 + u.1.2.1, t.1.2.2 + u.1.2.2), t.2 * u.2)

def times (p q : Poly) : Poly :=
  p.foldr (fun t acc => plus (q.map (termMul t)) acc) []

def neg (p : Poly) : Poly := p.map (fun t => (t.1, -t.2))

def minus (p q : Poly) : Poly := plus p (neg q)

def cnst (n : Int) : Poly := [((0,0,0),n)]
def X : Poly := [((1,0,0),1)]
def Y : Poly := [((0,1,0),1)]
def Z : Poly := [((0,0,1),1)]

local infixl:65 " +ₚ " => plus
local infixl:65 " -ₚ " => minus
local infixl:70 " *ₚ " => times
local notation "C" => cnst

def evTerm {R : Type} [CommRing R] (x y z : R) (t : Term) : R :=
  IntCast.intCast t.2 * x^t.1.1 * y^t.1.2.1 * z^t.1.2.2

def ev {R : Type} [CommRing R] (x y z : R) : Poly → R
  | [] => 0
  | t::ts => evTerm x y z t + ev x y z ts

section Positivity
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

theorem pow_nonneg (x : R) (hx : 0 ≤ x) (n : Nat) : 0 ≤ x^n := by
  induction n with
  | zero => rw [Semiring.pow_zero]; exact Std.le_of_lt OrderedRing.zero_lt_one
  | succ n ih => rw [Semiring.pow_succ]; exact OrderedRing.mul_nonneg ih hx

def coeffNonneg (p : Poly) : Bool := p.all (fun t => decide (0 ≤ t.2))

theorem ev_nonneg (x y z : R) (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z)
    (p : Poly) (hp : coeffNonneg p = true) : 0 ≤ ev x y z p := by
  induction p with
  | nil => exact Std.le_refl _
  | cons t ts ih =>
    change (decide (0 ≤ t.2) && coeffNonneg ts) = true at hp
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hp
    have hT : 0 ≤ evTerm x y z t := by
      unfold evTerm
      exact OrderedRing.mul_nonneg (OrderedRing.mul_nonneg (OrderedRing.mul_nonneg (OrderedRing.nonneg_intCast_of_nonneg _ hp.1) (pow_nonneg x hx _)) (pow_nonneg y hy _)) (pow_nonneg z hz _)
    have hrest := ih hp.2
    simp only [ev]
    grind
end Positivity

inductive Stage | first | second | third deriving DecidableEq
inductive Region | positive | middle | negative deriving DecidableEq
inductive Endpt | zero | one deriving DecidableEq

def rHom (j : Stage) : Poly × Poly :=
  match j with
  | .first => (C 2 +ₚ C 3 *ₚ X, C 2 +ₚ C 2 *ₚ X)
  | .second => (C 3 +ₚ C 4 *ₚ X, C 2 +ₚ C 2 *ₚ X)
  | .third => (C 2 +ₚ C 3 *ₚ X, C 1 +ₚ X)

def threshold : Stage → Int × Int
  | .first => (3,2)
  | .second => (9,10)
  | .third => (2,5)

def parsHom : Region → Poly × Poly × Poly
  | .positive => (C 4 *ₚ Y, C 4 *ₚ Y +ₚ (C 2 +ₚ Z) *ₚ (C 1 +ₚ Y), C 1 +ₚ Y)
  | .middle => (C (-2), (C 2 +ₚ Z) *ₚ (C 1 +ₚ Y), C 1 +ₚ Y)
  | .negative => (C (-8) -ₚ C 4 *ₚ Y, (C 2 +ₚ Y) *ₚ (C 2 +ₚ Y) +ₚ C 4 *ₚ Z, C 4)

def rawBound (a d s t e : Poly) (p q : Int) (k : Endpt) : Poly :=
  let P := e *ₚ d *ₚ d +ₚ s *ₚ a *ₚ d +ₚ t *ₚ a *ₚ a
  let W := (s *ₚ d +ₚ C 2 *ₚ t *ₚ a) *ₚ (d +ₚ a) -ₚ C 4 *ₚ P
  let K := ((C 2 *ₚ e +ₚ s +ₚ C 2 *ₚ t) *ₚ d *ₚ d +ₚ (C 3 *ₚ s +ₚ C 6 *ₚ t) *ₚ a *ₚ d +ₚ C 6 *ₚ t *ₚ a *ₚ a) *ₚ (d +ₚ a)
  match k with
  | .zero => C (27*q-6*p) *ₚ (d +ₚ a) *ₚ P *ₚ P +ₚ C q *ₚ (K +ₚ C 6 *ₚ a *ₚ P) *ₚ W
  | .one => C q *ₚ (K -ₚ C 6 *ₚ a *ₚ P) *ₚ (C 2 *ₚ (d +ₚ a) *ₚ P +ₚ a *ₚ W) -ₚ C (6*p) *ₚ a *ₚ (d +ₚ a) *ₚ P *ₚ P

def certPoly (j : Stage) (reg : Region) (k : Endpt) : Poly :=
  let (a,d) := rHom j
  let (s,t,e) := parsHom reg
  let (p,q) := threshold j
  rawBound a d s t e p q k

-- Materialize integer coefficient lists at elaboration time. The compiler
-- is only a certificate generator, never a proof oracle: table_identity and
-- coefficient_certificate below independently check the generated lists.
open Lean Meta Elab Tactic in
elab "materializePoly " p:term : tactic => do
  let e ← elabTerm p (some (mkConst ``Poly))
  let value ← unsafe evalExpr Poly (mkConst ``Poly) e
  closeMainGoal `materializePoly (toExpr value)

def certTable (j : Stage) (reg : Region) (k : Endpt) : Poly := by
  cases j <;> cases reg <;> cases k
  · materializePoly (certPoly .first .positive .zero)
  · materializePoly (certPoly .first .positive .one)
  · materializePoly (certPoly .first .middle .zero)
  · materializePoly (certPoly .first .middle .one)
  · materializePoly (certPoly .first .negative .zero)
  · materializePoly (certPoly .first .negative .one)
  · materializePoly (certPoly .second .positive .zero)
  · materializePoly (certPoly .second .positive .one)
  · materializePoly (certPoly .second .middle .zero)
  · materializePoly (certPoly .second .middle .one)
  · materializePoly (certPoly .second .negative .zero)
  · materializePoly (certPoly .second .negative .one)
  · materializePoly (certPoly .third .positive .zero)
  · materializePoly (certPoly .third .positive .one)
  · materializePoly (certPoly .third .middle .zero)
  · materializePoly (certPoly .third .middle .one)
  · materializePoly (certPoly .third .negative .zero)
  · materializePoly (certPoly .third .negative .one)

def scalarBound {R : Type} [CommRing R] (a d s t e : R) (p q : Int) (k : Endpt) : R :=
  let P := e*d*d+s*a*d+t*a*a
  let W := (s*d+2*t*a)*(d+a)-4*P
  let K := ((2*e+s+2*t)*d*d+(3*s+6*t)*a*d+6*t*a*a)*(d+a)
  match k with
  | .zero => ((27*q-6*p : Int) : R)*(d+a)*P*P + (q : R)*(K+6*a*P)*W
  | .one => (q : R)*(K-6*a*P)*(2*(d+a)*P+a*W)-((6*p : Int) : R)*a*(d+a)*P*P

section Scalar
variable {R : Type} [CommRing R]

def rScal (j : Stage) (x : R) : R × R :=
  match j with
  | .first => (2+3*x,2+2*x)
  | .second => (3+4*x,2+2*x)
  | .third => (2+3*x,1+x)

def parsScal (reg : Region) (y z : R) : R × R × R :=
  match reg with
  | .positive => (4*y,4*y+(2+z)*(1+y),1+y)
  | .middle => (-2,(2+z)*(1+y),1+y)
  | .negative => (-8-4*y,(2+y)*(2+y)+4*z,4)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem table_identity (j : Stage) (reg : Region) (k : Endpt) (x y z : R) :
    ev x y z (certTable j reg k) = scalarBound (rScal j x).1 (rScal j x).2
        (parsScal reg y z).1 (parsScal reg y z).2.1 (parsScal reg y z).2.2
        (threshold j).1 (threshold j).2 k := by
  cases j <;> cases reg <;> cases k <;>
    simp only [certTable, ev, evTerm, scalarBound, rScal, parsScal, threshold,
      Semiring.pow_zero, Semiring.mul_one] <;> grind

set_option maxRecDepth 10000 in
theorem coefficient_certificate (j : Stage) (reg : Region) (k : Endpt) :
    coeffNonneg (certTable j reg k) = true := by
  cases j <;> cases reg <;> cases k <;> decide

variable [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

theorem all_homogeneous_bounds (j : Stage) (reg : Region) (k : Endpt) (x y z : R)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z) :
    0 ≤ scalarBound (rScal j x).1 (rScal j x).2
        (parsScal reg y z).1 (parsScal reg y z).2.1 (parsScal reg y z).2.2
        (threshold j).1 (threshold j).2 k := by
  rw [← table_identity]
  exact ev_nonneg x y z hx hy hz _ (coefficient_certificate j reg k)
end Scalar

#print axioms coefficient_certificate
#print axioms all_homogeneous_bounds

end HopfSepticRiccati5
