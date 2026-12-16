import Std

namespace SparseThreshold55

variable {V : Type}

structure Data (V : Type) where
  anchor : V → Nat
  lo : V → Nat
  hi : V → Nat
  color : V → Nat

variable (d : Data V)

def Arc (x y : V) : Prop := d.anchor x < d.anchor y ∧ d.anchor y ≤ d.lo x

def First (x y : V) : Prop := Arc d x y ∧ d.color x ≠ d.color y

inductive Path (S : V → Prop) : V → V → Prop where
  | nil {x} : S x → Path S x x
  | cons {x y z} : S x → Arc d x y → Path S y z → Path S x z

abbrev Full (d : Data V) := Path d (fun _ => True)

theorem path_start {S : V → Prop} {x y : V} (h : Path d S x y) : S x := by
  cases h with
  | nil hx => exact hx
  | cons hx _ _ => exact hx

theorem path_end {S : V → Prop} {x y : V} (h : Path d S x y) : S y := by
  induction h with
  | nil hx => exact hx
  | cons _ _ _ ih => exact ih

theorem path_mono {S T : V → Prop} {x y : V}
    (h : Path d S x y) (hst : ∀ v, S v → T v) : Path d T x y := by
  induction h with
  | nil hx => exact .nil (hst _ hx)
  | cons hx hxy _ ih => exact .cons (hst _ hx) hxy ih

theorem path_append {S : V → Prop} {x y z : V}
    (h : Path d S x y) (k : Path d S y z) : Path d S x z := by
  induction h with
  | nil _ => exact k
  | cons hx hxy _ ih => exact .cons hx hxy (ih k)

theorem path_snoc {S : V → Prop} {x y z : V}
    (h : Path d S x y) (a : Arc d y z) (hz : S z) : Path d S x z :=
  path_append d h (.cons (path_end d h) a (.nil hz))

def Bad (S : V → Prop) : Prop :=
  ∃ x y z, S x ∧ First d x y ∧ Path d S y z ∧ d.hi x < d.lo z

-- U appears only after the first arc on a full forbidden path.
def Relevant (U : Nat) (v : V) : Prop :=
  ∃ x y z, d.hi x = U ∧ First d x y ∧ Full d y v ∧ Full d v z ∧ U < d.lo z

inductive Node (V : Type) where
  | source
  | sink
  | entry (x : V)
  | pin (U : Nat) (v : V)
  | pout (U : Nat) (v : V)

open Node

-- Crisp arcs are independent of S. Source gates and every path gate of a
-- vertex are present precisely when S holds on that vertex.
inductive Edge (S : V → Prop) : Node V → Node V → Prop where
  | sourceGate {x} : S x → Edge S source (.entry x)
  | firstArc {x y} : First d x y → Relevant d (d.hi x) y →
      Edge S (.entry x) (.pin (d.hi x) y)
  | pathGate {U v} : S v → Relevant d U v → Edge S (.pin U v) (.pout U v)
  | pathArc {U v w} : Arc d v w → Relevant d U v → Relevant d U w →
      Edge S (.pout U v) (.pin U w)
  | verticalIn {U W v} : U < W → Relevant d U v → Relevant d W v →
      Edge S (.pin U v) (.pin W v)
  | verticalOut {U W v} : U < W → Relevant d U v → Relevant d W v →
      Edge S (.pout U v) (.pout W v)
  | target {U v} : U < d.lo v → Relevant d U v → Edge S (.pout U v) sink
  | reset {U v} : Relevant d U v → Edge S (.pout U v) source

inductive Walk (S : V → Prop) : Node V → Node V → Prop where
  | nil {u} : Walk S u u
  | cons {u v w} : Edge d S u v → Walk S v w → Walk S u w

theorem walk_append {S : V → Prop} {u v w : Node V}
    (p : Walk d S u v) (q : Walk d S v w) : Walk d S u w := by
  induction p with
  | nil => exact q
  | cons e _ ih => exact .cons e (ih q)

