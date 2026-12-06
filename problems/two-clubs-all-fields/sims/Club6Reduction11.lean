import Lean
open Lean.Grind

/-! Algebraic certificate for the degree-six head reduction.
The geometric trace-dual, projective-plane, and polynomial UFD steps are
proved in the accompanying manuscript, not assumed as Lean theorems here.
The algebra below works over every field (no characteristic assumption). -/
namespace Club6Reduction11
variable {F : Type} [Field F]

structure M3 (F : Type) where
  m00 : F
  m01 : F
  m02 : F
  m10 : F
  m11 : F
  m12 : F
  m20 : F
  m21 : F
  m22 : F

def det3 (M : M3 F) : F :=
  M.m00 * (M.m11*M.m22-M.m12*M.m21) -
  M.m01 * (M.m10*M.m22-M.m12*M.m20) +
  M.m02 * (M.m10*M.m21-M.m11*M.m20)

-- Cross-product syzygies for the two pencil rows have coefficients
-- (r,s) and (t,u), relative to (-h1,h0,0),(0,-h1,h0).
-- h0=a*g0+b*g1, h1=c*g0+d*g1.
def rawL (a b c d r s t u : F) : M3 F :=
  ⟨-r*c, -t*c, t*a-u*c-s*a,
   -r*d, s*a, u*a,
   r*b-s*d-s*a, s*b, u*b⟩

def canonicalL (a b c d : F) : M3 F :=
  ⟨-c^2, a*c, -a^2-a*d+b*c,
   -c*d, a*d, -a*b,
   -a*d+b*c-d^2, b*d, -b^2⟩

def scale (k : F) (M : M3 F) : M3 F :=
  ⟨k*M.m00,k*M.m01,k*M.m02,k*M.m10,k*M.m11,k*M.m12,
   k*M.m20,k*M.m21,k*M.m22⟩

-- The three cross-coefficient compatibilities are exactly the relations
-- obtained from the shared displacement entries.
theorem traceNonzero (a b c d r s t u : F)
    (hH : a*d-b*c ≠ 0)
    (h1 : (a+d)*r+c*(t-s)=0)
    (h2 : a*s+d*t=0)
    (h3 : (a+d)*u+b*(s-t)=0)
    (hL : det3 (rawL a b c d r s t u) ≠ 0) : a+d ≠ 0 := by
  intro ht
  have hst : s=t := by
    by_cases hne : s=t
    · exact hne
    · have hb : b=0 := by grind
      have hc : c=0 := by grind
      have ha : a=0 := by grind
      grind
  apply hL
  simp [rawL, det3]
  grind

-- Division-free classification. The nonzero trace is the scale denominator;
-- the nonzero (s-t) is the scale numerator. This is valid in char 2 too.
theorem scaledClassification (a b c d r s t u : F)
    (hH : a*d-b*c ≠ 0)
    (h1 : (a+d)*r+c*(t-s)=0)
    (h2 : a*s+d*t=0)
    (h3 : (a+d)*u+b*(s-t)=0)
    (hL : det3 (rawL a b c d r s t u) ≠ 0) :
    a+d ≠ 0 ∧ s-t ≠ 0 ∧
    scale (a+d) (rawL a b c d r s t u) =
      scale (s-t) (canonicalL a b c d) := by
  have ht := traceNonzero a b c d r s t u hH h1 h2 h3 hL
  have hn : s-t ≠ 0 := by
    intro hz
    have hs : s=0 := by grind
    have htz : t=0 := by grind
    have hr : r=0 := by grind
    have hu : u=0 := by grind
    apply hL
    simp [rawL, det3, hs, htz, hr, hu]
    grind
  refine ⟨ht,hn,?_⟩
  simp [scale,rawL,canonicalL]
  grind

theorem canonicalDet (a b c d : F) :
    det3 (canonicalL a b c d) = -(a+d)^2*(a*d-b*c)^2 := by
  simp [det3,canonicalL]
  grind

-- If p represents a plane of quadratic polynomials, these four entries
-- are the commutator on the two-dimensional polynomial shift window.
def comm00 (M : M3 F) (p q r : F) := p*M.m00+q*(M.m01+M.m10)+r*M.m11
def comm01 (M : M3 F) (p q r : F) := p*M.m01+q*(M.m02+M.m11)+r*M.m12
def comm10 (M : M3 F) (p q r : F) := p*M.m10+q*(M.m11+M.m20)+r*M.m21
def comm11 (M : M3 F) (p q r : F) := p*M.m11+q*(M.m12+M.m21)+r*M.m22

theorem commutatorDet (a b c d p q r : F) :
    comm00 (canonicalL a b c d) p q r * comm11 (canonicalL a b c d) p q r -
    comm01 (canonicalL a b c d) p q r * comm10 (canonicalL a b c d) p q r =
      (a*d-b*c)^2*(p*r-q^2) := by
  simp [comm00,comm01,comm10,comm11,canonicalL]
  grind

-- Quadratic-subfield head: scaled symmetric interpolation for two
-- independent E-vectors. The compatibility is x^T v=y^T u.
theorem symmetricInterpolation (x0 x1 y0 y1 u0 u1 v0 v1 : F)
    (hc : x0*v0+x1*v1=y0*u0+y1*u1) :
    let D := x0*y1-x1*y0
    let b00 := u0*y1-v0*x1
    let b01 := v0*x0-u0*y0
    let b11 := v1*x0-u1*y0
    b00*x0+b01*x1=D*u0 ∧ b01*x0+b11*x1=D*u1 ∧
    b00*y0+b01*y1=D*v0 ∧ b01*y0+b11*y1=D*v1 := by
  dsimp
  grind

-- An E-semilinear term with zero quadratic evaluation at e1,e2,
-- (1,1) and (theta,1), theta distinct from its conjugate, must vanish.
theorem semilinearVanishing (m00 m01 m10 m11 theta thetaBar : F)
    (h0 : m00=0) (h1 : m11=0)
    (h2 : m00+m01+m10+m11=0)
    (h3 : theta*m00*thetaBar+theta*m01+m10*thetaBar+m11=0)
    (hθ : theta ≠ thetaBar) : m01=0 ∧ m10=0 := by
  grind

#print axioms traceNonzero
#print axioms scaledClassification
#print axioms canonicalDet
#print axioms commutatorDet
#print axioms symmetricInterpolation
#print axioms semilinearVanishing
end Club6Reduction11
