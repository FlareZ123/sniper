import Std
namespace GeodesicHalfSquare32
universe u v
variable {A : Type u} {B : Type v}

/-- A length-k walk in a relation. Length is the number of edges. -/
inductive Walk (adj : A → A → Prop) : Nat → A → A → Prop where
  | nil (x : A) : Walk adj 0 x x
  | cons {k x y z} : adj x y → Walk adj k y z → Walk adj (k+1) x z

/-- Each constructor takes two actual bipartite edges through one column.
    Consecutive rows are permitted to agree, so arbitrary walks are covered. -/
inductive RowWalk (inc : A → B → Prop) : Nat → A → A → Prop where
  | nil (x : A) : RowWalk inc 0 x x
  | cons {k x y z b} : inc x b → inc y b → RowWalk inc k y z → RowWalk inc (k+1) x z

def HalfAdj (inc : A → B → Prop) (x y : A) : Prop :=
  x ≠ y ∧ ∃ b, inc x b ∧ inc y b

theorem lift_walk {inc : A → B → Prop} {k : Nat} {x y : A}
    (h : Walk (HalfAdj inc) k x y) : RowWalk inc k x y := by
  induction h with
  | nil x => exact .nil x
  | cons e _ ih =>
    obtain ⟨_, b, hx, hy⟩ := e
    exact .cons hx hy ih

theorem project_walk {inc : A → B → Prop} {k : Nat} {x y : A}
    (h : RowWalk inc k x y) : ∃ j ≤ k, Walk (HalfAdj inc) j x y := by
  induction h with
  | nil x => exact ⟨0, Nat.le_refl _, .nil x⟩
  | @cons k x y z b hx hy _ ih =>
    obtain ⟨j, hle, hw⟩ := ih
    by_cases hxy : x = y
    · subst y
      exact ⟨j, by omega, hw⟩
    · exact ⟨j+1, by omega, .cons ⟨hxy,b,hx,hy⟩ hw⟩

def Shortest (adj : A → A → Prop) (k : Nat) (x y : A) : Prop :=
  Walk adj k x y ∧ ∀ j, Walk adj j x y → k ≤ j

def RowShortest (inc : A → B → Prop) (k : Nat) (x y : A) : Prop :=
  RowWalk inc k x y ∧ ∀ j, RowWalk inc j x y → k ≤ j

/-- Exact row-to-row distance factor of two: RowWalk counts two edges per step. -/
theorem distance_correspondence (inc : A → B → Prop) (k : Nat) (x y : A) :
    Shortest (HalfAdj inc) k x y ↔ RowShortest inc k x y := by
  constructor
  · intro ⟨h, minimal⟩
    refine ⟨lift_walk h, ?_⟩
    intro j w
    obtain ⟨l, hj, hl⟩ := project_walk w
    exact Nat.le_trans (minimal l hl) hj
  · intro ⟨h, minimal⟩
    obtain ⟨j, hj, w⟩ := project_walk h
    have he : j = k := Nat.le_antisymm hj (minimal j (lift_walk w))
    subst j
    exact ⟨w, fun l h => minimal l (lift_walk h)⟩

/-- A row-to-column walk of 2k+1 edges, with its final support row explicit. -/
def RowColumnWalk (inc : A → B → Prop) (k : Nat) (x : A) (b : B) : Prop :=
  ∃ y, RowWalk inc k x y ∧ inc y b

/-- A column-to-column walk of 2k+2 edges (for distinct endpoints). -/
def ColumnWalk (inc : A → B → Prop) (k : Nat) (b c : B) : Prop :=
  ∃ x y, inc x b ∧ RowWalk inc k x y ∧ inc y c

/-- The extension of a shortest row trace to a specified column is geodesic
    exactly when no support row of the column is closer to the opposite end. -/
theorem endpoint_extension (inc : A → B → Prop) (k : Nat) (x y : A) (b : B)
    (trace : Shortest (HalfAdj inc) k x y) (hy : inc y b) :
    (RowColumnWalk inc k x b ∧ ∀ j, RowColumnWalk inc j x b → k ≤ j) ↔
    (∀ z, inc z b → ∀ j, Walk (HalfAdj inc) j x z → k ≤ j) := by
  constructor
  · intro h z hz j w
    exact h.2 j ⟨z,lift_walk w,hz⟩
  · intro h
    refine ⟨⟨y,lift_walk trace.1,hy⟩, ?_⟩
    intro j ⟨z,w,hz⟩
    obtain ⟨l,hle,hw⟩ := project_walk w
    exact Nat.le_trans (h z hz l hw) hle