theorem walk_snoc {S : V → Prop} {u v w : Node V}
    (p : Walk d S u v) (e : Edge d S v w) : Walk d S u w :=
  walk_append d p (.cons e .nil)

-- A pin may be reached even if its own gate has been deleted. All earlier
-- path vertices have already crossed retained gates. A pout is stricter.
def Invariant (S : V → Prop) : Node V → Prop
  | source => True
  | sink => Bad d S
  | .entry x => S x
  | .pin U v => ∃ x, S x ∧ d.hi x ≤ U ∧
      (First d x v ∨ ∃ y w, First d x y ∧ Path d S y w ∧ Arc d w v)
  | .pout U v => ∃ x y, S x ∧ d.hi x ≤ U ∧ First d x y ∧ Path d S y v

theorem edge_invariant {S : V → Prop} {u v : Node V}
    (e : Edge d S u v) (h : Invariant d S u) : Invariant d S v := by
  cases e with
  | sourceGate hx => exact hx
  | firstArc hf _ =>
      exact ⟨_, h, Nat.le_refl _, Or.inl hf⟩
  | pathGate hv _ =>
      rcases h with ⟨x, hx, hu, hf | ⟨y, w, hf, hp, hwv⟩⟩
      · exact ⟨x, _, hx, hu, hf, .nil hv⟩
      · exact ⟨x, y, hx, hu, hf, path_snoc d hp hwv hv⟩
  | pathArc ha _ _ =>
      rcases h with ⟨x, y, hx, hu, hf, hp⟩
      exact ⟨x, hx, hu, Or.inr ⟨y, _, hf, hp, ha⟩⟩
  | verticalIn huw _ _ =>
      rcases h with ⟨x, hx, hu, hp⟩
      exact ⟨x, hx, Nat.le_trans hu (Nat.le_of_lt huw), hp⟩
  | verticalOut huw _ _ =>
      rcases h with ⟨x, y, hx, hu, hf, hp⟩
      exact ⟨x, y, hx, Nat.le_trans hu (Nat.le_of_lt huw), hf, hp⟩
  | target hU _ =>
      rcases h with ⟨x, y, hx, hu, hf, hp⟩
      exact ⟨x, y, _, hx, hf, hp, Nat.lt_of_le_of_lt hu hU⟩
  | reset _ => exact True.intro

theorem walk_invariant {S : V → Prop} {u v : Node V}
    (p : Walk d S u v) (h : Invariant d S u) : Invariant d S v := by
  induction p with
  | nil => exact h
  | cons e _ ih => exact ih (edge_invariant d e h)

theorem cut_sound {S : V → Prop} (p : Walk d S source sink) : Bad d S :=
  walk_invariant d p True.intro

-- Every vertex of a retained forbidden path remains represented in its
-- original sparse layer. Realize the path without any vertical transitions.
theorem realize_path {S : V → Prop} {x y v z : V}
    (f : First d x y) (pre : Full d y v) (p : Path d S v z)
    (h : d.hi x < d.lo z) :
    Walk d S (.pin (d.hi x) v) (.pout (d.hi x) z) := by
  induction p with
  | nil hv =>
      have rel : Relevant d (d.hi x) _ := ⟨x, y, _, rfl, f, pre, .nil True.intro, h⟩
      exact .cons (.pathGate hv rel) .nil
  | @cons v w z hv ha p ih =>
      have relV : Relevant d (d.hi x) v :=
        ⟨x, y, z, rfl, f, pre, .cons True.intro ha (path_mono d p (fun _ _ => True.intro)), h⟩
      have preW : Full d y w := path_snoc d pre ha True.intro
      have relW : Relevant d (d.hi x) w :=
        ⟨x, y, z, rfl, f, preW, path_mono d p (fun _ _ => True.intro), h⟩
      exact .cons (.pathGate hv relV) (.cons (.pathArc ha relV relW) (ih preW h))

