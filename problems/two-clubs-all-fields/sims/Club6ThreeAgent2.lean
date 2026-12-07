import Lean
open Lean.Grind

/-! Algebraic certificate for the all-q length-six distance-three covering
radius classification. The theorem statements check the Frobenius/norm
identities, the rank-one obstruction, the exact norm-one substitution, the
binary restriction obstruction, the scattered normal-form change, and the
orbit count arithmetic. Finite-field existence, trace nondegeneracy,
linear algebra of relation spaces and Hasse--Weil are analytic parts of
its companion manuscript; no such statements are inserted as axioms. -/
namespace Club6ThreeAgent2
variable {E : Type} [Field E]

structure CyclicFrob (E : Type) [Field E] where
  s : E → E
  one : s 1 = 1
  zero : s 0 = 0
  add : ∀ a b, s (a+b) = s a+s b
  mul : ∀ a b, s (a*b) = s a*s b
  cycle : ∀ a, s (s (s a)) = a

variable (f : CyclicFrob E)
def norm (a : E) : E := a * f.s a * f.s (f.s a)
def trace (a : E) : E := a + f.s a + f.s (f.s a)

theorem normMul (a b : E) : norm f (a*b)=norm f a*norm f b := by
  simp [norm,f.mul]
  grind only

theorem normFrob (a : E) : norm f (f.s a)=norm f a := by
  simp [norm,f.cycle]
  grind only

theorem traceFrob (a : E) : trace f (f.s a)=trace f a := by
  simp [trace,f.cycle]
  grind only

theorem traceAdd (a b : E) : trace f (a+b)=trace f a+trace f b := by
  simp [trace,f.add]
  grind only

theorem traceShift (a b : E) : trace f (a*f.s (f.s b))=trace f (f.s a*b) := by
  have h := traceFrob f (a*f.s (f.s b))
  rw [f.mul, f.cycle] at h
  exact h.symm

theorem frobInjective {a b : E} (h : f.s a=f.s b) : a=b := by
  have hh := congrArg (fun x => f.s (f.s x)) h
  simpa [f.cycle] using hh

theorem normNonzero (a : E) (ha : a≠0) : norm f a ≠ 0 := by
  have hs : f.s a ≠ 0 := by
    intro h
    apply ha
    apply frobInjective f
    rw [h, f.zero]
  have hss : f.s (f.s a) ≠ 0 := by
    intro h
    apply hs
    apply frobInjective f
    rw [h,f.zero]
  simp [norm]
  grind

-- A nonzero rank-one map x ↦ u Tr(v x) has coefficients
-- (u v, u sigma(v), u sigma²(v)). Vanishing of the E-valued
-- quotient syndrome forces norm(p)=1. This is characteristic-free.
theorem rankOneNormObstruction (u v p : E) (hu : u≠0) (hv : v≠0)
    (hz : u*f.s (f.s v)=f.s p*f.s (u*v)) : norm f p=1 := by
  have h := congrArg (norm f) hz
  simp only [normMul, normFrob] at h
  have hu' := normNonzero f u hu
  have hv' := normNonzero f v hv
  grind

-- Exact coefficient of the scalar multiplication map on x+beta sigma(x),
-- beta^2=s beta-p.  Pairing with the relative-trace dual gives
-- b*x + (a-sigma(a)+s*b)*sigma(x) + sigma(p)*sigma(b)*sigma²(x).
-- This ring identity checks the two coefficients before taking trace.
theorem multiplyGraph (a b s p x xq : E) :
    let c0 := a*x-p*b*xq
    let c1 := b*x+(a+s*b)*xq
    c0=a*x-b*xq*p ∧ c1=a*xq+b*x+b*xq*s := by
  dsimp
  grind only

-- Norm-one inverse parameterization: w_i,h_i are the consecutive
-- conjugates, p^q=h2/h1, t1=sigma(t0).
theorem normOneSyndrome (w0 w1 w2 h1 h2 t0 t1 : E)
    (hw : w0≠0) (hh1 : h1≠0) (hh2 : h2≠0) :
    ((w0*w1/h1)*t0)*(w2/w0) - (h2/h1)*((w1*w2/h2)*t1) =
      (w1*w2/h1)*(t0-t1) := by
  grind