/-- Two-column extension has the same condition on every cross-support pair. -/
theorem double_extension (inc : A → B → Prop) (k : Nat) (x y : A) (b c : B)
    (trace : Shortest (HalfAdj inc) k x y) (hx : inc x b) (hy : inc y c) :
    (ColumnWalk inc k b c ∧ ∀ j, ColumnWalk inc j b c → k ≤ j) ↔
    (∀ z w, inc z b → inc w c → ∀ j, Walk (HalfAdj inc) j z w → k ≤ j) := by
  constructor
  · intro h z w hz hw j p
    exact h.2 j ⟨z,w,hz,lift_walk p,hw⟩
  · intro h
    refine ⟨⟨x,y,hx,lift_walk trace.1,hy⟩, ?_⟩
    intro j ⟨z,w,hz,p,hw⟩
    obtain ⟨l,hle,hl⟩ := project_walk p
    exact Nat.le_trans (h z w hz hw l hl) hle

/-- Every surviving row pair has precisely the same shared-column adjacency. -/
theorem induced_half_square (inc : A → B → Prop) (keep : A → Prop)
    (x y : {a : A // keep a}) :
    HalfAdj (fun (z : {a : A // keep a}) b => inc z.val b) x y ↔
      HalfAdj inc x.val y.val := by
  constructor
  · intro ⟨hne,h⟩
    exact ⟨fun hxy => hne (Subtype.ext hxy),h⟩
  · intro ⟨hne,h⟩
    exact ⟨fun hxy => hne (congrArg Subtype.val hxy),h⟩

/-- A set of edges is represented by a list; a column covers its listed edges.
    Pairwise incompatibility means no column covers two different marked edges. -/
theorem packing_bound {E : Type u} (edges : List E) (columns : List (List E))
    (nd : edges.Nodup)
    (covered : ∀ e ∈ edges, ∃ c ∈ columns, e ∈ c)
    (incompatible : ∀ e ∈ edges, ∀ f ∈ edges, e ≠ f →
       ∀ c ∈ columns, ¬ (e ∈ c ∧ f ∈ c)) :
    edges.length ≤ columns.length := by
  induction edges generalizing columns with
  | nil => simp
  | cons e es ih =>
    obtain ⟨c,hc,he⟩ := covered e (by simp)
    obtain ⟨l,r,hr⟩ := List.append_of_mem hc
    subst columns
    have hne := (List.nodup_cons.mp nd).1
    have cv : ∀ f ∈ es, ∃ d ∈ l++r, f ∈ d := by
      intro f hf
      obtain ⟨d,hd,hfd⟩ := covered f (by simp [hf])
      have hdc : d ≠ c := by
        intro h
        subst d
        exact incompatible e (by simp) f (by simp [hf]) (fun h => hne (h ▸ hf)) c (by simp) ⟨he,hfd⟩
      have hm : d ∈ l++r := by
        simp only [List.mem_append, List.mem_cons] at hd ⊢
        rcases hd with h | h | h
        · exact Or.inl h
        · exact False.elim (hdc h)
        · exact Or.inr h
      exact ⟨d,hm,hfd⟩
    have hp : ∀ f ∈ es, ∀ g ∈ es, f ≠ g → ∀ d ∈ l++r, ¬ (f ∈ d ∧ g ∈ d) := by
      intro f hf g hg hfg d hd
      apply incompatible f (by simp [hf]) g (by simp [hg]) hfg d
      simp only [List.mem_append, List.mem_cons] at hd ⊢
      rcases hd with h | h
      · exact Or.inl h
      · exact Or.inr (Or.inr h)
    have h := ih (l++r) (List.nodup_cons.mp nd).2 cv hp
    simp only [List.length_append,List.length_cons] at h ⊢
    omega

def Clique (adj : A → A → Prop) (s : List A) : Prop :=
  ∀ x ∈ s, ∀ y ∈ s, x ≠ y → adj x y

def Closed (adj : A → A → Prop) (x y : A) : Prop := x = y ∨ adj x y

/-- Co-coverability necessarily puts both endpoints in the two closed
    neighborhoods. This is the exact relation used by the greedy packing. -/
theorem co_cover_necessary (adj : A → A → Prop) (s : List A)
    (cl : Clique adj s) (x y z w : A)
    (hx : x ∈ s) (hy : y ∈ s) (hz : z ∈ s) (hw : w ∈ s) :
    (Closed adj x z ∧ Closed adj y z) ∧ (Closed adj x w ∧ Closed adj y w) := by
  have h : ∀ a ∈ s, ∀ b ∈ s, Closed adj a b := by
    intro a ha b hb
    by_cases eq : a = b
    · exact Or.inl eq
    · exact Or.inr (cl a ha b hb eq)
  exact ⟨⟨h x hx z hz,h y hy z hz⟩,⟨h x hx w hw,h y hy w hw⟩⟩

#print axioms lift_walk
#print axioms project_walk
#print axioms distance_correspondence
#print axioms endpoint_extension
#print axioms double_extension
#print axioms induced_half_square
#print axioms packing_bound
#print axioms co_cover_necessary
end GeodesicHalfSquare32
