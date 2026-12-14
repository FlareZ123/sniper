import Std

namespace RectHaar80

-- false is the even side, true is the odd side.
structure V where
  side : Bool
  x : Nat
  y : Nat
  deriving DecidableEq, Repr

def marked (x : Nat) : Prop := x = 0 ∨ x = 2 ∨ x = 4

instance (x : Nat) : Decidable (marked x) := inferInstanceAs (Decidable (x=0 ∨ x=2 ∨ x=4))

def seg (x : Nat) : Nat := if x < 2 then 0 else if x < 4 then 1 else 2

def nxt (a x : Nat) : Nat := if x+1 = a then 0 else x+1

def next3 (i : Nat) : Nat := if i=2 then 0 else i+1

def valid (a b : Nat) (v : V) : Prop := v.x < a ∧ v.y < b

def keep (a b : Nat) (v : V) : Prop := valid a b v ∧ (marked v.x ∨ marked v.y)

def label (v : V) : V := ⟨v.side && decide (marked v.x ∧ marked v.y), seg v.x, seg v.y⟩

-- All oriented edges of the rectangular Haar graph.
def edge (a b : Nat) (e o : V) : Prop :=
  e.side = false ∧ o.side = true ∧ valid a b e ∧ valid a b o ∧
  ((o.x=e.x ∧ o.y=e.y) ∨ (o.x=nxt a e.x ∧ o.y=e.y) ∨
    (o.x=e.x ∧ o.y=nxt b e.y))

def adj (a b : Nat) (u v : V) : Prop := edge a b u v ∨ edge a b v u

def smallEdge (e o : V) : Prop :=
  e.side = false ∧ o.side = true ∧ valid 3 3 e ∧ valid 3 3 o ∧
  ((o.x=e.x ∧ o.y=e.y) ∨ (o.x=next3 e.x ∧ o.y=e.y) ∨
    (o.x=e.x ∧ o.y=next3 e.y))

def smallAdj (u v : V) : Prop := smallEdge u v ∨ smallEdge v u


theorem seg_lt (x : Nat) : seg x < 3 := by
  unfold seg; split
  · simp
  · split <;> omega

theorem marked_seg (x : Nat) (h : marked x) : x = 2 * seg x := by
  unfold marked at h
  rcases h with h | h | h <;> subst x <;> decide

theorem mark_rep (i : Nat) (h : i < 3) : marked (2*i) ∧ seg (2*i) = i := by
  have : i = 0 ∨ i = 1 ∨ i = 2 := by omega
  rcases this with h | h | h <;> subst i <;> decide

theorem seg_lower (x : Nat) : 2*seg x ≤ x := by
  unfold seg; split
  · simp
  · split <;> omega

theorem unmarked_prev (x : Nat) (h : ¬marked x) : 0 < x ∧ seg (x-1) = seg x := by
  have hcase : x=1 ∨ x=3 ∨ 5≤x := by unfold marked at h; omega
  rcases hcase with rfl | rfl | hx
  · decide
  · decide
  · constructor
    · omega
    · simp [seg, show ¬x-1<2 by omega, show ¬x-1<4 by omega, show ¬x<2 by omega, show ¬x<4 by omega]

theorem nxt_valid (a x : Nat) (ha : 6 ≤ a) (hx : x<a) : nxt a x < a := by
  unfold nxt; split <;> omega

theorem not_marked_nxt_of_marked (a x : Nat) (ha : 6≤a) (hx : marked x) : ¬marked (nxt a x) := by
  unfold marked at *
  unfold nxt; split <;> omega

theorem seg_step (a x : Nat) (ha : 6≤a) (hx : x<a) :
  (marked (nxt a x) ∧ seg (nxt a x) = next3 (seg x)) ∨
  (¬marked (nxt a x) ∧ seg (nxt a x) = seg x) := by
  unfold nxt
  split <;> rename_i hh
  · have h : 4 ≤ x := by omega
    simp [marked, seg, next3, show ¬x < 2 by omega, show ¬x < 4 by omega]
  · have hhx : x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ 4≤x := by omega
    rcases hhx with rfl | rfl | rfl | rfl | h
    · decide
    · decide
    · decide
    · decide
    · simp [marked, seg, next3, show ¬x+1<2 by omega, show ¬x+1<4 by omega, show ¬x<2 by omega, show ¬x<4 by omega]
      omega

theorem next3_lt (i : Nat) (hi : i<3) : next3 i<3 := by
  unfold next3; split <;> omega

theorem label_valid (v : V) : valid 3 3 (label v) := ⟨seg_lt _,seg_lt _⟩

