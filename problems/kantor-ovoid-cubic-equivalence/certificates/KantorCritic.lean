import Lean

/-! Core-Lean universal proof of the five-parameter characteristic-two Kantor
    equivalence (Bartoli--Durante--Grimaldi--Timpanella, Problem 5.6).
    Coordinates (s,u,v,t) reorder the printed f1,f2,f3 as v=(f3,f2,f1).
    No finite enumeration, no mathlib, no new axioms. -/
namespace KantorCritic
open Lean.Grind

@[ext] structure V3 (K : Type) where
  x : K
  y : K
  z : K

@[ext] structure V8 (K : Type) where
  s : K
  u : V3 K
  v : V3 K
  t : K

variable {K : Type} [CommRing K] [IsCharP K 2]

def zeroV : V3 K := ⟨0,0,0⟩
def plus (u v : V3 K) : V3 K := ⟨u.x+v.x,u.y+v.y,u.z+v.z⟩
def scale (s : K) (u : V3 K) : V3 K := ⟨s*u.x,s*u.y,s*u.z⟩
def dot (u v : V3 K) : K := u.x*v.x+u.y*v.y+u.z*v.z

def plus8 (P R : V8 K) : V8 K := ⟨P.s+R.s,plus P.u R.u,plus P.v R.v,P.t+R.t⟩
def scale8 (r : K) (P : V8 K) : V8 K := ⟨r*P.s,scale r P.u,scale r P.v,r*P.t⟩
def Q (P : V8 K) : K := P.s*P.t+dot P.u P.v

def F (u : V3 K) : V3 K :=
  ⟨u.x+u.y^2+u.z^2+u.y*u.z,
   u.y^3+u.z^3+u.x*u.z,
   u.z^3+u.y^2*u.z+u.y*u.z^2+u.x*u.y⟩

def G (C D a b c : K) (u : V3 K) : V3 K :=
  ⟨u.x+u.y^2+u.z^2+u.y*u.z+c*u.y+a*u.z,
   u.y^3+u.z^3+C*u.y^2+(C+D)*u.z^2+u.x*u.z+c*u.x+C^2*u.y+b*u.z,
   u.z^3+u.y^2*u.z+u.y*u.z^2+(C+D)*u.y^2+D*u.z^2+u.x*u.y+a*u.x+b*u.y+D^2*u.z⟩

def H (C D : K) : V3 K := ⟨0,C,C+D⟩
def M (A B E : K) (u : V3 K) : V3 K := ⟨A*u.y+B*u.z,A*u.x+E*u.z,B*u.x+E*u.y⟩

theorem parameterIdentity (C D a b c : K) (u : V3 K) :
  G C D a b c u = plus (plus (F (plus u (H C D))) (F (H C D)))
    (M (c+C+D) (a+C) (b+C^2+D^2) u) := by
  ext <;> simp only [G, plus, F, H, M] <;> grind

def translate (h k : V3 K) (P : V8 K) : V8 K :=
  ⟨P.s,plus P.u (scale P.s h),plus P.v (scale P.s k),
    P.t+dot h P.v+dot k P.u+P.s*dot h k⟩

def shear (A B E : K) (P : V8 K) : V8 K := ⟨P.s,P.u,plus P.v (M A B E P.u),P.t⟩

theorem translate_linear_add (h k : V3 K) (P R : V8 K) :
  translate h k (plus8 P R) = plus8 (translate h k P) (translate h k R) := by
  ext <;> simp only [translate,plus8,plus,scale,dot] <;> grind

theorem translate_linear_scale (h k : V3 K) (r : K) (P : V8 K) :
  translate h k (scale8 r P) = scale8 r (translate h k P) := by
  ext <;> simp only [translate,scale8,plus,scale,dot] <;> grind

theorem translate_involutive (h k : V3 K) (P : V8 K) :
  translate h k (translate h k P) = P := by
  ext <;> simp only [translate,plus,scale,dot] <;> grind

theorem translate_Q (h k : V3 K) (P : V8 K) : Q (translate h k P) = Q P := by
  simp only [Q,translate,plus,scale,dot]
  grind

theorem shear_linear_add (A B E : K) (P R : V8 K) :
  shear A B E (plus8 P R) = plus8 (shear A B E P) (shear A B E R) := by
  ext <;> simp only [shear,plus8,plus,M] <;> grind

