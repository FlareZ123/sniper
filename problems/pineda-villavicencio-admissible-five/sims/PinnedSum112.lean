import Std

/- Geometry-independent algebraic core of facet-pinned projective
   connected sums. The scalar field is arbitrary. No finite-dimensional
   convex geometry, source theorem M_d, or face enumeration is assumed
   to have been formalized in this file. -/
set_option warningAsError true
set_option maxHeartbeats 10000000

namespace PinnedSum112
open Lean.Grind

section Field
variable {K : Type} [Field K]

theorem projective_coordinate (t z x : K) (h : 1+t*z ≠ 0) :
    x/(1+t*z) + t*x*(z/(1+t*z)) = x := by
  grind

theorem pullback_edge_scalar (t vz wz vx wx gvz gwz gvx gwx l : K)
    (hv : 1+t*vz ≠ 0) (hw : 1+t*wz ≠ 0)
    (hx : gvx-gwx = l*(vx/(1+t*vz)-wx/(1+t*wz)))
    (hz : gvz-gwz = l*(vz/(1+t*vz)-wz/(1+t*wz))) :
    (gvx+t*vx*gvz)-(gwx+t*wx*gwz) =
      (l*(1-t*(wz/(1+t*wz)))+t*gwz)*(vx-wx) := by
  have p := projective_coordinate t vz vx hv
  have q := projective_coordinate t wz wx hw
  grind

theorem pullback_homothety_scalar (t z x a az l : K) (h : 1+t*z ≠ 0) :
    (a+l*(x/(1+t*z))) + t*x*(az+l*(z/(1+t*z))) =
      a+(l+t*az)*x := by
  have p := projective_coordinate t z x h
  grind

theorem pullback_zero_scalar (t z x gz gx : K) (h : 1+t*z ≠ 0)
    (hz : gz+t*z*gz=0) (hx : gx+t*x*gz=0) : gx=0 := by
  grind

theorem inverse_pullback_scalar (t z x gz gx : K) (h : 1+t*z ≠ 0) :
    (gx+t*x*gz)-t*(x/(1+t*z))*(gz+t*z*gz)=gx := by
  grind

/-- The projective transform of a facet linear equation, after clearing
    the common positive denominator. Horizontal dot product is A. -/
theorem transformed_facet_eq (A b c t z : K) (h : 1+t*z ≠ 0) :
    (A/(1+t*z)+(b+t*c)*(z/(1+t*z))-c)*(1+t*z) = A+b*z-c := by
  grind

section AbstractGraph
variable {V A : Type}

abbrev Pos (V A K : Type) := V → A → K

def EdgeParallel (p : Pos V A K) (E : V → V → Prop) (g : Pos V A K) : Prop :=
  ∀ u v, E u v → ∃ l : K, ∀ j, g u j-g v j = l*(p u j-p v j)

def Homothety (p g : Pos V A K) : Prop :=
  ∃ a : A → K, ∃ l : K, ∀ v j, g v j = a j+l*p v j

def Rigid (p : Pos V A K) (E : V → V → Prop) : Prop :=
  ∀ g, EdgeParallel p E g → Homothety p g

def Vanishes (g : Pos V A K) (S : V → Prop) : Prop :=
  ∀ v, S v → ∀ j, g v j = 0

def Pinning (p : Pos V A K) (E : V → V → Prop) (S : V → Prop) : Prop :=
  ∀ g, EdgeParallel p E g → Vanishes g S → ∀ v j, g v j = 0

def project (p : Pos V A K) (t : K) (z : A) : Pos V A K :=
  fun v j => p v j/(1+t*p v z)

def pullback (p g : Pos V A K) (t : K) (z : A) : Pos V A K :=
  fun v j => g v j+t*p v j*g v z

theorem pullback_edge (p g : Pos V A K) (E : V → V → Prop) (t : K) (z : A)
    (hnz : ∀ v, 1+t*p v z ≠ 0)
    (hg : EdgeParallel (project p t z) E g) :
    EdgeParallel p E (pullback p g t z) := by
  intro u v huv
  obtain ⟨l,hl⟩ := hg u v huv
  refine ⟨l*(1-t*(p v z/(1+t*p v z)))+t*g v z, ?_⟩
  intro j
  exact pullback_edge_scalar t (p u z) (p v z) (p u j) (p v j)
    (g u z) (g v z) (g u j) (g v j) l (hnz u) (hnz v) (hl j) (hl z)

theorem pullback_injective_zero (p g : Pos V A K) (t : K) (z : A)
    (hnz : ∀ v, 1+t*p v z ≠ 0) (h : ∀ v j, pullback p g t z v j = 0) :
    ∀ v j, g v j = 0 := by
  intro v j
  exact pullback_zero_scalar t (p v z) (p v j) (g v z) (g v j) (hnz v) (h v z) (h v j)