theorem label_rep (v : V) (h : valid 3 3 v) : label ⟨v.side,2*v.x,2*v.y⟩ = v := by
  rcases v with ⟨s,x,y⟩
  obtain ⟨hx,hy⟩ := h
  have mx := mark_rep x hx
  have my := mark_rep y hy
  cases s <;> simp [label, mx.1, mx.2, my.1, my.2]

theorem rep_keep (a b : Nat) (ha : 6≤a) (hb : 6≤b) (v : V) (h : valid 3 3 v) :
  keep a b ⟨v.side,2*v.x,2*v.y⟩ := by
  obtain ⟨hx,hy⟩ := h
  exact ⟨⟨by change 2*v.x<a; omega,by change 2*v.y<b; omega⟩,Or.inl (mark_rep v.x hx).1⟩

-- Correctly classify every edge of the induced graph: either internal to one
-- branch set, or one of the three exact edge types of the small Haar graph.
theorem edge_forward (a b : Nat) (ha : 6≤a) (hb : 6≤b) {e o : V}
    (he : keep a b e) (ho : keep a b o) (h : edge a b e o) :
    label e = label o ∨ smallEdge (label e) (label o) := by
  rcases e with ⟨es,x,y⟩; rcases o with ⟨os,u,v⟩
  obtain ⟨hes,hos,_,_,casesE⟩ := h
  change es = false at hes; change os = true at hos
  subst es; subst os
  have hv := label_valid ⟨false,x,y⟩
  have hw := label_valid ⟨true,u,v⟩
  have hx : x<a := he.1.1; have hy : y<b := he.1.2
  have kx : marked x ∨ marked y := he.2
  have ku : marked u ∨ marked v := ho.2
  change (u=x ∧ v=y) ∨ (u=nxt a x ∧ v=y) ∨ (u=x ∧ v=nxt b y) at casesE
  rcases casesE with h | h | h
  · obtain ⟨hu,hv⟩ := h
    subst u; subst v
    by_cases hm : marked x ∧ marked y
    · right; simp [label, smallEdge, hm, valid, seg_lt]
    · left; simp [label, hm]
  · obtain ⟨hu,hv'⟩ := h
    subst u; subst v
    have my : marked y := by
      by_cases hmy : marked y
      · exact hmy
      · exfalso
        have mx : marked x := kx.resolve_right hmy
        have mn : marked (nxt a x) := ku.resolve_right hmy
        exact not_marked_nxt_of_marked a x ha mx mn
    rcases seg_step a x ha hx with ⟨hm,hs⟩ | ⟨hm,hs⟩
    · right; simp [label, smallEdge, hm, my, hs, valid, seg_lt, next3_lt]
    · left; simp [label, hm, hs]
  · obtain ⟨hu,hv'⟩ := h
    subst u; subst v
    have mx : marked x := by
      by_cases hmx : marked x
      · exact hmx
      · exfalso
        have my : marked y := kx.resolve_left hmx
        have mn : marked (nxt b y) := ku.resolve_left hmx
        exact not_marked_nxt_of_marked b y hb my mn
    rcases seg_step b y hb hy with ⟨hm,hs⟩ | ⟨hm,hs⟩
    · right; simp [label, smallEdge, hm, mx, hs, valid, seg_lt, next3_lt]
    · left; simp [label, hm, hs]

-- Last coordinate in a segment is the predecessor of the following mark.
def last (a i : Nat) : Nat := if i=0 then 1 else if i=1 then 3 else a-1

theorem last_props (a i : Nat) (ha : 6≤a) (hi : i<3) :
    last a i < a ∧ seg (last a i) = i ∧ nxt a (last a i) = 2 * next3 i := by
  have : i=0 ∨ i=1 ∨ i=2 := by omega
  rcases this with rfl | rfl | rfl
  · simp [last, seg, nxt, next3, show 2≠a by omega]; omega
  · simp [last, seg, nxt, next3, show 4≠a by omega]; omega
  · simp [last, seg, nxt, next3, show ¬a-1<2 by omega, show ¬a-1<4 by omega, show a-1+1=a by omega]; omega

