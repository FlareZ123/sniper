import Std

/-! Core finite-word compression lemma used in the fixed-bottom obstruction
    theorem. The outer permutation interval and duplicated-block theorem are
    mathematical dependencies, not modeled in this file. -/
namespace SeparableCompression83

open List

def Ordered (s : Bool) (x y : Int) : Prop := if s then x < y else y < x

def Separated (s : Bool) (a b : List Int) : Prop :=
  ∀ x ∈ a, ∀ y ∈ b, Ordered s x y

def Cut (s : Bool) (w : List Int) : Prop :=
  ∃ a b : List Int, a ≠ [] ∧ b ≠ [] ∧ w = a ++ b ∧ Separated s a b

theorem opposite_order (s : Bool) (x y : Int) :
    Ordered s x y → ¬ Ordered (!s) x y := by
  cases s <;> simp [Ordered] <;> omega

theorem cut_endpoints {s : Bool} {w : List Int} (hw : w ≠ []) (h : Cut s w) :
    Ordered s (w.head hw) (w.getLast hw) := by
  obtain ⟨a,b,ha,hb,rfl,hab⟩ := h
  rw [List.head_append_of_ne_nil ha, List.getLast_append_of_ne_nil _ hb]
  exact hab (a.head ha) (List.head_mem ha) (b.getLast hb) (List.getLast_mem hb)

