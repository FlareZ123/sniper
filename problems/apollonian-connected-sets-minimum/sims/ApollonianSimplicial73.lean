import Std

namespace A73
universe u
variable {V : Type u}

/-- Finite walk closure; repeated vertices are allowed. -/
inductive Walk (E : V → V → Prop) : V → V → Prop where
  | nil (x : V) : Walk E x x
  | cons {x y z : V} : E x y → Walk E y z → Walk E x z

namespace Walk
 theorem append {E : V → V → Prop} {x y z : V}
    (p : Walk E x y) (q : Walk E y z) : Walk E x z := by
  induction p with
  | nil => exact q
  | cons e _ ih => exact .cons e (ih q)

 theorem map {E F : V → V → Prop} (f : V → V)
    (h : ∀ a b, E a b → Walk F (f a) (f b)) {x y : V}
    (p : Walk E x y) : Walk F (f x) (f y) := by
  induction p with
  | nil => exact .nil _
  | @cons a b c e p ih => exact append (h a b e) ih
end Walk

def Restrict (E : V → V → Prop) (S : V → Prop) : V → V → Prop :=
  fun a b => E a b ∧ S a ∧ S b

def Conn (E : V → V → Prop) (S : V → Prop) : Prop :=
  ∀ a b, S a → S b → Walk (Restrict E S) a b

def Erase (S : V → Prop) (v : V) : V → Prop := fun a => S a ∧ a ≠ v

def Simplicial (E : V → V → Prop) (v : V) : Prop :=
  ∀ a b, E v a → E v b → a ≠ b → E a b

def Symm (E : V → V → Prop) : Prop := ∀ a b, E a b → E b a

def Irrefl (E : V → V → Prop) : Prop := ∀ a, ¬ E a a

def collapse [DecidableEq V] (v r a : V) : V := if a = v then r else a

/-- Collapse all occurrences of the deleted simplicial vertex onto one selected
neighbor. Each walk edge becomes an edge or a stationary step in the induced
subgraph on the remaining selected vertices. -/
theorem collapse_edge [DecidableEq V] {E : V → V → Prop} {S : V → Prop}
    {v r a b : V} (hsym : Symm E) (hc : Simplicial E v)
    (hr : Erase S v r) (hev : E v r) (h : Restrict E S a b) :
    Walk (Restrict E (Erase S v)) (collapse v r a) (collapse v r b) := by
  obtain ⟨hab, ha, hb⟩ := h
  by_cases hav : a = v
  · subst a
    by_cases hbv : b = v
    · subst b
      exact .nil _
    · simp [collapse, hbv]
      by_cases hrb : r = b
      · subst b
        exact .nil _
      · exact .cons ⟨hc r b hev hab hrb, hr, ⟨hb,hbv⟩⟩ (.nil _)
  · by_cases hbv : b = v
    · subst b
      simp [collapse, hav]
      by_cases har : a = r
      · subst a
        exact .nil _
      · exact .cons ⟨hc a r (hsym a v hab) hev har, ⟨ha,hav⟩, hr⟩ (.nil _)
    · simp [collapse, hav, hbv]
      exact .cons ⟨hab, ⟨ha,hav⟩, ⟨hb,hbv⟩⟩ (.nil _)

/-- Removing a simplicial vertex from a connected selected set containing a
selected neighbor preserves connectivity. -/
theorem erase_conn [DecidableEq V] {E : V → V → Prop} {S : V → Prop}
    {v r : V} (hsym : Symm E) (hc : Simplicial E v)
    (hr : Erase S v r) (hev : E v r) (hconn : Conn E S) : Conn E (Erase S v) := by
  intro a b ha hb
  have p := hconn a b ha.1 hb.1
  have p' := Walk.map (collapse v r)
    (fun _ _ h => collapse_edge hsym hc hr hev h) p
  simpa [collapse, ha.2, hb.2] using p'

/-- A nontrivial selected connected set containing v contains a neighbor of v. -/
theorem selected_neighbor {E : V → V → Prop} {S : V → Prop} {v w : V}
    (hirr : Irrefl E) (hv : S v) (hw : Erase S v w) (hconn : Conn E S) :
    ∃ r, Erase S v r ∧ E v r := by
  have p := hconn v w hv hw.1
  cases p with
  | nil => exact False.elim (hw.2 rfl)
  | cons h tail =>
    obtain ⟨he, _, hy⟩ := h
    exact ⟨_, ⟨hy, fun h => hirr v (h ▸ he)⟩, he⟩

/-- The converse holds without simpliciality: attach v to a connected induced
set by at least one selected neighbor. -/
theorem attach_conn {E : V → V → Prop} {S : V → Prop} {v r : V}
    (hsym : Symm E) (hv : S v) (hr : Erase S v r) (hev : E v r)
    (hconn : Conn E (Erase S v)) : Conn E S := by
  have lift : ∀ a b, Restrict E (Erase S v) a b → Walk (Restrict E S) a b := by
    intro a b h
    exact .cons ⟨h.1,h.2.1.1,h.2.2.1⟩ (.nil _)
  have subwalk : ∀ a b, Erase S v a → Erase S v b → Walk (Restrict E S) a b := by
    intro a b ha hb
    exact Walk.map id lift (hconn a b ha hb)
  intro a b ha hb
  by_cases hav : a = v
  · subst a
    by_cases hbv : b = v
    · subst b; exact .nil _
    · exact .cons ⟨hev,hv,hr.1⟩ (subwalk r b hr ⟨hb,hbv⟩)
  · by_cases hbv : b = v
    · subst b
      exact Walk.append (subwalk a r ⟨ha,hav⟩ hr) (.cons ⟨hsym v r hev,hr.1,hv⟩ (.nil _))
    · exact subwalk a b ⟨ha,hav⟩ ⟨hb,hbv⟩

/-- Exact graph-semantic equivalence used in the connected-set deletion count.
Nontriviality prevents the singleton case from being silently counted. -/
theorem simplicial_delete_iff [DecidableEq V] {E : V → V → Prop} {S : V → Prop}
    {v w : V} (hsym : Symm E) (hirr : Irrefl E) (hc : Simplicial E v)
    (hv : S v) (hw : Erase S v w) :
    Conn E S ↔ Conn E (Erase S v) ∧ (∃ r, Erase S v r ∧ E v r) := by
  constructor
  · intro hconn
    obtain ⟨r, hr, hev⟩ := selected_neighbor hirr hv hw hconn
    exact ⟨erase_conn hsym hc hr hev hconn, ⟨r,hr,hev⟩⟩
  · rintro ⟨hconn, r, hr, hev⟩
    exact attach_conn hsym hv hr hev hconn

#print axioms simplicial_delete_iff
end A73