theorem shear_linear_scale (A B E r : K) (P : V8 K) :
  shear A B E (scale8 r P) = scale8 r (shear A B E P) := by
  ext <;> simp only [shear,scale8,scale,plus,M] <;> grind

theorem shear_involutive (A B E : K) (P : V8 K) : shear A B E (shear A B E P) = P := by
  ext <;> simp only [shear,plus,M] <;> grind

theorem shear_Q (A B E : K) (P : V8 K) : Q (shear A B E P) = Q P := by
  simp only [Q,shear,plus,M,dot]
  grind

def atInfinity : V8 K := ⟨0,zeroV,zeroV,1⟩
def graphPoint (f : V3 K → V3 K) (u : V3 K) : V8 K := ⟨1,u,f u,-dot u (f u)⟩
def rep (f : V3 K → V3 K) (P : V8 K) : Prop := P = atInfinity ∨ ∃ u, P = graphPoint f u
-- The nonzero scalar multiples of the printed normalized representatives.
def cone (f : V3 K → V3 K) (P : V8 K) : Prop := ∃ r : K, r ≠ 0 ∧ ∃ R, rep f R ∧ P = scale8 r R

theorem graphPoint_Q (f : V3 K → V3 K) (u : V3 K) : Q (graphPoint f u) = 0 := by
  simp only [Q,graphPoint]; grind

def equivMap (C D a b c : K) (P : V8 K) : V8 K :=
  shear (c+C+D) (a+C) (b+C^2+D^2) (translate (H C D) (F (H C D)) P)

def invMap (C D a b c : K) (P : V8 K) : V8 K :=
  translate (H C D) (F (H C D)) (shear (c+C+D) (a+C) (b+C^2+D^2) P)

theorem equiv_linear_add (C D a b c : K) (P R : V8 K) :
  equivMap C D a b c (plus8 P R) = plus8 (equivMap C D a b c P) (equivMap C D a b c R) := by
  simp only [equivMap,translate_linear_add,shear_linear_add]

theorem equiv_linear_scale (C D a b c r : K) (P : V8 K) :
  equivMap C D a b c (scale8 r P) = scale8 r (equivMap C D a b c P) := by
  simp only [equivMap,translate_linear_scale,shear_linear_scale]

theorem equiv_left_inverse (C D a b c : K) (P : V8 K) : invMap C D a b c (equivMap C D a b c P) = P := by
  simp only [invMap,equivMap,shear_involutive,translate_involutive]

theorem equiv_right_inverse (C D a b c : K) (P : V8 K) : equivMap C D a b c (invMap C D a b c P) = P := by
  simp only [invMap,equivMap,translate_involutive,shear_involutive]

theorem equiv_Q (C D a b c : K) (P : V8 K) : Q (equivMap C D a b c P) = Q P := by
  simp only [equivMap,shear_Q,translate_Q]

theorem equiv_infty (C D a b c : K) : equivMap C D a b c atInfinity = atInfinity := by
  ext <;> simp only [equivMap,shear,translate,atInfinity,zeroV,plus,scale,M,dot] <;> grind

theorem plus_cancel (u h : V3 K) : plus (plus u h) h = u := by
  ext <;> simp only [plus] <;> grind

theorem equiv_graphPoint (C D a b c : K) (u : V3 K) :
  equivMap C D a b c (graphPoint F (plus u (H C D))) = graphPoint (G C D a b c) u := by
  let P := equivMap C D a b c (graphPoint F (plus u (H C D)))
  have hs : P.s = 1 := rfl
  have hu : P.u = u := by
    change plus (plus u (H C D)) (scale 1 (H C D)) = u
    ext <;> simp only [plus,scale] <;> grind
  have hv : P.v = G C D a b c u := by
    change plus (plus (F (plus u (H C D))) (scale 1 (F (H C D))))
      (M (c+C+D) (a+C) (b+C^2+D^2) P.u) = G C D a b c u
    rw [hu,parameterIdentity]
    ext <;> simp only [plus,scale,M] <;> grind
  have hQ : Q P = 0 := by
    change Q (equivMap C D a b c (graphPoint F (plus u (H C D)))) = 0
    rw [equiv_Q,graphPoint_Q]
  have ht : P.t = -dot u (G C D a b c u) := by
    unfold Q at hQ
    rw [hs,hu,hv] at hQ
    grind
  change P = graphPoint (G C D a b c) u
  exact V8.ext hs hu hv ht