theorem projective_pinning (p : Pos V A K) (E : V → V → Prop) (S : V → Prop)
    (t : K) (z : A) (hnz : ∀ v, 1+t*p v z ≠ 0)
    (hp : Pinning p E S) : Pinning (project p t z) E S := by
  intro g hg hz
  have h := pullback_edge p g E t z hnz hg
  have hzero : Vanishes (pullback p g t z) S := by
    intro v hv j
    simp only [pullback, hz v hv j, hz v hv z]
    grind
  exact pullback_injective_zero p g t z hnz (hp _ h hzero)


/-- Projectivity preserves edge-map rigidity for every graph with the
    indicated positions and every field with a nonvanishing denominator. -/
theorem projective_rigid_forward (p : Pos V A K) (E : V → V → Prop)
    (t : K) (z : A) (hnz : ∀ v, 1+t*p v z ≠ 0)
    (hr : Rigid p E) : Rigid (project p t z) E := by
  intro g hg
  obtain ⟨a,l,h⟩ := hr _ (pullback_edge p g E t z hnz hg)
  refine ⟨a,l-t*a z, ?_⟩
  intro v j
  have h1 := h v j
  have h2 := h v z
  have hi := inverse_pullback_scalar t (p v z) (p v j) (g v z) (g v j) (hnz v)
  have hp := projective_coordinate t (p v z) (p v j) (hnz v)
  dsimp [pullback] at h1 h2
  dsimp [project]
  grind

theorem projective_inverse (p : Pos V A K) (t : K) (z : A)
    (hnz : ∀ v, 1+t*p v z ≠ 0) :
    project (project p t z) (-t) z = p := by
  funext v j
  have hn := hnz v
  dsimp [project]
  grind

theorem projective_inverse_nonzero (p : Pos V A K) (t : K) (z : A)
    (hnz : ∀ v, 1+t*p v z ≠ 0) :
    ∀ v, 1+(-t)*project p t z v z ≠ 0 := by
  intro v
  have hn := hnz v
  dsimp [project]
  grind

theorem projective_rigid_iff (p : Pos V A K) (E : V → V → Prop)
    (t : K) (z : A) (hnz : ∀ v, 1+t*p v z ≠ 0) :
    Rigid (project p t z) E ↔ Rigid p E := by
  constructor
  · intro h
    have hi := projective_rigid_forward (project p t z) E (-t) z
      (projective_inverse_nonzero p t z hnz) h
    rw [projective_inverse p t z hnz] at hi
    exact hi
  · exact projective_rigid_forward p E t z hnz

/-- Homothety removal preserves the edge-parallel constraint. -/
theorem subtract_homothety (p g : Pos V A K) (E : V → V → Prop)
    (a : A → K) (l : K) (hg : EdgeParallel p E g) :
    EdgeParallel p E (fun v j => g v j-(a j+l*p v j)) := by
  intro u v huv
  obtain ⟨r,hr⟩ := hg u v huv
  refine ⟨r-l, ?_⟩
  intro j
  have h := hr j
  grind

/-- Abstract gluing: if both original edge graphs survive, their vertex
    sets cover the union, and the attachment is pinned on the seam, then
    rigidity of the core implies rigidity of the union. -/
