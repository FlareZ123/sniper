import Std
open Lean.Grind
namespace AUCubicEven89
variable {K : Type} [Field K]

-- Work over an arbitrary field of characteristic two; no division in identities.
-- Here a,b,c,d,e,f are the six polar coefficients in lexicographic order.
def pf (a b c d e f : K) := a*f+b*e+c*d

def proj (A B C a b d : K) := C*a^2+A*d^2+B*b^2+a*b*d

def arfNum (A B C D a b c d e f : K) :=
  A*B*f^2+A*C*e^2+A*D*d^2+B*C*c^2+B*D*b^2+C*D*a^2+
  A*d*e*f+B*b*c*f+C*a*c*e+D*a*b*d+b*c*d*e

theorem arf_num_identity (A B C D a b c d e f : K) (h : (1:K)+1=0) :
  A*B*(pf a b c d e f)^2+proj A B C a b d*proj A B D a c e+
    (A*d*e+B*b*c)^2+a*(A*d*e+B*b*c)*pf a b c d e f =
  a^2*arfNum A B C D a b c d e f := by
  unfold pf proj arfNum
  grind

-- The radical of the ternary polar matrix and its conic discriminant.
def ternary (A B C p q r x y z : K) := A*x^2+B*y^2+C*z^2+p*x*y+q*x*z+r*y*z

theorem ternary_radical (A B C p q r : K) (h : (1:K)+1=0) :
  ternary A B C p q r r q p = A*r^2+B*q^2+C*p^2+p*q*r := by
  unfold ternary
  grind

-- Projecting the two complementary vectors orthogonally to the first pair.
theorem polar_projection (a b c d e f : K) (h : (1:K)+1=0) (ha : a ≠ 0) :
  f+d*c/a+e*b/a = pf a b c d e f / a := by
  unfold pf
  grind

-- Generic mixed slope boundary cannot lose both nonzero conjugate terms.
theorem mixed_boundary (beta gamma w1 w2 q1 q2 : K)
    (hb : beta ≠ 0) (hg : gamma ≠ 0) (hw : w1 ≠ 0 ∨ w2 ≠ 0)
    (h1 : beta*w1*q1 = 0) (h2 : gamma*w2*q2 = 0)
    (h3 : beta*w2*q1 + gamma*w1*q2 = 0) : q1=0 ∧ q2=0 := by
  rcases hw with hw|hw
  · have hq1 : q1=0 := by grind
    exact ⟨hq1, by grind⟩
  · have hq2 : q2=0 := by grind
    exact ⟨by grind, hq2⟩

-- In the Q^{-1}=alpha+eta*sigma exception, the leading block of h
-- becomes a binary hyperbolic plane plus r*v^2 after a shear.
theorem inverse_leading_shear (al et ro r X Y v : K)
    (h : (1:K)+1=0) (het : et ≠ 0) :
    let x := X+ro*v
    let y := Y+ro*al/et*v
    al*x^2+et*x*y+ro*v*(al*x+et*y)+r*v^2 =
    al*X^2+et*X*Y+r*v^2 := by
  dsimp
  grind

-- Normalize the leading coefficient of the scalar-Q exceptional residue.
theorem scalar_exception_pf (c0 c1 c2 ro0 ro1 ro2 ta0 ta1 ta2 h0 h1 h2 L b z : K)
    (h0' : c2*ta0+c1*ro0=0)
    (h1' : c0*ta1+c2*ro1=0)
    (h2' : c1*ta2+c0*ro2=0) :
    pf c0 c2 (h0+L*ro0+z*ta2) c1 (h1+b*ro1+L*ta0) (h2+z*ro2+b*ta1) =
    c0*h2+c2*h1+c1*h0 := by
  unfold pf
  grind

-- All choices of the paired indices give the same Artin--Schreier class.
theorem pair_change (a b c d e f : K) (h : (1:K)+1=0) :
    b*c*d*e+a*c*d*f = (c*d)^2+(c*d)*pf a b c d e f := by
  unfold pf; grind

-- Degree-six denominator, genus five if every pole is maximally ramified.
-- q=128+t: (q-11)^2 > 100*q and (q-17)^2 > 64*q.
theorem genus_five_margin (t : Nat) : 100*(128+t) < (117+t)*(117+t) := by
  simp [Nat.add_mul, Nat.mul_add]; omega

theorem genus_four_margin (t : Nat) : 64*(128+t) < (111+t)*(111+t) := by
  simp [Nat.add_mul, Nat.mul_add]; omega

end AUCubicEven89
#print axioms AUCubicEven89.arf_num_identity
#print axioms AUCubicEven89.ternary_radical
#print axioms AUCubicEven89.polar_projection
#print axioms AUCubicEven89.mixed_boundary
#print axioms AUCubicEven89.inverse_leading_shear
#print axioms AUCubicEven89.scalar_exception_pf
#print axioms AUCubicEven89.pair_change
#print axioms AUCubicEven89.genus_five_margin
#print axioms AUCubicEven89.genus_four_margin
