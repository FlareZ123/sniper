import Lean
open Lean.Grind

/-! Exact field algebra for the rank-six full-degree projection theorem.
`TwoKernelRows` is a literal certificate of two independent left-kernel rows
of the four-by-four matrix; the finite-field geometry, character bounds,
and finite census are established separately in the accompanying proof. -/
namespace Club6ProjectionCritic
variable {F : Type} [Field F]

structure Seven (F : Type) where
  h0 : F
  h1 : F
  h2 : F
  h3 : F
  h4 : F
  h5 : F
  h6 : F

def eval (p h : Seven F) : F :=
  p.h0*h.h0+p.h1*h.h1+p.h2*h.h2+p.h3*h.h3+p.h4*h.h4+p.h5*h.h5+p.h6*h.h6

def atMinusOne (p : Seven F) : F := p.h0-p.h1+p.h2-p.h3+p.h4-p.h5+p.h6

def row (a b c d : F) (i : Fin 4) : F :=
  match i.val with | 0 => a | 1 => b | 2 => c | _ => d

def matrix (r0 r1 r2 r3 : Fin 4 → F) (i j : Fin 4) : F :=
  match i.val with | 0 => r0 j | 1 => r1 j | 2 => r2 j | _ => r3 j

def canonical (D : F) (h : Seven F) : Fin 4 → Fin 4 → F :=
  matrix (row h.h0 h.h1 h.h2 h.h3)
    (row (h.h1+1) h.h2 (h.h3+D) h.h4)
    (row (h.h2-1) (h.h3+D) h.h4 h.h5)
    (row (h.h3+2*D+1) (h.h4-D) (h.h5+D^2) h.h6)

def skew (t : F) (h : Seven F) : Fin 4 → Fin 4 → F :=
  matrix (row h.h0 h.h1 h.h2 (h.h3-3*t))
    (row h.h1 h.h2 (h.h3+t) h.h4)
    (row h.h2 (h.h3-t) h.h4 h.h5)
    (row (h.h3+3*t) h.h4 h.h5 h.h6)

def leftZero (x : Fin 4 → F) (A : Fin 4 → Fin 4 → F) : Prop :=
  ∀ j, x 0*A 0 j+x 1*A 1 j+x 2*A 2 j+x 3*A 3 j=0

def independent (x y : Fin 4 → F) : Prop :=
  ∀ a b, (∀ i, a*x i+b*y i=0) → a=0 ∧ b=0

def TwoKernelRows (A : Fin 4 → Fin 4 → F) : Prop :=
  ∃ x y, leftZero x A ∧ leftZero y A ∧ independent x y

-- All fields; the same explicit independent rows apply for each u.
theorem canonicalLine (D u z : F) (hz : D*z=D+1-u) :
    TwoKernelRows (canonical D ⟨z,-1,0,-D,0,-D^2,D^2*(u-1)⟩) := by
  refine ⟨row 0 1 0 0, row (-D) 0 u 1, ?_, ?_, ?_⟩
  · intro j
    have hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by omega
    rcases hj with hj|hj|hj|hj <;> subst j <;> simp [canonical,matrix,row] <;> grind
  · intro j
    have hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by omega
    rcases hj with hj|hj|hj|hj <;> subst j <;> simp [canonical,matrix,row] <;> grind
  · intro a b hab
    have h1 := hab 1
    have h3 := hab 3
    simp [row] at h1 h3
    grind

theorem canonicalLineProjection (D u z : F) (p : Seven F) (hz : D*z=D+1-u) :
    D*eval p ⟨z,-1,0,-D,0,-D^2,D^2*(u-1)⟩ =
    (D^3*p.h6-p.h0)*u + p.h0*(D+1)-D*p.h1-D^2*p.h3-D^3*p.h5-D^3*p.h6 := by
  simp [eval]
  grind

theorem canonicalSurjective (D : F) (p : Seven F) (k : F)
    (hd : D ≠ 0) (hn : D^3*p.h6-p.h0 ≠ 0) :
    ∃ h : Seven F, TwoKernelRows (canonical D h) ∧ eval p h=k := by
  let C := p.h0*(D+1)-D*p.h1-D^2*p.h3-D^3*p.h5-D^3*p.h6
  let u := (D*k-C)/(D^3*p.h6-p.h0)
  let z := (D+1-u)/D
  have hz : D*z=D+1-u := by dsimp [z]; grind
  have hu : (D^3*p.h6-p.h0)*u=D*k-C := by dsimp [u]; grind
  let h : Seven F := ⟨z,-1,0,-D,0,-D^2,D^2*(u-1)⟩
  refine ⟨h, canonicalLine D u z hz, ?_⟩
  have he := canonicalLineProjection D u z p hz
  change D*eval p h = _ at he
  dsimp [C] at hu
  grind

