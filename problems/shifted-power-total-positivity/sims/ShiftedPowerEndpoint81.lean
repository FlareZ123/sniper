import Std
import Lean

/-! Independent algebra checks for the endpoint review. These are exact scalar
    identities and coefficient calculations, not a formalization of complex
    analysis, total positivity, or the real asymptotic estimates. -/
namespace ShiftedPowerEndpoint81

/-- The ring Z[s]/(s^2-2), represented by coefficient pairs. -/
structure Q2 where
  a : Int
  b : Int
  deriving DecidableEq, Repr

def qadd (x y : Q2) : Q2 := ⟨x.a+y.a, x.b+y.b⟩
def qsub (x y : Q2) : Q2 := ⟨x.a-y.a, x.b-y.b⟩
def qmul (x y : Q2) : Q2 := ⟨x.a*y.a+2*x.b*y.b, x.a*y.b+x.b*y.a⟩
def qpow (x : Q2) : Nat → Q2
  | 0 => ⟨1,0⟩
  | n+1 => qmul (qpow x n) x

def m (k : Nat) : Q2 := qmul ⟨1, Int.ofNat k - 1⟩ (qpow ⟨-1,1⟩ (k-1))

-- m_k(c*)=(1+(k-1)s)(s-1)^(k-1), with s=positive sqrt(2).
theorem endpoint_coefficients :
    m 2 = ⟨1,0⟩ ∧ m 3 = ⟨-5,4⟩ ∧ m 4 = ⟨23,-16⟩ ∧
    m 5 = ⟨-79,56⟩ := by decide

theorem scale_differences :
    qsub (qpow (m 3) 2) (m 4) = ⟨34,-24⟩ ∧
    qsub (m 4) (qpow (m 3) 3) = ⟨628,-444⟩ ∧
    qsub (m 4) (m 5) = ⟨102,-72⟩ := by decide

/-- Integer square comparisons establish the signs after evaluating at
    the positive square root of 2. The real square-root bridge is analytic. -/
theorem scale_signs :
    34^2 > (2:Nat)*24^2 ∧ 628^2 > (2:Nat)*444^2 ∧
    102^2 > (2:Nat)*72^2 ∧ 23^2 > (2:Nat)*16^2 ∧
    2*4^2 > (5:Nat)^2 ∧ 6^2 > (2:Nat)*4^2 := by decide

-- At c*=(2-s)/2, the denominators of the log derivatives are
-- (2-s)s(k-1 times 2 + s)/8. These cross-products check b' and d'.
theorem log_derivatives :
    qmul ⟨0,4⟩ (qmul (qmul ⟨2,-1⟩ ⟨0,1⟩) ⟨2,1⟩) = ⟨16,0⟩ ∧
    qmul ⟨24,36⟩ (qmul (qmul ⟨2,-1⟩ ⟨0,1⟩) ⟨4,1⟩) = ⟨336,0⟩ := by decide

-- B_limit=(48+58s)/7 and E_limit=-2s; cross-multiplied identities.
theorem correction_constants :
    qmul (qpow ⟨0,4⟩ 2) ⟨48,58⟩ =
      qsub (qmul ⟨64,0⟩ ⟨24,36⟩) (qmul ⟨112,0⟩ ⟨0,4⟩) ∧
    qmul ⟨0,4⟩ ⟨0,-2⟩ = ⟨-16,0⟩ := by decide

/-- Eliminating the quadratic coefficient from the zero and derivative
    equations, universally over integer inputs as a polynomial identity. -/
theorem eliminate_quadratic (w b d e : Int) :
    2*(1-w+b*w^2-d*w^3+e*w^4) -
      w*(-1+2*b*w-3*d*w^2+4*e*w^3) = 2-w+d*w^3-2*e*w^4 := by grind

/-- Truncated two-parameter jet: coefficients of 1, D, D^2, E.
    D^3, D*E and E^2 are discarded (all o(E) in the asymptotic regime). -/
structure Jet where
  c0 : Int
  c1 : Int
  c2 : Int
  ce : Int
  deriving DecidableEq, Repr

def jadd (x y : Jet) : Jet := ⟨x.c0+y.c0,x.c1+y.c1,x.c2+y.c2,x.ce+y.ce⟩
def jneg (x : Jet) : Jet := ⟨-x.c0,-x.c1,-x.c2,-x.ce⟩
def jsub (x y : Jet) : Jet := jadd x (jneg y)
def jmul (x y : Jet) : Jet :=
  ⟨x.c0*y.c0,x.c0*y.c1+x.c1*y.c0,
    x.c0*y.c2+x.c1*y.c1+x.c2*y.c0,x.c0*y.ce+x.ce*y.c0⟩
def jc (a : Int) : Jet := ⟨a,0,0,0⟩
def jd : Jet := ⟨0,1,0,0⟩
def je : Jet := ⟨0,0,0,1⟩
def jp (x : Jet) : Nat → Jet
  | 0 => jc 1
  | n+1 => jmul (jp x n) x

def wjet : Jet := ⟨2,8,96,-32⟩
-- bjet represents four times B, so the two residuals are scaled by four.
def bjet : Jet := ⟨1,8,16,-16⟩
def fjet (w b : Jet) : Jet :=
  jadd (jsub (jadd (jsub (jc 4) (jmul (jc 4) w)) (jmul b (jp w 2))) (jmul (jc 4) (jmul jd (jp w 3)))) (jmul (jc 4) (jmul je (jp w 4)))
def dfjet (w b : Jet) : Jet :=
  jadd (jsub (jadd (jc (-4)) (jmul (jc 2) (jmul b w))) (jmul (jc 12) (jmul jd (jp w 2)))) (jmul (jc 16) (jmul je (jp w 3)))

theorem double_root_jet : fjet wjet bjet = jc 0 ∧ dfjet wjet bjet = jc 0 := by decide

/-- These equations are the coefficients of D, D^2, E in the two
    truncated double-root equations, after clearing denominators. -/
theorem jet_coefficients_unique (a b c u v z : Rat)
    (h1 : 4*u-8 = 0) (h2 : a+8*u-24 = 0)
    (h3 : a*a+16*u*a+16*v-48*a = 0)
    (h4 : b+4*u*a+8*v-24*a = 0)
    (h5 : 4*z+16 = 0) (h6 : c+8*z+64 = 0) :
    a=8 ∧ b=96 ∧ c=(-32) ∧ u=2 ∧ v=4 ∧ z=(-4) := by grind

#print axioms endpoint_coefficients
#print axioms scale_differences
#print axioms scale_signs
#print axioms log_derivatives
#print axioms correction_constants
#print axioms eliminate_quadratic
#print axioms double_root_jet
#print axioms jet_coefficients_unique
end ShiftedPowerEndpoint81
