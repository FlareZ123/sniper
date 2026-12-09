import Lean
open Lean.Grind
set_option maxHeartbeats 6000000

/-! A universal seven-point span certificate for the canonical Thas--Kantor graph.
This file does not use a field, finite-field axioms, characteristic assumptions,
or the classification theorem. The span equations hold in any commutative ring.
For fields, they show that the containing hyperplane is unique.
-/
namespace KantorSpan65

variable {K : Type} [CommRing K]

structure Oct (K : Type) where
  s : K
  x : K
  y : K
  z : K
  X : K
  Y : K
  Z : K
  t : K

def eval (c p : Oct K) : K :=
  c.s*p.s+c.x*p.x+c.y*p.y+c.z*p.z+c.X*p.X+c.Y*p.Y+c.Z*p.Z+c.t*p.t

def pt (mu nu x y z : K) : Oct K :=
  let X := -nu*x^3+x*y^2+y*z
  let Y := -mu*y^3+x^2*y-x*z
  ⟨1,x,y,z,X,Y,z,-(x*X+y*Y+z*z)⟩

def inf : Oct K := ⟨0,0,0,0,0,0,0,1⟩

def zero : Oct K := ⟨0,0,0,0,0,0,0,0⟩

def add (p q : Oct K) : Oct K :=
  ⟨p.s+q.s,p.x+q.x,p.y+q.y,p.z+q.z,p.X+q.X,p.Y+q.Y,p.Z+q.Z,p.t+q.t⟩

def smul (a : K) (p : Oct K) : Oct K :=
  ⟨a*p.s,a*p.x,a*p.y,a*p.z,a*p.X,a*p.Y,a*p.Z,a*p.t⟩

omit [CommRing K] in
theorem oct_ext {p q : Oct K}
    (hs : p.s=q.s) (hx : p.x=q.x) (hy : p.y=q.y) (hz : p.z=q.z)
    (hX : p.X=q.X) (hY : p.Y=q.Y) (hZ : p.Z=q.Z) (ht : p.t=q.t) : p=q := by
  cases p; cases q; simp_all

/-- The canonical graph and infinity lie on Z-z=0. -/
theorem canonical_hyperplane (mu nu x y z : K) :
    (pt mu nu x y z).Z = (pt mu nu x y z).z ∧ (inf : Oct K).Z=(inf : Oct K).z := by
  constructor <;> rfl

/-- Seven sampled points determine every annihilating linear form exactly. -/
theorem seven_point_annihilator (mu nu : K) (c : Oct K)
    (hI : eval c inf=0)
    (h0 : eval c (pt mu nu 0 0 0)=0)
    (h1 : eval c (pt mu nu 1 0 0)=0)
    (h2 : eval c (pt mu nu 0 1 0)=0)
    (h3 : eval c (pt mu nu 0 0 1)=0)
    (h13 : eval c (pt mu nu 1 0 1)=0)
    (h23 : eval c (pt mu nu 0 1 1)=0) :
    c.s=0 ∧ c.x=0 ∧ c.y=0 ∧ c.X=0 ∧ c.Y=0 ∧ c.t=0 ∧ c.z = -c.Z := by
  cases c
  simp only [eval,pt,inf] at *
  grind

/-- The sample equations yield the exact linear functional on arbitrary points. -/
theorem unique_hyperplane_functional (mu nu : K) (c p : Oct K)
    (hI : eval c inf=0)
    (h0 : eval c (pt mu nu 0 0 0)=0)
    (h1 : eval c (pt mu nu 1 0 0)=0)
    (h2 : eval c (pt mu nu 0 1 0)=0)
    (h3 : eval c (pt mu nu 0 0 1)=0)
    (h13 : eval c (pt mu nu 1 0 1)=0)
    (h23 : eval c (pt mu nu 0 1 1)=0) :
    eval c p=c.Z*(p.Z-p.z) := by
  have hh := seven_point_annihilator mu nu c hI h0 h1 h2 h3 h13 h23
  unfold eval
  grind

