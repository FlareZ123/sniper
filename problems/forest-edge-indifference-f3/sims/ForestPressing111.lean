import Std

/-! Independent finite-forest reconstruction of Cooper--Liming--Whitlatch Q1.
    No parent/root representation is assumed: a forest is a finite simple graph
    with no simple cycle. The leaf lemma below proves the graph-theoretic bridge. -/
namespace ForestPressing111

abbrev F3 := Fin 3
abbrev Mat (V : Type u) := V → V → F3

def WalkFrom {V : Type u} (E : V → V → Prop) (v : V) : List V → Prop
  | [] => True
  | w :: ws => E v w ∧ WalkFrom E w ws

/-- A simple cycle consists of at least three distinct vertices, consecutive
    adjacency, and a closing edge. Restrict its vertices to the finite list U. -/
def NoCycle {V : Type u} (E : V → V → Prop) (U : List V) : Prop :=
  ∀ (v w z : V) (mid : List V),
    (v :: w :: (mid ++ [z])).Nodup →
    (v :: w :: (mid ++ [z])) ⊆ U →
    WalkFrom E v (w :: (mid ++ [z])) → ¬ E z v

theorem walk_prefix {V : Type u} {E : V → V → Prop} {v : V}
    {xs ys : List V} (h : WalkFrom E v (xs ++ ys)) : WalkFrom E v xs := by
  induction xs generalizing v with
  | nil => trivial
  | cons a xs ih =>
    change E v a ∧ WalkFrom E a (xs ++ ys) at h
    exact ⟨h.1, ih h.2⟩