theorem cut_not_opposite {s : Bool} {w : List Int} (h : Cut s w) : ¬ Cut (!s) w := by
  intro h'
  have hw : w ≠ [] := by
    obtain ⟨a,b,ha,_,rfl,_⟩ := h
    simp [ha]
  exact opposite_order s _ _ (cut_endpoints hw h) (cut_endpoints hw h')

theorem sep_sublist {s : Bool} {a b u v : List Int} (hab : Separated s a b)
    (hu : u <+ a) (hv : v <+ b) : Separated s u v := by
  intro x hx y hy
  exact hab x (hu.subset hx) y (hv.subset hy)

theorem selected_cut {s : Bool} {a b u v : List Int} (hab : Separated s a b)
    (hu : u <+ a) (hv : v <+ b) (hnu : u ≠ []) (hnv : v ≠ []) : Cut s (u ++ v) :=
  ⟨u,v,hnu,hnv,rfl,sep_sublist hab hu hv⟩

-- A proper sublist can be augmented by exactly one letter without moving its old letters.
theorem extend_one {α : Type} {u a : List α} (h : u <+ a)
    (hlt : u.length < a.length) :
    ∃ v, u <+ v ∧ v <+ a ∧ v.length = u.length + 1 := by
  induction h with
  | slnil => simp at hlt
  | @cons u a x h _ =>
    exact ⟨x :: u, (List.Sublist.refl u).cons x, h.cons_cons x, by simp⟩
  | @cons_cons u a x h ih =>
    have hlt' : u.length < a.length := by simpa using hlt
    obtain ⟨v,hu,hv,hlen⟩ := ih hlt'
    exact ⟨x :: v, hu.cons_cons x, hv.cons_cons x, by simp [hlen]⟩

theorem nonempty_extension {α : Type} {u a : List α} (ha : a ≠ []) (hu : u <+ a) :
    ∃ v, u <+ v ∧ v <+ a ∧ v ≠ [] ∧ v.length = max 1 u.length := by
  by_cases h : u = []
  · subst u
    obtain ⟨x,xs,rfl⟩ := List.exists_cons_of_ne_nil ha
    exact ⟨[x],List.nil_sublist _,(List.nil_sublist xs).cons_cons x,by simp,by simp⟩
  · have hlen : 1 ≤ u.length := by
      cases u <;> simp_all
    exact ⟨u,List.Sublist.refl u,hu,h,by omega⟩

/-- The selected sublists together have length at most two. We can enlarge
    them to exactly three letters, retaining all original selected letters,
    meeting both nonempty opposite-signed factors. -/
theorem triple_extension {s : Bool} {a b u v : List Int}
    (ha : a ≠ []) (hb : b ≠ []) (hab : Separated s a b)
    (hu : u <+ a) (hv : v <+ b)
    (hsmall : u.length + v.length ≤ 2) (hbig : 3 ≤ a.length + b.length) :
    ∃ U V, u <+ U ∧ v <+ V ∧ U <+ a ∧ V <+ b ∧
      U ≠ [] ∧ V ≠ [] ∧ U.length + V.length = 3 ∧ ¬ Cut (!s) (U ++ V) := by
  obtain ⟨u',huu',hu'a,hnu',hlu'⟩ := nonempty_extension ha hu
  obtain ⟨v',hvv',hv'b,hnv',hlv'⟩ := nonempty_extension hb hv
  have hposU : 1 ≤ u'.length := by omega
  have hposV : 1 ≤ v'.length := by omega
  have hsum : u'.length + v'.length ≤ 3 := by omega
  by_cases heq : u'.length + v'.length = 3
  · exact ⟨u',v',huu',hvv',hu'a,hv'b,hnu',hnv',heq,
      cut_not_opposite (selected_cut hab hu'a hv'b hnu' hnv')⟩
  have hcapU := hu'a.length_le
  have hcapV := hv'b.length_le
  have hspace : u'.length < a.length ∨ v'.length < b.length := by omega
  rcases hspace with hspace | hspace
  · obtain ⟨U,hu'U,hUa,hUlen⟩ := extend_one hu'a hspace
    have hU : U ≠ [] := by intro h; simp [h] at hUlen
    exact ⟨U,v',huu'.trans hu'U,hvv',hUa,hv'b,hU,hnv',by omega,
      cut_not_opposite (selected_cut hab hUa hv'b hU hnv')⟩
  · obtain ⟨V,hv'V,hVb,hVlen⟩ := extend_one hv'b hspace
    have hV : V ≠ [] := by intro h; simp [h] at hVlen
    exact ⟨u',V,huu',hvv'.trans hv'V,hu'a,hVb,hnu',hV,by omega,
      cut_not_opposite (selected_cut hab hu'a hVb hnu' hV)⟩

/-- A selected word admitting a cut opposite to the two ambient factors
    lies entirely in one factor. One letter from the other factor suffices
    to make it indecomposable in its old sign. -/
theorem singleton_extension {s : Bool} {a b u v : List Int}
    (ha : a ≠ []) (hb : b ≠ []) (hab : Separated s a b)
    (hu : u <+ a) (hv : v <+ b)
    (hlarge : 3 ≤ u.length + v.length) (hcut : Cut (!s) (u ++ v)) :
    ∃ U V, u <+ U ∧ v <+ V ∧ U <+ a ∧ V <+ b ∧
      U.length + V.length = u.length + v.length + 1 ∧
      ¬ Cut (!s) (U ++ V) ∧
      ((u = [] ∧ U.length = 1 ∧ V = v) ∨ (v = [] ∧ V.length = 1 ∧ U = u)) := by
  by_cases h : u = []
  · subst u
    obtain ⟨x,xs,rfl⟩ := List.exists_cons_of_ne_nil ha
    have hUa : [x] <+ x :: xs := (List.nil_sublist xs).cons_cons x
    have hnv : v ≠ [] := by intro h; simp [h] at hlarge
    refine ⟨[x],v,List.nil_sublist _,List.Sublist.refl _,hUa,hv,by simp [Nat.add_comm],?_,Or.inl ⟨rfl,rfl,rfl⟩⟩
    exact cut_not_opposite (selected_cut hab hUa hv (by simp) hnv)
  · have h' : v = [] := by
      by_cases hvn : v = []
      · exact hvn
      · exact False.elim (cut_not_opposite (selected_cut hab hu hv h hvn) hcut)
    subst v
    obtain ⟨x,xs,rfl⟩ := List.exists_cons_of_ne_nil hb
    have hVb : [x] <+ x :: xs := (List.nil_sublist xs).cons_cons x
    refine ⟨u,[x],List.Sublist.refl _,List.nil_sublist _,hu,hVb,by simp,?_,Or.inr ⟨rfl,rfl,rfl⟩⟩
    exact cut_not_opposite (selected_cut hab hu hVb h (by simp))

/-- Complete local bounded-copy lemma. The original selected positions
    survive, and the new length is at least three, at most max(3,old+1). -/
theorem bounded_copy {s : Bool} {a b u v : List Int}
    (ha : a ≠ []) (hb : b ≠ []) (hab : Separated s a b)
    (hu : u <+ a) (hv : v <+ b) (hbig : 3 ≤ a.length + b.length) :
    ∃ U V, u <+ U ∧ v <+ V ∧ U <+ a ∧ V <+ b ∧
      3 ≤ U.length + V.length ∧
      U.length + V.length ≤ max 3 (u.length + v.length + 1) ∧
      ¬ Cut (!s) (U ++ V) := by
  by_cases hsmall : u.length + v.length ≤ 2
  · obtain ⟨U,V,h1,h2,h3,h4,_,_,h5,h6⟩ := triple_extension ha hb hab hu hv hsmall hbig
    exact ⟨U,V,h1,h2,h3,h4,by omega,by omega,h6⟩
  · have hlarge : 3 ≤ u.length + v.length := by omega
    by_cases hcut : Cut (!s) (u ++ v)
    · obtain ⟨U,V,h1,h2,h3,h4,h5,h6,_⟩ := singleton_extension ha hb hab hu hv hlarge hcut
      exact ⟨U,V,h1,h2,h3,h4,by omega,by omega,h6⟩
    · exact ⟨u,v,List.Sublist.refl _,List.Sublist.refl _,hu,hv,hlarge,by omega,hcut⟩

#print axioms triple_extension
#print axioms singleton_extension
#print axioms bounded_copy

end SeparableCompression83