-- Trace-normalized order-three matrix, D=1. The reciprocal variables
-- are supplied with literal multiplicative inverse equations.
theorem orderThreeRows (v w iv iw : F) (hv : v*iv=1) (hw : w*iw=1) :
    TwoKernelRows (canonical 1 ⟨-1-iw+w*iv,iw,-iw,-1+iw,-iw,iw,v-1-iw⟩) := by
  refine ⟨row 0 1 1 0, row v (v-w-1) 0 1, ?_, ?_, ?_⟩
  · intro j
    have hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by omega
    rcases hj with hj|hj|hj|hj <;> subst j <;> simp [canonical,matrix,row] <;> grind
  · intro j
    have hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by omega
    rcases hj with hj|hj|hj|hj <;> subst j <;> simp [canonical,matrix,row] <;> grind
  · intro a b hab
    have h1 := hab 1
    have h3 := hab 3
    simp [row] at h1 h3
    grind

theorem orderThreeProjection (p : Seven F) (v w iv iw : F) :
    eval p ⟨-1-iw+w*iv,iw,-iw,-1+iw,-iw,iw,v-1-iw⟩ =
    p.h6*v+p.h0*w*iv-atMinusOne p*iw-(p.h0+p.h3+p.h6) := by
  simp [eval,atMinusOne]
  grind

-- H=I, skew representative with t=1/2.  Nonzero v arbitrary.
theorem scalarRows (t v iv : F) (ht : 2*t=1) (hv : v*iv=1) :
    TwoKernelRows (skew t ⟨-iv,0,0,-t,0,0,2*v⟩) := by
  refine ⟨row 0 1 0 0,row v 0 0 1,?_,?_,?_⟩
  · intro j
    have hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by omega
    rcases hj with hj|hj|hj|hj <;> subst j <;> simp [skew,matrix,row] <;> grind
  · intro j
    have hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by omega
    rcases hj with hj|hj|hj|hj <;> subst j <;> simp [skew,matrix,row] <;> grind
  · intro a b hab
    have h1 := hab 1
    have h3 := hab 3
    simp [row] at h1 h3
    grind

theorem scalarProjection (p : Seven F) (t v iv : F) :
    eval p ⟨-iv,0,0,-t,0,0,2*v⟩ = 2*p.h6*v-p.h0*iv-t*p.h3 := by
  simp [eval]
  grind

theorem scalarCharThreeRows (t u v : F) (ht : 2*t=1) (hc : (3:F)=0) :
    TwoKernelRows (skew t ⟨0,0,0,0,-u,u^2+v,-u^3⟩) := by
  refine ⟨row 1 0 0 0,row 0 v u 1,?_,?_,?_⟩
  · intro j
    have hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by omega
    rcases hj with hj|hj|hj|hj <;> subst j <;> simp [skew,matrix,row] <;> grind
  · intro j
    have hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by omega
    rcases hj with hj|hj|hj|hj <;> subst j <;> simp [skew,matrix,row] <;> grind
  · intro a b hab
    have h0 := hab 0
    have h3 := hab 3
    simp [row] at h0 h3
    grind

theorem scalarCharThreeSurjective (p : Seven F) (t k : F)
    (ht : 2*t=1) (hc : (3:F)=0) (hp : p.h5 ≠ 0) :
    ∃ h : Seven F, TwoKernelRows (skew t h) ∧ eval p h=k := by
  let v := k/p.h5
  refine ⟨⟨0,0,0,0,-(0:F),(0:F)^2+v,-(0:F)^3⟩, scalarCharThreeRows t 0 v ht hc, ?_⟩
  simp [eval,v]
  grind

-- The skew cubic form is GL(2)-covariant with weight det^3.
def omegaForm (x y : Fin 4 → F) : F :=
  -3*x 0*y 3+x 1*y 2-x 2*y 1+3*x 3*y 0

def shear (s : F) (x : Fin 4 → F) : Fin 4 → F :=
  row (x 0+s*x 1+s^2*x 2+s^3*x 3)
    (x 1+2*s*x 2+3*s^2*x 3) (x 2+3*s*x 3) (x 3)