theorem smallEdge_lift (a b : Nat) (ha : 6≤a) (hb : 6≤b) {e o : V}
    (h : smallEdge e o) : ∃ u v, keep a b u ∧ keep a b v ∧ edge a b u v ∧ label u=e ∧ label v=o := by
  rcases e with ⟨es,i,j⟩; rcases o with ⟨os,k,l⟩
  obtain ⟨hes,hos,he,ho,hh⟩ := h
  change es=false at hes; change os=true at hos
  subst es; subst os
  obtain ⟨hi,hj⟩ := he; obtain ⟨hk,hl⟩ := ho
  change i<3 at hi; change j<3 at hj; change k<3 at hk; change l<3 at hl
  change (k=i ∧ l=j) ∨ (k=next3 i ∧ l=j) ∨ (k=i ∧ l=next3 j) at hh
  let v : V := ⟨true,2*k,2*l⟩
  have hkv := rep_keep a b ha hb ⟨true,k,l⟩ ⟨hk,hl⟩
  have hv := label_rep ⟨true,k,l⟩ ⟨hk,hl⟩
  rcases hh with h | h | h
  · obtain ⟨rfl,rfl⟩ := h
    refine ⟨⟨false,2*k,2*l⟩,v,rep_keep a b ha hb ⟨false,k,l⟩ ⟨hk,hl⟩,hkv,?_,label_rep ⟨false,k,l⟩ ⟨hk,hl⟩,hv⟩
    exact ⟨rfl,rfl,⟨by change 2*k<a; omega,by change 2*l<b; omega⟩,hkv.1,Or.inl ⟨rfl,rfl⟩⟩
  · obtain ⟨rfl,rfl⟩ := h
    obtain ⟨ht,hs,hn⟩ := last_props a i ha hi
    obtain ⟨hmj,hsj⟩ := mark_rep l hl
    refine ⟨⟨false,last a i,2*l⟩,v,⟨⟨ht,by change 2*l<b; omega⟩,Or.inr hmj⟩,hkv,?_,?_,hv⟩
    · exact ⟨rfl,rfl,⟨ht,by change 2*l<b; omega⟩,hkv.1,Or.inr (Or.inl ⟨hn.symm,rfl⟩)⟩
    · simp [label, hs, hsj]
  · obtain ⟨rfl,rfl⟩ := h
    obtain ⟨ht,hs,hn⟩ := last_props b j hb hj
    obtain ⟨hmi,hsi⟩ := mark_rep k hk
    refine ⟨⟨false,2*k,last b j⟩,v,⟨⟨by change 2*k<a; omega,ht⟩,Or.inl hmi⟩,hkv,?_,?_,hv⟩
    · exact ⟨rfl,rfl,⟨by change 2*k<a; omega,ht⟩,hkv.1,Or.inr (Or.inr ⟨rfl,hn.symm⟩)⟩
    · simp [label, hs, hsi]

-- A fiber walk uses retained vertices and only original graph edges inside
-- one label. This proves connectivity, not merely an edge-count identity.
def rep (v : V) : V := ⟨v.side,2*v.x,2*v.y⟩

inductive Walk (a b : Nat) (l : V) : V → V → Prop where
  | refl {u : V} : keep a b u → label u=l → Walk a b l u u
  | step {u v w : V} : keep a b u → label u=l → adj a b u v → Walk a b l v w → Walk a b l u w

theorem even_keep (a b x y : Nat) (hx:x<a) (hy:y<b) (hm:marked x ∨ marked y) :
  keep a b ⟨false,x,y⟩ := ⟨⟨hx,hy⟩,hm⟩
theorem odd_keep (a b x y : Nat) (hx:x<a) (hy:y<b) (hm:marked x ∨ marked y) :
  keep a b ⟨true,x,y⟩ := ⟨⟨hx,hy⟩,hm⟩
theorem same_edge (a b x y : Nat) (hx:x<a) (hy:y<b) :
  edge a b ⟨false,x,y⟩ ⟨true,x,y⟩ := ⟨rfl,rfl,⟨hx,hy⟩,⟨hx,hy⟩,Or.inl ⟨rfl,rfl⟩⟩
theorem prevX_edge (a b x y : Nat) (hp:0<x) (hx:x<a) (hy:y<b) :
  edge a b ⟨false,x-1,y⟩ ⟨true,x,y⟩ := by
  refine ⟨rfl,rfl,⟨by change x-1<a; omega,hy⟩,⟨hx,hy⟩,Or.inr (Or.inl ⟨?_,rfl⟩)⟩
  change x=nxt a (x-1)
  simp [nxt, show x-1+1=x by omega, show x≠a by omega]
theorem prevY_edge (a b x y : Nat) (hp:0<y) (hx:x<a) (hy:y<b) :
  edge a b ⟨false,x,y-1⟩ ⟨true,x,y⟩ := by
  refine ⟨rfl,rfl,⟨hx,by change y-1<b; omega⟩,⟨hx,hy⟩,Or.inr (Or.inr ⟨rfl,?_⟩)⟩
  change y=nxt b (y-1)
  simp [nxt, show y-1+1=y by omega, show y≠b by omega]