theorem cut_complete {S : V → Prop} (h : Bad d S) : Walk d S source sink := by
  rcases h with ⟨x, y, z, hx, hf, hp, hh⟩
  have allP : Full d y z := path_mono d hp (fun _ _ => True.intro)
  have relY : Relevant d (d.hi x) y := ⟨x, y, z, rfl, hf, .nil True.intro, allP, hh⟩
  have relZ : Relevant d (d.hi x) z := ⟨x, y, z, rfl, hf, allP, .nil True.intro, hh⟩
  exact .cons (.sourceGate hx) (.cons (.firstArc hf relY)
    (walk_snoc d (realize_path d hf (.nil True.intro) hp hh) (.target hh relZ)))

theorem exact_sparse_reduction {S : V → Prop} :
    Walk d S source sink ↔ Bad d S := ⟨cut_sound d, cut_complete d⟩

-- Pairwise linking of all gate endpoints of the same bundle, with crisp
-- edges alone: path-mode copies link upward, source-gate tail is source.
theorem link_path_path {S : V → Prop} {U W : Nat} {v : V}
    (h : U < W) (hu : Relevant d U v) (hw : Relevant d W v) :
    Edge d S (.pout U v) (.pout W v) := .verticalOut h hu hw

theorem link_path_source {S : V → Prop} {U : Nat} {v : V}
    (h : Relevant d U v) : Edge d S (.pout U v) source := .reset h

-- Backward threshold-profile DP: a whole tied-anchor group is processed
-- against the unchanged suffix.  These are the exact reach/source updates.
def High (S : V → Prop) (U : Nat) (v : V) : Prop :=
  ∃ z, Path d S v z ∧ U < d.lo z

def Extend (S G : V → Prop) (v : V) : Prop := S v ∨ G v

def BadAt (S : V → Prop) (x : V) : Prop :=
  S x ∧ ∃ y, First d x y ∧ High d S (d.hi x) y

theorem restrict_path {S G : V → Prop} {A : Nat} {x z : V}
    (hg : ∀ v, G v → d.anchor v = A)
    (p : Path d (Extend S G) x z) (ha : A < d.anchor x) : Path d S x z := by
  induction p with
  | nil hx =>
      apply Path.nil
      exact hx.elim id (fun h => False.elim (Nat.ne_of_gt ha (hg _ h)))
  | cons hx hxy _ ih =>
      have hs : S _ := hx.elim id (fun h => False.elim (Nat.ne_of_gt ha (hg _ h)))
      exact .cons hs hxy (ih (Nat.lt_trans ha hxy.1))

theorem old_high {S G : V → Prop} {A U : Nat} {x : V}
    (hg : ∀ v, G v → d.anchor v = A) (ha : A < d.anchor x) :
    High d (Extend S G) U x ↔ High d S U x := by
  constructor
  · rintro ⟨z, p, hh⟩
    exact ⟨z, restrict_path d hg p ha, hh⟩
  · rintro ⟨z, p, hh⟩
    exact ⟨z, path_mono d p (fun _ h => Or.inl h), hh⟩

theorem new_high {S G : V → Prop} {A U : Nat} {x : V}
    (hg : ∀ v, G v → d.anchor v = A)
    (hs : ∀ v, S v → A < d.anchor v) (hx : G x) :
    High d (Extend S G) U x ↔
      U < d.lo x ∨ ∃ y, d.anchor y ≤ d.lo x ∧ High d S U y := by
  constructor
  · rintro ⟨z, p, hh⟩
    cases p with
    | nil _ => exact Or.inl hh
    | @cons _ y _ _ hxy py =>
        have hay : A < d.anchor y := hg x hx ▸ hxy.1
        exact Or.inr ⟨y, hxy.2, (old_high d hg hay).mp ⟨z, py, hh⟩⟩
  · rintro (hh | ⟨y, hly, z, p, hh⟩)
    · exact ⟨x, .nil (Or.inr hx), hh⟩
    · have hxy : Arc d x y := ⟨hg x hx ▸ hs y (path_start d p), hly⟩
      exact ⟨z, .cons (Or.inr hx) hxy (path_mono d p (fun _ h => Or.inl h)), hh⟩

