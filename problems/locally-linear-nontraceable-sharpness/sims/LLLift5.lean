import Std
namespace LLLift
variable {V : Type} (R : V → V → Prop)

def From (a : V) : List V → Prop
  | [] => True
  | b::t => R a b ∧ From b t

def Chain : List V → Prop
  | [] => True
  | a::t => From R a t

theorem from_tail (a b : V) (q post : List V)
    (h : From R a (q ++ [b])) (hp : From R b post) :
    From R a (q ++ b :: post) := by
  induction q generalizing a with
  | nil => exact ⟨h.1, hp⟩
  | cons c t ih => exact ⟨h.1, ih c h.2⟩

theorem from_extract (a b : V) (pre post : List V)
    (h : From R a (pre ++ b :: post)) : From R b post := by
  induction pre generalizing a with
  | nil => exact h.2
  | cons c t ih => exact ih c h.2

theorem chain_extract (b : V) (pre post : List V)
    (h : Chain R (pre ++ b :: post)) : From R b post := by
  cases pre with
  | nil => exact h
  | cons a t => exact from_extract R a b t post h

theorem from_replace (a b : V) (pre old new : List V)
    (h : From R a (pre ++ b :: old)) (hn : From R b new) :
    From R a (pre ++ b :: new) := by
  induction pre generalizing a with
  | nil => exact ⟨h.1, hn⟩
  | cons c t ih => exact ⟨h.1, ih c h.2⟩

theorem chain_replace (b : V) (pre old new : List V)
    (h : Chain R (pre ++ b :: old)) (hn : From R b new) :
    Chain R (pre ++ b :: new) := by
  cases pre with
  | nil => exact hn
  | cons a t => exact from_replace R a b t old new h hn

theorem chain_mono {S : V → V → Prop} (h : ∀ a b, R a b → S a b) (p : List V) :
    Chain R p → Chain S p := by
  have hf : ∀ (a : V) (t : List V), From R a t → From S a t := by
    intro a t
    induction t generalizing a with
    | nil => intro _; trivial
    | cons b t ih => intro hp; exact ⟨h a b hp.1, ih b hp.2⟩
  cases p with
  | nil => intro _; trivial
  | cons a t => exact hf a t

/-- A fresh path from a to b may replace one interior vertex w in a path.
    Membership and nodup conditions are proved separately below. -/
theorem chain_middle (pre post q : List V) (a w b : V)
    (h : Chain R (pre ++ a :: w :: b :: post))
    (hq : From R a (q ++ [b])) :
    Chain R (pre ++ a :: (q ++ b :: post)) := by
  have hb : From R b post := chain_extract R b (pre ++ [a,w]) post (by simpa using h)
  exact chain_replace R a pre (w :: b :: post) (q ++ b :: post) h (from_tail R a b q post hq hb)

/-- A fresh path may replace the first vertex, attached only at the retained endpoint b. -/
theorem chain_first (q post : List V) (w b : V)
    (h : Chain R (w :: b :: post)) (hq : Chain R (q ++ [b])) :
    Chain R (q ++ b :: post) := by
  have hb : From R b post := h.2
  cases q with
  | nil => exact hb
  | cons a t => exact from_tail R a b t post hq hb

/-- A fresh path may replace the last vertex, attached only at the retained endpoint a. -/
theorem chain_last (pre q : List V) (a w : V)
    (h : Chain R (pre ++ [a,w])) (hq : From R a q) :
    Chain R (pre ++ a :: q) :=
  chain_replace R a pre [w] q h hq

/-- Generic replacement of a segment of a simple path by a disjoint list. -/
theorem nodup_splice (pre post q : List V) (w : V)
    (h : (pre ++ w :: post).Nodup) (hq : q.Nodup)
    (hd : ∀ v ∈ q, v ∉ pre ++ post) :
    (pre ++ q ++ post).Nodup := by
  have hp := List.nodup_append.mp h
  have hpost := (List.nodup_cons.mp hp.2.1).2
  apply List.nodup_append.mpr
  refine ⟨List.nodup_append.mpr ⟨hp.1, hq, ?_⟩, hpost, ?_⟩
  · intro a ha b hb he
    subst b
    exact hd a hb (List.mem_append.mpr (Or.inl ha))
  · intro a ha b hb he
    subst b
    rcases List.mem_append.mp ha with hpre | hq'
    · exact hp.2.2 a hpre a (List.mem_cons_of_mem _ hb) rfl
    · exact hd a hq' (List.mem_append.mpr (Or.inr hb))

/-- Exact vertex-set accounting for a splice; the replaced vertex is removed. -/
theorem mem_splice (pre post q : List V) (w v : V)
    (hw : v ≠ w) :
    v ∈ pre ++ q ++ post ↔ v ∈ q ∨ v ∈ pre ++ w :: post := by
  simp only [List.mem_append, List.mem_cons]
  grind

/-- The mask criterion in the census for two missing edges is precisely a matching:
    a,b are the two distinct edges, and each occurs at a possible endpoint. -/
theorem two_endpoint_match (aL aR bL bR : Prop)
    (hl : aL ∨ bL) (hr : aR ∨ bR)
    (ha : aL ∨ aR) (hb : bL ∨ bR) :
    (aL ∧ bR) ∨ (bL ∧ aR) := by
  grind

#print axioms chain_middle
#print axioms chain_first
#print axioms chain_last
#print axioms nodup_splice
#print axioms mem_splice
#print axioms two_endpoint_match
end LLLift