theorem glue_rigid {U W : Type} (p : Pos U A K) (E : U → U → Prop)
    (i : V → U) (j : W → U) (Ev : V → V → Prop) (Ew : W → W → Prop)
    (S : W → Prop)
    (hEv : ∀ v v', Ev v v' → E (i v) (i v'))
    (hEw : ∀ w w', Ew w w' → E (j w) (j w'))
    (hCore : Rigid (fun v a => p (i v) a) Ev)
    (hAttach : Pinning (fun w a => p (j w) a) Ew S)
    (hSeam : ∀ w, S w → ∃ v, j w=i v)
    (hCover : ∀ u, (∃ v, u=i v) ∨ (∃ w, u=j w)) : Rigid p E := by
  intro g hg
  have hrestrict : EdgeParallel (fun v a => p (i v) a) Ev (fun v a => g (i v) a) := by
    intro v v' hv
    exact hg (i v) (i v') (hEv v v' hv)
  obtain ⟨a,l,hgl⟩ := hCore _ hrestrict
  let r : Pos U A K := fun u c => g u c-(a c+l*p u c)
  have hr : EdgeParallel p E r := subtract_homothety p g E a l hg
  have hcorezero : ∀ v c, r (i v) c=0 := by
    intro v c
    dsimp [r]
    have h := hgl v c
    dsimp at h
    rw [h]
    grind
  have hattachparallel : EdgeParallel (fun w c => p (j w) c) Ew (fun w c => r (j w) c) := by
    intro w w' hw
    exact hr (j w) (j w') (hEw w w' hw)
  have hseamzero : Vanishes (fun w c => r (j w) c) S := by
    intro w hw c
    obtain ⟨v,hv⟩ := hSeam w hw
    change r (j w) c = 0
    rw [hv]
    exact hcorezero v c
  have hattachzero := hAttach _ hattachparallel hseamzero
  refine ⟨a,l, ?_⟩
  intro u c
  have hz : r u c=0 := by
    rcases hCover u with ⟨v,rfl⟩ | ⟨w,rfl⟩
    · exact hcorezero v c
    · exact hattachzero w c
  dsimp [r] at hz
  grind


/-- Finite undirected graph walks represented without any finiteness assumption
    on the ambient vertex type. -/
inductive Walk (E : V → V → Prop) : V → V → Prop
  | refl (v : V) : Walk E v v
  | step {u v w : V} : E u v → Walk E v w → Walk E u w

omit [Field K] in
theorem constant_on_walk (E : V → V → Prop) (f : V → K)
    (h : ∀ u v, E u v → f u=f v) {u v : V} (w : Walk E u v) : f u=f v := by
  induction w with
  | refl => rfl
  | step huv _ ih => exact (h _ _ huv).trans ih

def prodPos {W B : Type} (p : Pos V A K) (q : Pos W B K) : Pos (V × W) (Sum A B) K :=
  fun v j => match j with
    | .inl a => p v.1 a
    | .inr b => q v.2 b

def prodEdges {W : Type} (E : V → V → Prop) (F : W → W → Prop) : (V × W) → (V × W) → Prop :=
  fun u v => (E u.1 v.1 ∧ u.2=v.2) ∨ (u.1=v.1 ∧ F u.2 v.2)

/-- A facet of a rigid first factor times the whole connected second factor
    pins the product as soon as the facet contains two distinct positions.
    The second factor need not itself be rigid or cubical. -/
theorem product_pinning {W B : Type} (p : Pos V A K) (q : Pos W B K)
    (E : V → V → Prop) (F : W → W → Prop) (S : V → Prop)
    (v0 v1 : V) (w0 : W) (a0 : A)
    (hs0 : S v0) (hs1 : S v1) (hne : p v0 a0 ≠ p v1 a0)
    (hconnV : ∀ u v, Walk E u v) (hconnW : ∀ u v, Walk F u v)
    (hrigid : Rigid p E) :
    Pinning (prodPos p q) (prodEdges E F) (fun u => S u.1) := by
  intro g hg hz
  have hinl : ∀ v w a, g (v,w) (.inl a)=g (v,w0) (.inl a) := by
    intro v w a
    apply constant_on_walk F (fun w => g (v,w) (.inl a)) ?_ (hconnW w w0)
    intro u u' hu
    obtain ⟨l,hl⟩ := hg (v,u) (v,u') (Or.inr ⟨rfl,hu⟩)
    have h := hl (.inl a)
    change g (v,u) (.inl a)-g (v,u') (.inl a)=l*(p v a-p v a) at h
    grind
  have hinr : ∀ v w b, g (v,w) (.inr b)=g (v0,w) (.inr b) := by
    intro v w b
    apply constant_on_walk E (fun v => g (v,w) (.inr b)) ?_ (hconnV v v0)
    intro u u' hu
    obtain ⟨l,hl⟩ := hg (u,w) (u',w) (Or.inl ⟨hu,rfl⟩)
    have h := hl (.inr b)
    change g (u,w) (.inr b)-g (u',w) (.inr b)=l*(q w b-q w b) at h
    grind
  let f : Pos V A K := fun v a => g (v,w0) (.inl a)
  have hf : EdgeParallel p E f := by
    intro u v huv
    obtain ⟨l,hl⟩ := hg (u,w0) (v,w0) (Or.inl ⟨huv,rfl⟩)
    exact ⟨l,fun a => hl (.inl a)⟩
  obtain ⟨a,l,h⟩ := hrigid f hf
  have h0 := h v0 a0
  have h1 := h v1 a0
  have hz0 : f v0 a0=0 := hz (v0,w0) hs0 (.inl a0)
  have hz1 : f v1 a0=0 := hz (v1,w0) hs1 (.inl a0)
  have hl : l=0 := by grind
  have ha : ∀ a', a a'=0 := by
    intro a'
    have h' := h v0 a'
    have h'' : f v0 a'=0 := hz (v0,w0) hs0 (.inl a')
    grind
  intro u c
  rcases u with ⟨v,w⟩
  cases c with
  | inl a' =>
    rw [hinl v w a']
    change f v a'=0
    rw [h v a',ha a',hl]
    grind
  | inr b =>
    rw [hinr v w b]
    exact hz (v0,w) hs0 (.inr b)

end AbstractGraph

end Field

section Spectrum

/-- S is the set of good dimensions (all faces decomposable). The three
    low-dimensional membership patterns are exactly the allowed ones. -/
def selected (d : Nat) (S : Nat → Prop) (k : Nat) : Prop :=
  2 ≤ k ∧ k < d ∧
  ((k=2 ∧ ¬S 2 ∧ S 3) ∨ (k=3 ∧ ¬S 3) ∨ (4 ≤ k ∧ ¬S k))

def introduced (k j : Nat) : Prop := j=k ∨ (k=3 ∧ j=2)

theorem selected_exact (d : Nat) (S : Nat → Prop) (h : S 2 → S 3)
    (hd : 4 ≤ d) (j : Nat) (h2 : 2 ≤ j) (hjd : j < d) :
    (∃ k, selected d S k ∧ introduced k j) ↔ ¬S j := by
  classical
  constructor
  · rintro ⟨k, ⟨hk2,hkd,hk⟩,hij⟩
    rcases hij with rfl | ⟨rfl,rfl⟩
    · rcases hk with ⟨rfl,hbad,_⟩ | ⟨rfl,hbad⟩ | ⟨_,hbad⟩
      · exact hbad
      · exact hbad
      · exact hbad
    · rcases hk with ⟨he,_,_⟩ | ⟨_,hbad⟩ | ⟨he,_⟩
      · omega
      · exact fun hgood => hbad (h hgood)
      · omega
  · intro hbad
    by_cases hj2 : j=2
    · subst j
      by_cases hg3 : S 3
      · exact ⟨2, ⟨by omega,by omega,Or.inl ⟨rfl,hbad,hg3⟩⟩, Or.inl rfl⟩
      · exact ⟨3, ⟨by omega,by omega,Or.inr (Or.inl ⟨rfl,hg3⟩)⟩, Or.inr ⟨rfl,rfl⟩⟩
    · by_cases hj3 : j=3
      · subst j
        exact ⟨3,⟨by omega,by omega,Or.inr (Or.inl ⟨rfl,hbad⟩)⟩,Or.inl rfl⟩
      · exact ⟨j,⟨h2,hjd,Or.inr (Or.inr ⟨by omega,hbad⟩)⟩,Or.inl rfl⟩

/-- Abstract finite iteration of attachments. Each attachment preserves
    the old bad dimensions and introduces exactly its own. This is the
    logical spectrum-assembly step, separate from the geometric lemmas. -/
theorem assemble_bad_sets {P : Type} (bad : P → Nat → Prop)
    (attach : P → Nat → P) (hattach : ∀ p k j, bad (attach p k) j ↔ bad p j ∨ introduced k j)
    (p : P) (ks : List Nat) (j : Nat) :
    bad (ks.foldl attach p) j ↔ bad p j ∨ ∃ k, k ∈ ks ∧ introduced k j := by
  induction ks generalizing p with
  | nil => simp
  | cons k ks ih =>
    rw [List.foldl_cons,ih,hattach]
    simp only [List.mem_cons]
    constructor
    · rintro ((hp | hk) | ⟨l,hl,hint⟩)
      · exact Or.inl hp
      · exact Or.inr ⟨k,Or.inl rfl,hk⟩
      · exact Or.inr ⟨l,Or.inr hl,hint⟩
    · rintro (hp | ⟨l,hl,hint⟩)
      · exact Or.inl (Or.inl hp)
      · rcases hl with rfl | hl
        · exact Or.inl (Or.inr hint)
        · exact Or.inr ⟨l,hl,hint⟩

end Spectrum

end PinnedSum112

#print axioms PinnedSum112.projective_coordinate
#print axioms PinnedSum112.pullback_edge_scalar
#print axioms PinnedSum112.pullback_homothety_scalar
#print axioms PinnedSum112.pullback_zero_scalar
#print axioms PinnedSum112.inverse_pullback_scalar
#print axioms PinnedSum112.transformed_facet_eq

#print axioms PinnedSum112.pullback_edge
#print axioms PinnedSum112.pullback_injective_zero
#print axioms PinnedSum112.projective_pinning
#print axioms PinnedSum112.subtract_homothety
#print axioms PinnedSum112.glue_rigid

#print axioms PinnedSum112.constant_on_walk
#print axioms PinnedSum112.product_pinning

#print axioms PinnedSum112.selected_exact
#print axioms PinnedSum112.assemble_bad_sets

#print axioms PinnedSum112.projective_rigid_forward
#print axioms PinnedSum112.projective_inverse
#print axioms PinnedSum112.projective_inverse_nonzero
#print axioms PinnedSum112.projective_rigid_iff