theorem new_bad_at {S G : V → Prop} {A : Nat} {x : V}
    (hg : ∀ v, G v → d.anchor v = A)
    (hs : ∀ v, S v → A < d.anchor v) (hx : G x) :
    BadAt d (Extend S G) x ↔
      ∃ y, d.anchor y ≤ d.lo x ∧ d.color x ≠ d.color y ∧ High d S (d.hi x) y := by
  constructor
  · rintro ⟨_, y, hf, hp⟩
    have hay : A < d.anchor y := hg x hx ▸ hf.1.1
    exact ⟨y, hf.1.2, hf.2, (old_high d hg hay).mp hp⟩
  · rintro ⟨y, hly, hc, z, p, hh⟩
    have hxy : Arc d x y := ⟨hg x hx ▸ hs y (path_start d p), hly⟩
    exact ⟨Or.inr hx, y, ⟨hxy, hc⟩, z, path_mono d p (fun _ h => Or.inl h), hh⟩

theorem old_bad_at {S G : V → Prop} {A : Nat} {x : V}
    (hg : ∀ v, G v → d.anchor v = A) (ha : A < d.anchor x) :
    BadAt d (Extend S G) x ↔ BadAt d S x := by
  constructor
  · rintro ⟨hx, y, hf, hp⟩
    have hxS : S x := hx.elim id (fun h => False.elim (Nat.ne_of_gt ha (hg _ h)))
    exact ⟨hxS, y, hf, (old_high d hg (Nat.lt_trans ha hf.1.1)).mp hp⟩
  · rintro ⟨hx, y, hf, hp⟩
    exact ⟨Or.inl hx, y, hf, (old_high d hg (Nat.lt_trans ha hf.1.1)).mpr hp⟩

-- A threshold that cannot yet distinguish suffix vertices needs no record.
theorem all_high {S : V → Prop} {U : Nat} {x : V}
    (hlo : ∀ v, d.anchor v ≤ d.lo v)
    (ha : ∀ v, S v → U < d.anchor v) : High d S U x ↔ S x := by
  constructor
  · rintro ⟨z, p, _⟩
    exact path_start d p
  · intro hx
    exact ⟨x, .nil hx, Nat.lt_of_lt_of_le (ha x hx) (hlo x)⟩

theorem none_high {S : V → Prop} {U : Nat} {x : V}
    (hlo : ∀ v, S v → d.lo v ≤ U) : ¬ High d S U x := by
  rintro ⟨z, p, h⟩
  exact Nat.not_lt_of_ge (hlo z (path_end d p)) h

theorem same_threshold {S : V → Prop} {U W : Nat} {x : V}
    (h : ∀ v, U < d.lo v ↔ W < d.lo v) : High d S U x ↔ High d S W x := by
  constructor
  · rintro ⟨z, p, hh⟩
    exact ⟨z, p, (h z).mp hh⟩
  · rintro ⟨z, p, hh⟩
    exact ⟨z, p, (h z).mpr hh⟩

-- Two representatives answer every existential prefix query, with or
-- without exclusion of one specified color, regardless of ties.
def IsMin (P : V → Prop) : Option V → Prop
  | none => ∀ v, ¬ P v
  | some v => P v ∧ ∀ w, P w → d.anchor v ≤ d.anchor w

def Hit (L : Nat) : Option V → Prop
  | none => False
  | some v => d.anchor v ≤ L

theorem min_query {P : V → Prop} {r : Option V} {L : Nat}
    (hm : IsMin d P r) : Hit d L r ↔ ∃ v, P v ∧ d.anchor v ≤ L := by
  cases r with
  | none =>
      constructor
      · intro h; exact False.elim h
      · rintro ⟨v, hp, _⟩; exact hm v hp
  | some v =>
      constructor
      · intro h; exact ⟨v, hm.1, h⟩
      · rintro ⟨w, hp, hw⟩; exact Nat.le_trans (hm.2 w hp) hw

