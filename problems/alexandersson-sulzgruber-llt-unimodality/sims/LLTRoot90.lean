import Std

namespace LLTRoot90

variable {V : Type}

inductive Reach (E : V → V → Prop) : V → V → Prop
  | refl (a : V) : Reach E a a
  | snoc {a b c : V} : Reach E a b → E b c → Reach E a c

/-- Along a selected-edge path, the block index is nondecreasing. -/
theorem reach_mono {E : V → V → Prop} (f : V → Nat)
    (hm : ∀ a b, E a b → f a ≤ f b) {a b : V} (h : Reach E a b) : f a ≤ f b := by
  induction h with
  | refl => exact Nat.le_refl _
  | @snoc b c hab hbc ih => exact Nat.le_trans ih (hm b c hbc)

/-- Equal-block endpoints force the entire path to stay in that block. -/
theorem same_block_path {E : V → V → Prop} (f : V → Nat)
    (hm : ∀ a b, E a b → f a ≤ f b) {a b : V} (h : Reach E a b)
    (he : f a = f b) : Reach (fun x y => E x y ∧ f x = f y) a b := by
  induction h with
  | refl => exact .refl _
  | @snoc b c hab hbc ih =>
    have h1 := reach_mono f hm hab
    have h2 := hm b c hbc
    have h3 : f a = f b := by omega
    have h4 : f b = f c := by omega
    exact .snoc (ih h3) ⟨hbc,h4⟩

/-- No incoming edge in the block means no strict predecessor there. -/
theorem zero_incoming_minimal {E : V → V → Prop} (f : V → Nat)
    (hm : ∀ a b, E a b → f a ≤ f b) (v : V)
    (hz : ∀ u, f u = f v → ¬ E u v) :
    ∀ u, f u = f v → Reach E u v → u = v := by
  intro u he hr
  have hh := same_block_path f hm hr he
  cases hh with
  | refl => rfl
  | @snoc b c hab hbc => exact False.elim (hz b hbc.2 hbc.1)

/-- In a DAG with a topological rank, if every other vertex in a block has
an internal incoming selected edge, its root reaches the whole block. -/
theorem root_reaches {E : V → V → Prop} (rank f : V → Nat) (r : V)
    (hrank : ∀ a b, E a b → rank a < rank b)
    (hp : ∀ v, f v = f r → v ≠ r → ∃ u, f u = f v ∧ E u v)
    (v : V) (hv : f v = f r) : Reach E r v := by
  classical
  by_cases he : v = r
  · subst v; exact .refl r
  · obtain ⟨u,hfu,huv⟩ := hp v hv he
    have hlt : rank u < rank v := hrank u v huv
    exact .snoc (root_reaches rank f r hrank hp u (hfu.trans hv)) huv
termination_by rank v

/-- Conversely a root reaching every same-block vertex implies every
nonroot has an incoming internal edge, using order preservation. -/
theorem root_reaches_parent {E : V → V → Prop} (f : V → Nat) (r : V)
    (hm : ∀ a b, E a b → f a ≤ f b)
    (hr : ∀ v, f v = f r → Reach E r v) :
    ∀ v, f v = f r → v ≠ r → ∃ u, f u = f v ∧ E u v := by
  intro v hv hn
  have h := same_block_path f hm (hr v hv) hv.symm
  cases h with
  | refl => exact False.elim (hn rfl)
  | @snoc b c hab hbc => exact ⟨b,hbc.2,hbc.1⟩

/-- Exact block criterion used by the coefficient factorization. -/
theorem root_criterion {E : V → V → Prop} (rank f : V → Nat) (r : V)
    (hrank : ∀ a b, E a b → rank a < rank b)
    (hm : ∀ a b, E a b → f a ≤ f b) :
    (∀ v, f v = f r → Reach E r v) ↔
    (∀ v, f v = f r → v ≠ r → ∃ u, f u = f v ∧ E u v) := by
  constructor
  · exact root_reaches_parent f r hm
  · intro hp v hv
    exact root_reaches rank f r hrank hp v hv

/-- A global source is necessarily a minimal element in its fiber. Two
such sources cannot share a block with a least element. -/
theorem sources_separated {E : V → V → Prop} (f : V → Nat) (a b : V)
    (ha : ∀ u, ¬ E u a) (hb : ∀ u, ¬ E u b) (hne : a ≠ b)
    (hm : ∀ u v, E u v → f u ≤ f v)
    (hroot : ∀ v, ∃ r, f r = f v ∧ ∀ u, f u = f v → Reach E r u) :
    f a ≠ f b := by
  intro hab
  obtain ⟨r,hra,hr⟩ := hroot a
  have H1 := zero_incoming_minimal f hm a (fun u _ => ha u) r hra (hr a rfl)
  have H2 := zero_incoming_minimal f hm b (fun u _ => hb u) r (hra.trans hab) (hr b hab.symm)
  exact hne (H1.symm.trans H2)

#print axioms reach_mono
#print axioms same_block_path
#print axioms zero_incoming_minimal
#print axioms root_reaches
#print axioms root_reaches_parent
#print axioms root_criterion
#print axioms sources_separated
end LLTRoot90