theorem no_later_neighbor {V : Type u} {E : V → V → Prop} {U : List V}
    (sym : ∀ x y, E x y → E y x) (acyc : NoCycle E U)
    {v w z : V} {tail : List V}
    (nd : (v :: w :: tail).Nodup) (sub : (v :: w :: tail) ⊆ U)
    (walk : WalkFrom E v (w :: tail)) (hz : z ∈ tail) : ¬ E v z := by
  intro evz
  obtain ⟨mid, suf, htail⟩ := List.mem_iff_append.mp hz
  have heq : v :: w :: tail = (v :: w :: (mid ++ [z])) ++ suf := by
    simp [htail, List.cons_append, List.append_assoc]
  have heq' : w :: tail = (w :: (mid ++ [z])) ++ suf := by
    simp [htail, List.cons_append, List.append_assoc]
  have nd' : (v :: w :: (mid ++ [z])).Nodup := by
    rw [heq] at nd
    exact (List.nodup_append.mp nd).1
  have sub' : (v :: w :: (mid ++ [z])) ⊆ U := by
    intro a ha
    apply sub
    rw [heq]
    exact List.mem_append.mpr (Or.inl ha)
  have walk' : WalkFrom E v (w :: (mid ++ [z])) := by
    rw [heq'] at walk
    exact walk_prefix walk
  exact acyc v w z mid nd' sub' walk' (sym v z evz)

/-- Extend a simple path until its initial vertex has no neighbor outside it.
    Fuel bounds the number of vertices that can still be prepended. -/
theorem terminal_path {V : Type u} {E : V → V → Prop} {U : List V}
    (sym : ∀ x y, E x y → E y x) (k : Nat) (v : V) (tail : List V)
    (nd : (v :: tail).Nodup) (sub : (v :: tail) ⊆ U)
    (walk : WalkFrom E v tail) (bound : U.length ≤ (v :: tail).length + k) :
    ∃ (y : V) (ys : List V), (y :: ys).Nodup ∧ (y :: ys) ⊆ U ∧
      WalkFrom E y ys ∧ ∀ z, z ∈ U → E y z → z ∈ y :: ys := by
  classical
  induction k generalizing v tail with
  | zero =>
    refine ⟨v, tail, nd, sub, walk, ?_⟩
    intro z hz _
    apply Classical.byContradiction; intro hnot
    have nd' : (z :: v :: tail).Nodup := List.nodup_cons.mpr ⟨hnot, nd⟩
    have sub' : (z :: v :: tail) ⊆ U := by
      intro a ha
      rcases List.mem_cons.mp ha with h | h
      · simpa [h] using hz
      · exact sub h
    have hlen := nd'.length_le_of_subset sub'
    simp at hlen bound
    omega
  | succ k ih =>
    by_cases h : ∃ z, z ∈ U ∧ E v z ∧ z ∉ v :: tail
    · obtain ⟨z, hz, evz, hnot⟩ := h
      have nd' : (z :: v :: tail).Nodup := List.nodup_cons.mpr ⟨hnot, nd⟩
      have sub' : (z :: v :: tail) ⊆ U := by
        intro a ha
        rcases List.mem_cons.mp ha with h | h
        · simpa [h] using hz
        · exact sub h
      have walk' : WalkFrom E z (v :: tail) := ⟨sym v z evz, walk⟩
      apply ih z (v :: tail) nd' sub' walk'
      simp at bound ⊢
      omega
    · refine ⟨v, tail, nd, sub, walk, ?_⟩
      intro z hz evz
      apply Classical.byContradiction; intro hnot
      exact h ⟨z, hz, evz, hnot⟩

/-- Every nonempty finite forest has a vertex with at most one neighbor. -/
theorem forest_leaf {V : Type u} {E : V → V → Prop} {U : List V}
    (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (acyc : NoCycle E U) (hne : U ≠ []) :
    ∃ v, v ∈ U ∧ ∀ x y, x ∈ U → y ∈ U → E v x → E v y → x = y := by
  classical
  obtain ⟨a, ha⟩ : ∃ a, a ∈ U := by
    cases U with
    | nil => exact False.elim (hne rfl)
    | cons a as => exact ⟨a, by simp⟩
  have sub : [a] ⊆ U := by
    intro z hz
    simpa using (List.mem_singleton.mp hz ▸ ha : z ∈ U)
  obtain ⟨v, vs, nd, sub', walk, terminal⟩ :=
    terminal_path sym U.length a [] (by simp) sub (by trivial) (by simp)
  refine ⟨v, sub' (by simp), ?_⟩
  intro x y hx hy evx evy
  have hxt : x ∈ vs := by
    rcases List.mem_cons.mp (terminal x hx evx) with h | h
    · subst x; exact False.elim (irr v evx)
    · exact h
  have hyt : y ∈ vs := by
    rcases List.mem_cons.mp (terminal y hy evy) with h | h
    · subst y; exact False.elim (irr v evy)
    · exact h
  cases vs with
  | nil => simp at hxt
  | cons w tail =>
    have hxw : x = w := by
      rcases List.mem_cons.mp hxt with h | h
      · exact h
      · exact False.elim (no_later_neighbor sym acyc nd sub' walk h evx)
    have hyw : y = w := by
      rcases List.mem_cons.mp hyt with h | h
      · exact h
      · exact False.elim (no_later_neighbor sym acyc nd sub' walk h evy)
    exact hxw.trans hyw.symm

theorem nocycle_subset {V : Type u} {E : V → V → Prop} {U W : List V}
    (h : NoCycle E U) (sub : W ⊆ U) : NoCycle E W := by
  intro v w z mid nd sub' walk
  exact h v w z mid nd (fun _ hx => sub (sub' hx)) walk

def Symmetric {V : Type u} (A : Mat V) : Prop := ∀ x y, A x y = A y x

def Edge {V : Type u} (A : Mat V) (x y : V) : Prop := x ≠ y ∧ A x y ≠ 0

def SameSupport {V : Type u} (A B : Mat V) : Prop :=
  ∀ x y, x ≠ y → (A x y = 0 ↔ B x y = 0)

def Switch {V : Type u} (s : V → F3) (A B : Mat V) : Prop :=
  ∀ x y, B x y = s x * A x y * s y

theorem edge_symm {V : Type u} {A : Mat V} (h : Symmetric A) :
    ∀ x y, Edge A x y → Edge A y x := by
  intro x y he
  exact ⟨Ne.symm he.1, h x y ▸ he.2⟩

theorem edge_irrefl {V : Type u} (A : Mat V) : ∀ x, ¬ Edge A x x := by
  intro x h
  exact h.1 rfl

-- All finite-field arithmetic is checked by kernel reduction (not native_decide).
theorem scalar_extend : ∀ a b t : F3, a ≠ 0 → b ≠ 0 → t ≠ 0 →
    b * a * t ≠ 0 ∧ b = (b * a * t) * a * t := by decide

theorem scalar_diag : ∀ s a : F3, s ≠ 0 → s * a * s = a := by decide

theorem scalar_zero : ∀ s t : F3, s * 0 * t = 0 := by decide

theorem scalar_reverse : ∀ s a t : F3, s * a * t = t * a * s := by decide

/-- The switching signs are built by removing a leaf, rather than assuming a
    rooted presentation. The theorem covers disconnected forests and isolated
    vertices, and requires only the literal no-simple-cycle condition. -/
theorem switching_on_list {V : Type u} [DecidableEq V] (A B : Mat V)
    (sa : Symmetric A) (sb : Symmetric B) (supp : SameSupport A B)
    (diag : ∀ x, A x x = B x x) (U : List V) (nd : U.Nodup)
    (acyc : NoCycle (Edge A) U) :
    ∃ s : V → F3, (∀ x, x ∈ U → s x ≠ 0) ∧
      (∀ x y, x ∈ U → y ∈ U → B x y = s x * A x y * s y) := by
  classical
  by_cases hu : U = []
  · subst U
    exact ⟨fun _ => 1, by simp, by simp⟩
  obtain ⟨v, hv, leaf⟩ := forest_leaf (edge_symm sa) (edge_irrefl A) acyc hu
  let W := U.erase v
  have ndw : W.Nodup := nd.erase v
  have subw : W ⊆ U := List.erase_sublist.subset
  have acycw : NoCycle (Edge A) W := nocycle_subset acyc subw
  obtain ⟨s, snz, sw⟩ := switching_on_list A B sa sb supp diag W ndw acycw
  have hmem : ∀ x, x ∈ U → x ≠ v → x ∈ W := by
    intro x hx hn
    exact nd.mem_erase_iff.mpr ⟨hn, hx⟩
  obtain ⟨t, tnz, ht⟩ : ∃ t : F3, t ≠ 0 ∧
      ∀ x, x ∈ U → Edge A v x → B v x = t * A v x * s x := by
    by_cases h : ∃ x, x ∈ U ∧ Edge A v x
    · obtain ⟨x, hx, ex⟩ := h
      have hB : B v x ≠ 0 := by
        intro hb
        exact ex.2 ((supp v x ex.1).mpr hb)
      have hs := snz x (hmem x hx ex.1.symm)
      have hsc := scalar_extend (A v x) (B v x) (s x) ex.2 hB hs
      refine ⟨B v x * A v x * s x, hsc.1, ?_⟩
      intro y hy ey
      have heq := leaf x y hx hy ex ey
      subst y
      exact hsc.2
    · refine ⟨1, by decide, ?_⟩
      intro x hx ex
      exact False.elim (h ⟨x, hx, ex⟩)
  let s' : V → F3 := fun x => if x = v then t else s x
  have s'nz : ∀ x, x ∈ U → s' x ≠ 0 := by
    intro x hx
    by_cases h : x = v
    · simpa [s', h] using tnz
    · simpa [s', h] using snz x (hmem x hx h)
  have hrow : ∀ y, y ∈ U → B v y = s' v * A v y * s' y := by
    intro y hy
    by_cases h : y = v
    · subst y
      rw [← diag v, scalar_diag (s' v) (A v v) (s'nz v hv)]
    · by_cases ha : A v y = 0
      · have hb := (supp v y (Ne.symm h)).mp ha
        rw [ha, hb, scalar_zero]
      · simpa [s', h] using ht y hy ⟨Ne.symm h, ha⟩
  refine ⟨s', s'nz, ?_⟩
  intro x y hx hy
  by_cases h1 : x = v
  · subst x; exact hrow y hy
  by_cases h2 : y = v
  · subst y
    rw [sb x v, hrow x hx, sa v x, scalar_reverse]
  · simpa [s', h1, h2] using sw x y (hmem x hx h1) (hmem y hy h2)
termination_by U.length
decreasing_by
  simp [List.length_erase_of_mem hv]
  have hpos := List.length_pos_iff.mpr hu
  omega

theorem forest_switch_exists (n : Nat) (A B : Mat (Fin n))
    (sa : Symmetric A) (sb : Symmetric B) (supp : SameSupport A B)
    (diag : ∀ x, A x x = B x x)
    (acyc : NoCycle (Edge A) (List.finRange n)) :
    ∃ s : Fin n → F3, (∀ x, s x ≠ 0) ∧ Switch s A B := by
  obtain ⟨s, hnz, hs⟩ := switching_on_list A B sa sb supp diag
    (List.finRange n) (List.nodup_finRange n) acyc
  exact ⟨s, fun x => hnz x (List.mem_finRange x),
    fun x y => hs x y (List.mem_finRange x) (List.mem_finRange y)⟩


def Positive (a : F3) : Prop := a ≠ 0 ∧ ∃ b : F3, b*b = a

theorem positive_iff_one : ∀ a : F3, Positive a ↔ a = 1 := by
  unfold Positive
  decide

def press {V : Type u} (A : Mat V) (v : V) : Mat V :=
  fun i j => A i j - A i v * A j v

theorem scalar_press : ∀ si sj sv a b c : F3, sv ≠ 0 →
    si*a*sj - (si*b*sv)*(sj*c*sv) = si*(a-b*c)*sj := by decide

theorem scalar_zero_iff : ∀ si sj a : F3, si ≠ 0 → sj ≠ 0 →
    (si*a*sj = 0 ↔ a = 0) := by decide

theorem switch_diag {V : Type u} {s : V → F3} {A B : Mat V}
    (snz : ∀ x, s x ≠ 0) (h : Switch s A B) (v : V) : B v v = A v v :=
  (h v v).trans (scalar_diag (s v) (A v v) (snz v))

theorem switch_press {V : Type u} {s : V → F3} {A B : Mat V}
    (snz : ∀ x, s x ≠ 0) (h : Switch s A B) (v : V) :
    Switch s (press A v) (press B v) := by
  intro i j
  change B i j - B i v * B j v = s i * (A i j - A i v * A j v) * s j
  rw [h i j, h i v, h j v]
  exact scalar_press (s i) (s j) (s v) (A i j) (A i v) (A j v) (snz v)

def Valid {V : Type u} (A : Mat V) : List V → Prop
  | [] => True
  | v :: vs => Positive (A v v) ∧ Valid (press A v) vs

def Successful {V : Type u} (A : Mat V) : List V → Prop
  | [] => ∀ i j, A i j = 0
  | v :: vs => Positive (A v v) ∧ Successful (press A v) vs

theorem valid_invariant {V : Type u} {s : V → F3} {A B : Mat V}
    (snz : ∀ x, s x ≠ 0) (h : Switch s A B) (seq : List V) :
    Valid A seq ↔ Valid B seq := by
  induction seq generalizing A B with
  | nil => simp [Valid]
  | cons v vs ih =>
    simp only [Valid, switch_diag snz h v, ih (switch_press snz h v)]

theorem successful_invariant {V : Type u} {s : V → F3} {A B : Mat V}
    (snz : ∀ x, s x ≠ 0) (h : Switch s A B) (seq : List V) :
    Successful A seq ↔ Successful B seq := by
  induction seq generalizing A B with
  | nil =>
    constructor
    · intro ha i j
      rw [h i j, ha i j, scalar_zero]
    · intro hb i j
      apply (scalar_zero_iff (s i) (s j) (A i j) (snz i) (snz j)).mp
      rw [← h i j]
      exact hb i j
  | cons v vs ih =>
    simp only [Successful, switch_diag snz h v, ih (switch_press snz h v)]

theorem forest_edge_indifference (n : Nat) (A B : Mat (Fin n))
    (sa : Symmetric A) (sb : Symmetric B) (supp : SameSupport A B)
    (diag : ∀ x, A x x = B x x)
    (acyc : NoCycle (Edge A) (List.finRange n)) (seq : List (Fin n)) :
    (Valid A seq ↔ Valid B seq) ∧ (Successful A seq ↔ Successful B seq) := by
  obtain ⟨s, snz, h⟩ := forest_switch_exists n A B sa sb supp diag acyc
  exact ⟨valid_invariant snz h seq, successful_invariant snz h seq⟩

-- A formulation that starts with an arbitrary finite support graph E.
def Supported {V : Type u} (E : V → V → Prop) (A : Mat V) : Prop :=
  ∀ x y, x ≠ y → (E x y ↔ A x y ≠ 0)

def EdgeIndifferent (n : Nat) (E : Fin n → Fin n → Prop) : Prop :=
  ∀ (A B : Mat (Fin n)), Symmetric A → Symmetric B →
    Supported E A → Supported E B → (∀ x, A x x = B x x) →
    ∀ seq : List (Fin n),
      (Valid A seq ↔ Valid B seq) ∧ (Successful A seq ↔ Successful B seq)

theorem forest_question_1 (n : Nat) (E : Fin n → Fin n → Prop)
    (acyc : NoCycle E (List.finRange n)) : EdgeIndifferent n E := by
  intro A B sa sb ha hb diag seq
  have supp : SameSupport A B := by
    intro x y hxy
    constructor
    · intro haz
      by_cases h : B x y = 0
      · exact h
      · exact False.elim ((ha x y hxy).mp ((hb x y hxy).mpr h) haz)
    · intro hbz
      by_cases h : A x y = 0
      · exact h
      · exact False.elim ((hb x y hxy).mp ((ha x y hxy).mpr h) hbz)
  have walk_transfer : ∀ v xs, WalkFrom (Edge A) v xs → WalkFrom E v xs := by
    intro v xs
    induction xs generalizing v with
    | nil => intro _; trivial
    | cons w ws ih =>
      intro h
      exact ⟨(ha v w h.1.1).mpr h.1.2, ih w h.2⟩
  have acycA : NoCycle (Edge A) (List.finRange n) := by
    intro v w z mid nd sub walk hclose
    exact acyc v w z mid nd sub (walk_transfer v _ walk) ((ha z v hclose.1).mpr hclose.2)
  exact forest_edge_indifference n A B sa sb supp diag acycA seq

#print axioms positive_iff_one
#print axioms forest_leaf
#print axioms switching_on_list
#print axioms forest_switch_exists
#print axioms switch_press
#print axioms valid_invariant
#print axioms successful_invariant
#print axioms forest_edge_indifference
#print axioms forest_question_1
end ForestPressing111