def ValidPair (P : V → Prop) (r s : Option V) : Prop :=
  IsMin d P r ∧ match r with
    | none => s = none
    | some v => IsMin d (fun w => P w ∧ d.color v ≠ d.color w) s

def Other (c : Nat) (r s : Option V) : Option V :=
  match r with
  | none => none
  | some v => if d.color v = c then s else r

theorem other_query {P : V → Prop} {r s : Option V} {L c : Nat}
    (hm : ValidPair d P r s) :
    Hit d L (Other d c r s) ↔ ∃ v, P v ∧ d.color v ≠ c ∧ d.anchor v ≤ L := by
  cases r with
  | none =>
      constructor
      · intro h; exact False.elim h
      · rintro ⟨v, hp, _, _⟩; exact hm.1 v hp
  | some v =>
      by_cases hc : d.color v = c
      · have hh : IsMin d (fun w => P w ∧ d.color v ≠ d.color w) s := hm.2
        simp only [Other, hc, ite_true]
        rw [min_query d hh]
        constructor
        · rintro ⟨w, ⟨hp, hne⟩, hw⟩
          exact ⟨w, hp, fun he => hne (hc.trans he.symm), hw⟩
        · rintro ⟨w, hp, hne, hw⟩
          exact ⟨w, ⟨hp, fun he => hne (he.symm.trans hc)⟩, hw⟩
      · simp only [Other, hc, ite_false]
        constructor
        · intro h; exact ⟨v, hm.1.1, hc, h⟩
        · rintro ⟨w, hp, _, hw⟩; exact Nat.le_trans (hm.1.2 w hp) hw

-- The actual compressed predecessor queries determine the full update
-- for each retained tied-anchor copy.  The bounds and exclusion color
-- are arbitrary, not tested only on a finite sample.
theorem record_new_high {S G : V → Prop} {A U : Nat} {x : V} {r : Option V}
    (hg : ∀ v, G v → d.anchor v = A)
    (hs : ∀ v, S v → A < d.anchor v) (hx : G x)
    (hm : IsMin d (High d S U) r) :
    High d (Extend S G) U x ↔ U < d.lo x ∨ Hit d (d.lo x) r := by
  rw [new_high d hg hs hx, min_query d hm]
  constructor
  · rintro (h | ⟨y, hy, hp⟩)
    · exact Or.inl h
    · exact Or.inr ⟨y, hp, hy⟩
  · rintro (h | ⟨y, hp, hy⟩)
    · exact Or.inl h
    · exact Or.inr ⟨y, hy, hp⟩

theorem record_new_bad {S G : V → Prop} {A : Nat} {x : V} {r s : Option V}
    (hg : ∀ v, G v → d.anchor v = A)
    (hs : ∀ v, S v → A < d.anchor v) (hx : G x)
    (hm : ValidPair d (High d S (d.hi x)) r s) :
    BadAt d (Extend S G) x ↔ Hit d (d.lo x) (Other d (d.color x) r s) := by
  rw [new_bad_at d hg hs hx, other_query d hm]
  constructor
  · rintro ⟨y, hy, hc, hp⟩
    exact ⟨y, hp, Ne.symm hc, hy⟩
  · rintro ⟨y, hp, hc, hy⟩
    exact ⟨y, hy, Ne.symm hc, hp⟩

#print axioms exact_sparse_reduction
#print axioms realize_path
#print axioms link_path_path
#print axioms link_path_source
#print axioms old_high
#print axioms old_bad_at
#print axioms all_high
#print axioms none_high
#print axioms same_threshold
#print axioms min_query
#print axioms other_query
#print axioms record_new_high
#print axioms record_new_bad

end SparseThreshold55