theorem equivalence_representatives (C D a b c : K) (P : V8 K) :
    rep (G C D a b c) P ↔ ∃ R, rep F R ∧ equivMap C D a b c R = P := by
  constructor
  · intro hp
    rcases hp with h | ⟨u, h⟩
    · exact ⟨atInfinity,Or.inl rfl,(equiv_infty C D a b c).trans h.symm⟩
    · exact ⟨graphPoint F (plus u (H C D)),Or.inr ⟨_,rfl⟩,(equiv_graphPoint C D a b c u).trans h.symm⟩
  · rintro ⟨R,hR,he⟩
    rcases hR with h | ⟨w,h⟩
    · rw [h,equiv_infty] at he
      exact Or.inl he.symm
    · have h' : R = graphPoint F (plus (plus w (H C D)) (H C D)) := by rwa [plus_cancel]
      rw [h',equiv_graphPoint] at he
      exact Or.inr ⟨_,he.symm⟩

theorem equivalence_cones (C D a b c : K) (P : V8 K) :
    cone (G C D a b c) P ↔ ∃ R, cone F R ∧ equivMap C D a b c R = P := by
  constructor
  · rintro ⟨r,hr,W,hW,hP⟩
    obtain ⟨V,hV,hWV⟩ := (equivalence_representatives C D a b c W).mp hW
    refine ⟨scale8 r V,⟨r,hr,V,hV,rfl⟩,?_⟩
    rw [equiv_linear_scale,hWV,← hP]
  · rintro ⟨R,⟨r,hr,V,hV,hRV⟩,hP⟩
    refine ⟨r,hr,equivMap C D a b c V,?_,?_⟩
    · exact (equivalence_representatives C D a b c _).mpr ⟨V,hV,rfl⟩
    · rw [← hP,hRV,equiv_linear_scale]

-- A literal projective equivalence witness: additive, homogeneous, two-sided
-- invertible, Q-preserving, infinity-fixing, and exact on the homogeneous cone.
theorem problem56 (C D a b c : K) :
  ∃ (e i : V8 K → V8 K),
    (∀ P R, e (plus8 P R) = plus8 (e P) (e R)) ∧
    (∀ r P, e (scale8 r P) = scale8 r (e P)) ∧
    (∀ P, i (e P) = P) ∧ (∀ P, e (i P) = P) ∧
    (∀ P, Q (e P) = Q P) ∧ e atInfinity = atInfinity ∧
    (∀ P, cone (G C D a b c) P ↔ ∃ R, cone F R ∧ e R = P) := by
  exact ⟨equivMap C D a b c,invMap C D a b c,equiv_linear_add C D a b c,
    equiv_linear_scale C D a b c,equiv_left_inverse C D a b c,equiv_right_inverse C D a b c,
    equiv_Q C D a b c,equiv_infty C D a b c,equivalence_cones C D a b c⟩

-- Independent difference identity for the canonical ovoid condition.
def norm (a b : K) : K := a^2+a*b+b^2

theorem canonical_difference (u d : V3 K) :
  dot d (plus (F (plus u d)) (F u)) =
  norm (d.x+(d.y+d.z)*u.y+d.z*u.z) (norm d.y d.z) := by
  simp only [dot,plus,F,norm]; grind

theorem canonical_noncollinear (anis : ∀ a b : K, norm a b = 0 → a = 0 ∧ b = 0)
    (u d : V3 K) (hd : d ≠ zeroV) : dot d (plus (F (plus u d)) (F u)) ≠ 0 := by
  rw [canonical_difference]
  intro hz
  obtain ⟨hl,hn⟩ := anis _ _ hz
  obtain ⟨hy,hz'⟩ := anis _ _ hn
  have hx : d.x = 0 := by rw [hy,hz'] at hl; grind
  apply hd
  ext <;> simp only [zeroV,hx,hy,hz']

#print axioms problem56
#print axioms canonical_difference
#print axioms canonical_noncollinear
end KantorCritic