theorem even_walk (a b x y : Nat) (hx:x<a) (hy:y<b) (hm:marked x ∨ marked y) :
  Walk a b (label ⟨false,x,y⟩) ⟨false,x,y⟩ (rep (label ⟨false,x,y⟩)) := by
  have ke := even_keep a b x y hx hy hm
  have ko := odd_keep a b x y hx hy hm
  let E : V := ⟨false,x,y⟩
  let O : V := ⟨true,x,y⟩
  change Walk a b (label E) E (rep (label E))
  by_cases mx : marked x
  · by_cases my : marked y
    · have hrep : rep (label E) = E := by
        simp [E,rep,label,←marked_seg x mx,←marked_seg y my]
      rw [hrep]
      exact Walk.refl ke rfl
    · obtain ⟨hp,hs⟩ := unmarked_prev y my
      have heq : label ⟨false,x,y-1⟩ = label E := by simp [E,label,hs]
      have hoq : label O = label E := by simp [O,E,label,my]
      apply Walk.step ke rfl (Or.inl (same_edge a b x y hx hy))
      apply Walk.step ko hoq (Or.inr (prevY_edge a b x y hp hx hy))
      have h := even_walk a b x (y-1) hx (by omega) (Or.inl mx)
      rw [heq] at h
      exact h
  · have my := hm.resolve_left mx
    obtain ⟨hp,hs⟩ := unmarked_prev x mx
    have heq : label ⟨false,x-1,y⟩ = label E := by simp [E,label,hs]
    have hoq : label O = label E := by simp [O,E,label,mx]
    apply Walk.step ke rfl (Or.inl (same_edge a b x y hx hy))
    apply Walk.step ko hoq (Or.inr (prevX_edge a b x y hp hx hy))
    have h := even_walk a b (x-1) y (by omega) hy (Or.inr my)
    rw [heq] at h
    exact h
termination_by x+y
decreasing_by all_goals omega

theorem fiber_connected (a b : Nat) (v : V) (h:keep a b v) :
  Walk a b (label v) v (rep (label v)) := by
  rcases v with ⟨s,x,y⟩
  obtain ⟨⟨hx,hy⟩,hm⟩ := h
  cases s
  · exact even_walk a b x y hx hy hm
  · by_cases hmark : marked x ∧ marked y
    · have hrep : rep (label ⟨true,x,y⟩) = ⟨true,x,y⟩ := by
        simp [rep,label,hmark,←marked_seg x hmark.1,←marked_seg y hmark.2]
      rw [hrep]
      exact Walk.refl ⟨⟨hx,hy⟩,hm⟩ rfl
    · have heq : label ⟨false,x,y⟩=label ⟨true,x,y⟩ := by simp [label,hmark]
      apply Walk.step (odd_keep a b x y hx hy hm) rfl (Or.inr (same_edge a b x y hx hy))
      have h := even_walk a b x y hx hy hm
      rw [heq] at h
      exact h

-- Exact induced-minor model, with the three defining conditions:
-- nonempty connected fibers, no extra quotient edges, all target edges.
theorem rectangular_induced_minor (a b : Nat) (ha:6≤a) (hb:6≤b) :
  (∀ v, keep a b v → valid 3 3 (label v) ∧ Walk a b (label v) v (rep (label v))) ∧
  (∀ l, valid 3 3 l → keep a b (rep l) ∧ label (rep l)=l) ∧
  (∀ u v, keep a b u → keep a b v → adj a b u v → label u=label v ∨ smallAdj (label u) (label v)) ∧
  (∀ l k, smallAdj l k → ∃ u v, keep a b u ∧ keep a b v ∧ adj a b u v ∧ label u=l ∧ label v=k) := by
  refine ⟨?_,?_,?_,?_⟩
  · intro v h; exact ⟨label_valid v, fiber_connected a b v h⟩
  · intro l h; exact ⟨rep_keep a b ha hb l h,label_rep l h⟩
  · intro u v hu hv h
    rcases h with he | he
    · rcases edge_forward a b ha hb hu hv he with he | he
      · exact Or.inl he
      · exact Or.inr (Or.inl he)
    · rcases edge_forward a b ha hb hv hu he with he | he
      · exact Or.inl he.symm
      · exact Or.inr (Or.inr he)
  · intro l k h
    rcases h with he | he
    · obtain ⟨u,v,hu,hv,he,hl,hk⟩ := smallEdge_lift a b ha hb he
      exact ⟨u,v,hu,hv,Or.inl he,hl,hk⟩
    · obtain ⟨u,v,hu,hv,he,hk,hl⟩ := smallEdge_lift a b ha hb he
      exact ⟨v,u,hv,hu,Or.inr he,hl,hk⟩

#print axioms edge_forward
#print axioms smallEdge_lift
#print axioms rep_keep
#print axioms fiber_connected
#print axioms rectangular_induced_minor

end RectHaar80