def scaleBasis (a b : F) (x : Fin 4 → F) : Fin 4 → F :=
  row (a^3*x 0) (a^2*b*x 1) (a*b^2*x 2) (b^3*x 3)

def swapBasis (x : Fin 4 → F) : Fin 4 → F := row (x 3) (x 2) (x 1) (x 0)

theorem omegaShear (s : F) (x y : Fin 4 → F) :
    omegaForm (shear s x) (shear s y)=omegaForm x y := by
  simp [omegaForm,shear,row]
  grind

theorem omegaScale (a b : F) (x y : Fin 4 → F) :
    omegaForm (scaleBasis a b x) (scaleBasis a b y)=(a*b)^3*omegaForm x y := by
  simp [omegaForm,scaleBasis,row]
  grind

theorem omegaSwap (x y : Fin 4 → F) :
    omegaForm (swapBasis x) (swapBasis y) = -omegaForm x y := by
  simp [omegaForm,swapBasis,row]
  grind

-- A square root of the discriminant sextic at b=a+s must obey the
-- first four coefficient equations and the top coefficient equation.
-- The output is the exact nonzero degree-30 obstruction in the proof.
theorem squareObstruction (p0 p1 p2 p3 k r q0 q1 q2 q3 : F)
    (h2 : (2:F) ≠ 0) (hp : p0 ≠ 0) (hrn : r ≠ 0) (hr : r^2=432)
    (h0 : q0=r*p0)
    (h1 : 2*q0*q1=432*p0*p1)
    (h22 : q1^2+2*q0*q2=100*p1^2+192*p0*p2)
    (h3 : 2*q0*q3+2*q1*q2=72*p0*p3+80*k*p0+80*p1*p2)
    (h6 : q3^2=(p3+2*k)^2+32*p0) :
    ((36*p3+40*k)*p0^2-8*p1*p2*p0+2*p1^3)^2 =
      432*p0^4*((p3+2*k)^2+32*p0) := by
  have hq1 : 2*q1=r*p1 := by
    grind
  have hq2 : r*p0*q2=96*p0*p2-4*p1^2 := by
    grind
  have hq3 : r*p0^2*q3=(36*p3+40*k)*p0^2-8*p1*p2*p0+2*p1^3 := by
    grind
  rw [← hq3]
  calc
    (r*p0^2*q3)^2 = r^2*p0^4*q3^2 := by grind only
    _ = _ := by rw [hr,h6]

-- At a simple root the obstruction polynomial is not zero.
theorem obstructionAtRoot (p1 p2 p3 k : F) (h2 : (2:F) ≠ 0) (hp : p1 ≠ 0) :
    ((36*p3+40*k)*0^2-8*p1*p2*0+2*p1^3)^2 ≠
      432*0^4*((p3+2*k)^2+32*0) := by
  intro he
  have hz : (2*p1^3)^2=0 := by
    calc
      (2*p1^3)^2 = ((36*p3+40*k)*0^2-8*p1*p2*0+2*p1^3)^2 := by grind only
      _ = 432*0^4*((p3+2*k)^2+32*0) := he
      _ = 0 := by grind only
  have hi := Field.mul_inv_cancel h2
  have hj := Field.mul_inv_cancel hp
  have hinv : (2*p1^3)*((2:F)⁻¹*(p1⁻¹)^3)=1 := by
    calc
      _ = (2*(2:F)⁻¹)*(p1*p1⁻¹)^3 := by grind only
      _ = 1 := by rw [hi,hj]; grind only
  have hprod : (2*p1^3)^2*((2:F)⁻¹*(p1⁻¹)^3)^2=1 := by
    calc
      _ = ((2*p1^3)*((2:F)⁻¹*(p1⁻¹)^3))^2 := by grind only
      _ = 1 := by rw [hinv]; grind only
  rw [hz] at hprod
  grind only

#print axioms canonicalLine
#print axioms canonicalLineProjection
#print axioms canonicalSurjective
#print axioms orderThreeRows
#print axioms orderThreeProjection
#print axioms scalarRows
#print axioms scalarProjection
#print axioms scalarCharThreeRows
#print axioms scalarCharThreeSurjective
#print axioms omegaShear
#print axioms omegaScale
#print axioms omegaSwap
#print axioms squareObstruction
#print axioms obstructionAtRoot
end Club6ProjectionCritic
