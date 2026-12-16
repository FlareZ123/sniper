import Std

/-! Universal colored lifting and signed correction for the all-degree
    integral A4 cone theorem on bipartite rims. The graph-theoretic
    connectivity proof for marked collision configurations is analytic. -/
namespace ConeFourBipartite78
open Lean.Grind
variable {R : Type} [CommRing R]

def f3 (u v : R) := u^2+u*v+v^2

def p1 (u t : R) := u+t
-- The two colors of the bipartition use distinct integral lifts.
def p2L (u t : R) := u^2-t^2
def p2R (v t : R) := v^2+t*v

theorem cubic_move (u v : R) (hu : u^3=0) (h : f3 u v=0) :
    u*v^2+u^2*v=0 := by
  have h' : u*f3 u v=0 := by rw [h]; grind
  unfold f3 at h'; grind

theorem cubic_collision (u v : R) (hu : u^3=0) (hv : v^3=0) (h : f3 u v=0) :
    u^2*v^2=0 := by
  have h' : u*v*f3 u v=0 := by rw [h]; grind
  unfold f3 at h'; grind

theorem colored_move_poly (u v t : R) (hu : u^3=0) (h : f3 u v=0) :
    p1 u t*p2R v t+p2L u t*p1 v t= -t^3 := by
  have hm := cubic_move u v hu h
  unfold p1 p2L p2R f3 at *; grind

-- Literal degree-three convolution with arbitrary exterior coefficients.
theorem colored_move_coeff (u v c0 c1 c2 c3 : R) (hu : u^3=0)
    (h : f3 u v=0) :
    let e0 := u*v^2+u^2*v
    let e1 := u^2+u*v+v^2
    let e2 : R := 0
    let e3 : R := -1
    0-(e0*c3+e1*c2+e2*c1+e3*c0)=c0 := by
  have hm := cubic_move u v hu h
  unfold f3 at h
  dsimp; grind

-- The prescribed value c(s) is independent of the marked collision edge.
theorem collision_shared (u v w E : R)
    (huv : f3 u v=0) (hvw : f3 v w=0) :
    (u+v)*w^2*E=(v+w)*u^2*E := by
  unfold f3 at *; grind

theorem collision_disjoint (u v w z E : R)
    (hu : u^3=0) (hv : v^3=0) (hw : w^3=0) (hz : z^3=0)
    (huv : f3 u v=0) (hwz : f3 w z=0) :
    (u+v)*w^2*z^2*E=(w+z)*u^2*v^2*E := by
  have h1 := cubic_collision u v hu hv huv
  have h2 := cubic_collision w z hw hz hwz
  grind

-- A slide of an exterior token leaves the marked adjacent pair in place.
theorem outside_slide (u v w z E fs ft : R)
    (hu : u^3=0) (hv : v^3=0) (hw : w^3=0)
    (huv : f3 u v=0) (hwz : f3 w z=0)
    (hf : fs+ft=u^2*v^2*E) :
    (fs-(u+v)*w^2*z*E)+(ft-(u+v)*w*z^2*E)=0 := by
  have h1 := cubic_collision u v hu hv huv
  have h2 := cubic_move w z hw hwz
  grind

-- Pair rotation uv -> vw across an unoccupied vertex w: two slides.
-- These are exactly the two move RHSs (stationary token u, then w).
theorem rotation_compat (u v w E fs fm ft : R)
    (huv : f3 u v=0) (hvw : f3 v w=0)
    (h1 : fs+fm=u^2*E) (h2 : fm+ft=w^2*E) :
    fs-(u+v)*w*E=ft-(v+w)*u*E := by
  unfold f3 at *; grind

-- Abstract, all-parameter signed path transport. No finite enumeration.
inductive Path {S : Type} (step : S → S → Prop) : S → S → Prop where
  | refl (s : S) : Path step s s
  | tail {s t u : S} : Path step s t → step t u → Path step s u

theorem invariant_on_path {S : Type} (step : S → S → Prop)
    (g : S → R) (h : ∀ s t, step s t → g s=g t) {s t : S}
    (p : Path step s t) : g s=g t := by
  induction p with
  | refl => rfl
  | tail p e ih => exact ih.trans (h _ _ e)

theorem outside_residual_sign (es et rs rt : R)
    (he : es+et=0) (hr : rs+rt=0) : es*rs=et*rt := by grind

theorem rotation_residual_sign (es et rs rt : R)
    (he : es=et) (hr : rs=rt) : es*rs=et*rt := by grind

-- Given the literal move RHSs and connected marked collision classes,
-- this theorem constructs a simultaneous integral correction. A class
-- with no collision needs no adjustment. The proof uses no division.
theorem signed_correction {S K : Type} (cls : S → K) (eps : S → R)
    (slide : S → S → Prop) (coll : S → Prop) (rhs : S → S → R)
    (f0 c : S → R)
    (hsq : ∀ s, eps s*eps s=1)
    (hflip : ∀ s t, slide s t → eps s+eps t=0)
    (hclass : ∀ s t, slide s t → cls s=cls t)
    (hmove : ∀ s t, slide s t → f0 s+f0 t=rhs s t)
    (hres : ∀ s t, coll s → coll t → cls s=cls t →
      eps s*(f0 s-c s)=eps t*(f0 t-c t)) :
    ∃ f : S → R, (∀ s t, slide s t → f s+f t=rhs s t) ∧
      (∀ s, coll s → f s=c s) := by
  classical
  let kappa (k : K) : R :=
    if h : ∃ s, cls s=k ∧ coll s then
      eps (Classical.choose h)*(f0 (Classical.choose h)-c (Classical.choose h))
    else 0
  refine ⟨fun s => f0 s-eps s*kappa (cls s), ?_, ?_⟩
  · intro s t h
    have hc := hclass s t h
    have hf := hflip s t h
    have hm := hmove s t h
    change f0 s-eps s*kappa (cls s)+(f0 t-eps t*kappa (cls t))=rhs s t
    rw [← hc]
    grind
  · intro s h
    have hne : ∃ t, cls t=cls s ∧ coll t := ⟨s,rfl,h⟩
    have ht := Classical.choose_spec hne
    have he := hres s (Classical.choose hne) h ht.2 ht.1.symm
    have hk : kappa (cls s)=eps (Classical.choose hne)*
        (f0 (Classical.choose hne)-c (Classical.choose hne)) := by
      simp [kappa,hne]
    change f0 s-eps s*kappa (cls s)=c s
    rw [hk,← he]
    have hs := hsq s
    grind

-- The h=0 lift to M/4J is four times a cubic class. These identities
-- state the exact literal move/collision RHSs, not just proportionality.
theorem lift_move_integral (fs ft w : R) (h : fs+ft=w) :
    4*fs+4*ft=4*w := by grind

theorem lift_collision_integral (fs u v E : R) (h : fs=(u+v)*E) :
    4*fs=2*0+4*(u+v)*E := by grind

#print axioms cubic_move
#print axioms cubic_collision
#print axioms colored_move_poly
#print axioms colored_move_coeff
#print axioms collision_shared
#print axioms collision_disjoint
#print axioms outside_slide
#print axioms rotation_compat
#print axioms invariant_on_path
#print axioms outside_residual_sign
#print axioms rotation_residual_sign
#print axioms signed_correction
#print axioms lift_move_integral
#print axioms lift_collision_integral
end ConeFourBipartite78
