import Std

namespace LiftLoops60

variable {V E : Type}

-- A literal linear incidence relation: two distinct vertices cannot
-- belong to two distinct hyperedges.
def Linear (inc : V → E → Prop) : Prop :=
  ∀ a b e f, a ≠ b → e ≠ f → inc a e → inc b e → inc a f → inc b f → False

-- A two-step nonbacktracking transition e-a-f-b, with source (a,e)
-- and destination (b,f). Each state is a literal incidence.
def Step (inc : V → E → Prop) (u v : V × E) : Prop :=
  u.1 ≠ v.1 ∧ u.2 ≠ v.2 ∧ inc u.1 u.2 ∧ inc u.1 v.2 ∧ inc v.1 v.2

theorem no_one_loop (inc : V → E → Prop) (u : V × E) : ¬ Step inc u u := by
  intro h
  exact h.1 rfl

theorem no_two_loop (inc : V → E → Prop) (lin : Linear inc) (u v : V × E) :
    Step inc u v → Step inc v u → False := by
  intro h g
  exact lin u.1 v.1 u.2 v.2 h.1 h.2.1 h.2.2.1 g.2.2.2.1 h.2.2.2.1 h.2.2.2.2

-- This is the penultimate-step counting condition: once the two distinct
-- connecting vertices are specified, there is at most one connector edge.
theorem unique_connector (inc : V → E → Prop) (lin : Linear inc)
    (a b : V) (e f : E) (hab : a ≠ b)
    (hae : inc a e) (hbe : inc b e) (haf : inc a f) (hbf : inc b f) : e = f := by
  apply Classical.byContradiction
  intro hn
  exact lin a b e f hab hn hae hbe haf hbf

-- Every closed walk's local weights c_e*c_f multiply to one square per edge
-- occurrence. These are the two first nontrivial loop monomials.
theorem triangle_weight (a b c : Rat) :
    (a*b)*(b*c)*(c*a)=a^2*b^2*c^2 := by grind

theorem quadrangle_weight (a b c d : Rat) :
    (a*b)*(b*c)*(c*d)*(d*a)=a^2*b^2*c^2*d^2 := by grind

-- Scalar dimension-two instance of Sylvester's determinant identity,
-- used to pass from the Gaussian determinant to the incidence determinant.
theorem sylvester2 (a b c d e f g h : Rat) :
    (1+a*e+b*g)*(1+c*f+d*h)-(a*f+b*h)*(c*e+d*g) =
      (1+e*a+f*c)*(1+g*b+h*d)-(e*b+f*d)*(g*a+h*c) := by grind

-- Algebra behind R(I+(R^-1-I)PP^T)=I-(R-I)(PP^T-I).
theorem determinant_bridge_scalar (r s : Rat) :
    r+(1-r)*s=1-(r-1)*(s-1) := by grind

end LiftLoops60
#print axioms LiftLoops60.no_one_loop
#print axioms LiftLoops60.no_two_loop
#print axioms LiftLoops60.unique_connector
#print axioms LiftLoops60.triangle_weight
#print axioms LiftLoops60.quadrangle_weight
#print axioms LiftLoops60.sylvester2
#print axioms LiftLoops60.determinant_bridge_scalar