theorem normOneShiftCoefficient (w0 w1 h1 s t c : E)
    (hw : w0≠0) (hh : h1≠0) :
    ((w0*w1/h1)*(t+c))*(w1/w0-s) -
      ((w0*w1/h1)*t)*(w1/w0-s) =
      c*(w1^2/h1-s*w0*w1/h1) := by
  grind

-- Restriction of the split trace quadratic to Z=0, after multiplying
-- by h1: Y²-sXY+pX². If this binary quadratic factors, beta's minimal
-- polynomial has a root. No division by 2 is used.
theorem binaryRestriction (h0 h1 s X Y : E) (hh0 : h0≠0) (hh1 : h1≠0) :
    h1*(X^2/h0+Y^2/h1-s*X*Y/h1) =
      Y^2-s*X*Y+(h1/h0)*X^2 := by grind

theorem binaryNoFactor (p s a b c d : E)
    (hroot : ∀ t : E, t^2-s*t+p ≠ 0)
    (h0 : a*c=p) (h1 : a*d+b*c = -s) (h2 : b*d=1) : False := by
  have hb : b≠0 := by grind
  let t := -a/b
  have ht : a+b*t=0 := by dsimp [t]; grind
  have hprod : (a+b*t)*(c+d*t)=t^2-s*t+p := by grind
  have hz : t^2-s*t+p=0 := by rw [← hprod,ht]; grind only
  exact hroot t hz

-- The three tests (1,0),(0,1),(1,1) suffice over EVERY field,
-- including the binary field, for a homogeneous binary quadratic.
theorem binaryQuadraticThreeTests (a b c : E)
    (h : ∀ x y : E, a*x^2+b*x*y+c*y^2=0) : a=0 ∧ b=0 ∧ c=0 := by
  have h0 := h 1 0
  have h1 := h 0 1
  have h2 := h 1 1
  grind

-- The E-linear coordinate change sending a scattered q-polynomial
-- b x^q + c x^(q²) to a pure Frobenius graph has determinant
-- (N(b)-N(c))/(c^q²*c).
theorem graphNormalFormDet (b0 b1 b2 c0 c1 c2 : E)
    (hc0 : c0≠0) (hc2 : c2≠0) :
    (b0*b2/c2*(b1/c0)-c1)*(c2*c0)=
      b0*b1*b2-c0*c1*c2 := by grind

theorem graphNormalFormNonzero (b0 b1 b2 c0 c1 c2 : E)
    (hc0 : c0≠0) (hc2 : c2≠0) (hn : b0*b1*b2≠c0*c1*c2) :
    b0*b2/c2*(b1/c0)-c1 ≠ 0 := by
  have h := graphNormalFormDet b0 b1 b2 c0 c1 c2 hc0 hc2
  grind

-- Count algebra: total scalar orbits and nontrivial-norm orbits.
theorem totalOrbitArithmetic (q : Int) :
    (q^5-1)*(q^2+1)-(q-1) = (q^3-1)*(q^4+q^2+q) := by grind only

theorem radiusFiveOrbitArithmetic (q g : Int) :
    1+(q-2)*(q^3+1)-((q-1)-g)=(q-2)*q^3+g := by grind only

theorem radiusFourOrbitArithmetic (q g : Int) :
    q^4+q^2+q+1-((q-2)*q^3+g)=2*q^3+q^2+q+1-g := by grind only

#print axioms normMul
#print axioms normFrob
#print axioms traceFrob
#print axioms traceAdd
#print axioms traceShift
#print axioms frobInjective
#print axioms normNonzero
#print axioms rankOneNormObstruction
#print axioms multiplyGraph
#print axioms normOneSyndrome
#print axioms normOneShiftCoefficient
#print axioms binaryRestriction
#print axioms binaryNoFactor
#print axioms binaryQuadraticThreeTests
#print axioms graphNormalFormDet
#print axioms graphNormalFormNonzero
#print axioms totalOrbitArithmetic
#print axioms radiusFiveOrbitArithmetic
#print axioms radiusFourOrbitArithmetic
end Club6ThreeAgent2