/-- Exact, division-free coordinates of every point in the containing hyperplane.
The order is infinity, zero, e1, e2, e3, e1+e3, e2+e3. -/
def reconstruct (mu nu : K) (p : Oct K) : Oct K :=
  add (smul (p.t-nu*p.x-mu*p.y+p.z) inf) <|
  add (smul (p.s-p.x-p.y-p.z+nu*p.x-mu*p.y+p.X-p.Y) (pt mu nu 0 0 0)) <|
  add (smul (p.x+mu*p.y+p.Y) (pt mu nu 1 0 0)) <|
  add (smul (p.y-nu*p.x-p.X) (pt mu nu 0 1 0)) <|
  add (smul (p.z-nu*p.x+mu*p.y-p.X+p.Y) (pt mu nu 0 0 1)) <|
  add (smul (-mu*p.y-p.Y) (pt mu nu 1 0 1))
      (smul (nu*p.x+p.X) (pt mu nu 0 1 1))

theorem seven_point_reconstruction (mu nu : K) (p : Oct K) (h : p.Z=p.z) :
    reconstruct mu nu p=p := by
  apply oct_ext <;> simp only [reconstruct,add,smul,pt,inf] <;> grind

/-- The ambient quadratic form in the source coordinates. -/
def quad (p : Oct K) : K := p.s*p.t+p.x*p.X+p.y*p.Y+p.z*p.Z

def polar (p q : Oct K) : K :=
  p.s*q.t+p.t*q.s+p.x*q.X+p.X*q.x+p.y*q.Y+p.Y*q.y+p.z*q.Z+p.Z*q.z

/-- The normal vector is nonsingular over every nontrivial field, since Q(n)=-1. -/
def normal : Oct K := ⟨0,0,0,1,0,0,-1,0⟩

theorem normal_polar (p : Oct K) : polar normal p = p.Z-p.z := by
  unfold polar normal
  grind

theorem normal_quadratic : quad (normal : Oct K) = -1 := by
  unfold quad normal
  grind

/-- On the unique containing hyperplane, Q is the seven-variable parabolic form. -/
theorem parabolic_restriction (p : Oct K) (h : p.Z=p.z) :
    quad p=p.s*p.t+p.x*p.X+p.y*p.Y+p.z^2 := by
  unfold quad
  grind

/-- Nondegeneracy of the parabolic section in characteristic three.
All test vectors are explicit; no ambient geometric theorem is assumed. -/
theorem parabolic_polar_nondegenerate [IsCharP K 3] (p : Oct K)
    (hp : p.Z=p.z)
    (h : ∀ q : Oct K, q.Z=q.z → polar p q=0) : p=zero := by
  have hs := h ⟨0,0,0,0,0,0,0,1⟩ rfl
  have ht := h ⟨1,0,0,0,0,0,0,0⟩ rfl
  have hx := h ⟨0,0,0,0,1,0,0,0⟩ rfl
  have hX := h ⟨0,1,0,0,0,0,0,0⟩ rfl
  have hy := h ⟨0,0,0,0,0,1,0,0⟩ rfl
  have hY := h ⟨0,0,1,0,0,0,0,0⟩ rfl
  have hz := h ⟨0,0,0,1,0,0,1,0⟩ rfl
  apply oct_ext <;> simp only [zero,polar] at * <;> grind

/-- The nontrivial pointwise stabilizer of the section is a coordinate swap. -/
def reflect (p : Oct K) : Oct K := ⟨p.s,p.x,p.y,p.Z,p.X,p.Y,p.z,p.t⟩

omit [CommRing K] in
theorem reflection_involution (p : Oct K) : reflect (reflect p)=p := by
  cases p
  rfl

theorem reflection_isometry (p : Oct K) : quad (reflect p)=quad p := by
  unfold quad reflect
  grind

omit [CommRing K] in
theorem reflection_fixed_iff (p : Oct K) : reflect p=p ↔ p.Z=p.z := by
  constructor
  · intro h
    have hh := congrArg Oct.z h
    exact hh
  · intro h
    apply oct_ext <;> simp only [reflect] <;> grind

theorem canonical_point_fixed (mu nu x y z : K) :
    reflect (pt mu nu x y z)=pt mu nu x y z := by
  apply (reflection_fixed_iff _).mpr
  rfl

#print axioms canonical_hyperplane
#print axioms seven_point_annihilator
#print axioms unique_hyperplane_functional
#print axioms seven_point_reconstruction
#print axioms normal_polar
#print axioms normal_quadratic
#print axioms parabolic_restriction
#print axioms parabolic_polar_nondegenerate
#print axioms reflection_involution
#print axioms reflection_isometry
#print axioms reflection_fixed_iff
#print axioms canonical_point_fixed

end KantorSpan65
