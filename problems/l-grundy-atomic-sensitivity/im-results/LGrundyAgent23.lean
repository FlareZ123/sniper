import Std
set_option linter.unusedSectionVars false

namespace LGrundyAgent23

variable {V : Type} [DecidableEq V]
abbrev Rel (V : Type) := V → V → Prop

def Add (E : Rel V) (u v : V) : Rel V :=
  fun x y => E x y ∨ (x = u ∧ y = v) ∨ (x = v ∧ y = u)

def Step (E : Rel V) (a : V) (l : List V) : Prop :=
  ∃ x, (x = a ∨ E x a) ∧ ∀ z ∈ l, ¬ E x z

-- A list in reverse chronological order of the source L-sequence.
def Legal (E : Rel V) : List V → Prop
  | [] => True
  | a :: l => a ∉ l ∧ Step E a l ∧ Legal E l

theorem step_mono {E : Rel V} {a : V} {l r : List V}
    (h : Step E a l) (hs : r ⊆ l) : Step E a r := by
  obtain ⟨x, hx, hn⟩ := h
  exact ⟨x, hx, fun z hz => hn z (hs hz)⟩

theorem legal_nodup {E : Rel V} {l : List V} (h : Legal E l) : l.Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    exact List.nodup_cons.mpr ⟨h.1, ih h.2.2⟩

theorem legal_sublist {E : Rel V} {l r : List V}
    (hs : r.Sublist l) (h : Legal E l) : Legal E r := by
  induction hs with
  | slnil => trivial
  | cons a hs ih => exact ih h.2.2
  | cons_cons a hs ih =>
    exact ⟨fun hm => h.1 (hs.subset hm), step_mono h.2.1 hs.subset, ih h.2.2⟩

def cut (x : V) (l : List V) : List V := l.filter (fun z => decide (z ≠ x))

@[simp] theorem mem_cut {x z : V} {l : List V} : z ∈ cut x l ↔ z ∈ l ∧ z ≠ x := by
  simp [cut]

theorem legal_cut {E : Rel V} {l : List V} (h : Legal E l) (x : V) : Legal E (cut x l) :=
  legal_sublist List.filter_sublist h

theorem legal_transfer {E F : Rel V} {l : List V} (h : Legal E l)
    (agree : ∀ x y, y ∈ l → (E x y ↔ F x y)) : Legal F l := by
  induction l with
  | nil => trivial
  | cons a l ih =>
    refine ⟨h.1, ?_, ih h.2.2 (fun x y hy => agree x y (List.mem_cons_of_mem _ hy))⟩
    obtain ⟨x, hx, hn⟩ := h.2.1
    refine ⟨x, ?_, ?_⟩
    · exact hx.imp id (agree x a (by simp)).mp
    · intro z hz hF
      exact hn z hz ((agree x z (by simp [hz])).mpr hF)

theorem add_agree {E : Rel V} {u v : V} {l : List V}
    (hu : u ∉ l) (hv : v ∉ l) : ∀ x y, y ∈ l → (E x y ↔ Add E u v x y) := by
  intro x y hy
  constructor
  · exact Or.inl
  · intro h
    rcases h with h | ⟨_, rfl⟩ | ⟨_, rfl⟩
    · exact h
    · exact False.elim (hv hy)
    · exact False.elim (hu hy)

theorem add_swap (E : Rel V) (u v : V) : Add E u v = Add E v u := by
  funext x y
  apply propext
  unfold Add
  exact or_congr_right or_comm

-- If we have safely retained all the original vertices except possibly a,
-- a valid step at a can put it first whenever it was originally present.
theorem restore {F : Rel V} {a : V} {l r : List V}
    (hr : Legal F r) (hm : ∀ z, z ∈ r ↔ z ∈ l ∧ z ≠ a)
    (hs : Step F a r) : ∃ t, Legal F t ∧ ∀ z, z ∈ t ↔ z ∈ l := by
  by_cases ha : a ∈ l
  · refine ⟨a :: r, ⟨?_, hs, hr⟩, ?_⟩
    · intro h
      exact ((hm a).mp h).2 rfl
    · intro z
      rw [List.mem_cons, hm]
      by_cases hz : z = a
      · subst z; simp [ha]
      · simp [hz]
  · refine ⟨r, hr, ?_⟩
    intro z
    rw [hm]
    constructor
    · exact And.left
    · intro hz
      exact ⟨hz, fun e => ha (e ▸ hz)⟩

-- Local addition repair: x witnesses the failed first step. Its new
-- neighbor y is in the remaining list. Drop the failed target, move y
-- to the front of the remainder, and then x if present.
theorem repair_add {E : Rel V} {x y : V} {l : List V}
    (h : Legal E l) (hxy : x ≠ y) (hn : ∀ z ∈ l, ¬ E x z) :
    ∃ r, Legal (Add E x y) r ∧ ∀ z, z ∈ r ↔ z ∈ l := by
  let r := cut x (cut y l)
  have hx : x ∉ r := by simp [r]
  have hy : y ∉ r := by simp [r]
  have hr : Legal (Add E x y) r :=
    legal_transfer (legal_cut (legal_cut h y) x) (add_agree hx hy)
  have hmr : ∀ z, z ∈ r ↔ z ∈ cut y l ∧ z ≠ x := by
    intro z; simp [r]
  have hstepx : Step (Add E x y) x r := by
    refine ⟨x, Or.inl rfl, ?_⟩
    intro z hz he
    have hz' : z ∈ l ∧ z ≠ y ∧ z ≠ x := by
      simpa [r, and_assoc] using hz
    rcases he with he | ⟨_, eq⟩ | ⟨eq, _⟩
    · exact hn z hz'.1 he
    · exact hz'.2.1 eq
    · exact hxy eq
  obtain ⟨s, hs, hms⟩ := restore hr hmr hstepx
  have hstepy : Step (Add E x y) y s := by
    refine ⟨x, Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)), ?_⟩
    intro z hz he
    have hz' : z ∈ l ∧ z ≠ y := mem_cut.mp ((hms z).mp hz)
    rcases he with he | ⟨_, eq⟩ | ⟨eq, _⟩
    · exact hn z hz'.1 he
    · exact hz'.2 eq
    · exact hxy eq
  exact restore hs (fun z => by rw [hms, mem_cut]) hstepy

-- The analogous local deletion repair, with y already absent from l.
theorem repair_delete {E : Rel V} {x y : V} {l : List V}
    (h : Legal (Add E x y) l) (hy : y ∉ l)
    (hn : ∀ z ∈ l, ¬ Add E x y x z) :
    ∃ r, Legal E r ∧ ∀ z, z ∈ r ↔ z ∈ l := by
  let r := cut x l
  have hx : x ∉ r := by simp [r]
  have hy' : y ∉ r := by simp [r, hy]
  have hr : Legal E r := legal_transfer (legal_cut h x) (fun a b hb => (add_agree hx hy' a b hb).symm)
  have hstep : Step E x r := by
    refine ⟨x, Or.inl rfl, ?_⟩
    intro z hz he
    exact hn z (mem_cut.mp hz).1 (Or.inl he)
  exact restore hr (fun z => mem_cut) hstep

-- A single added edge costs at most one vertex of any source sequence.
theorem add_bound (E : Rel V) (u v : V) (huv : u ≠ v)
    (l : List V) (h : Legal E l) :
    ∃ r, Legal (Add E u v) r ∧ r ⊆ l ∧ l.length ≤ r.length + 1 := by
  classical
  induction l with
  | nil => exact ⟨[], trivial, List.Subset.refl _, by simp⟩
  | cons a l ih =>
    obtain ⟨hnot, hstep, hl⟩ := h
    by_cases valid : Step (Add E u v) a l
    · obtain ⟨r, hr, hsub, hlen⟩ := ih hl
      refine ⟨a :: r, ⟨fun hm => hnot (hsub hm), step_mono valid hsub, hr⟩, ?_, ?_⟩
      · intro z hz
        rcases List.mem_cons.mp hz with rfl | hz
        · simp
        · exact List.mem_cons_of_mem _ (hsub hz)
      · simp only [List.length_cons]; omega
    · obtain ⟨x, hx, hn⟩ := hstep
      have hx' : x = a ∨ Add E u v x a := hx.imp id Or.inl
      have bad : ∃ z, z ∈ l ∧ Add E u v x z := by
        apply Classical.byContradiction
        intro hb
        apply valid
        refine ⟨x, hx', ?_⟩
        intro z hz he
        exact hb ⟨z, hz, he⟩
      obtain ⟨z, hz, he⟩ := bad
      rcases he with he | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact False.elim (hn z hz he)
      · obtain ⟨r, hr, hm⟩ := repair_add hl huv hn
        exact ⟨r, hr, fun z hz => List.mem_cons_of_mem _ ((hm z).mp hz), by
          have := (legal_nodup hl).length_le_of_subset (fun z hz => (hm z).mpr hz)
          simp only [List.length_cons]; omega⟩
      · obtain ⟨r, hr, hm⟩ := repair_add hl (Ne.symm huv) hn
        rw [add_swap] at hr
        exact ⟨r, hr, fun z hz => List.mem_cons_of_mem _ ((hm z).mp hz), by
          have := (legal_nodup hl).length_le_of_subset (fun z hz => (hm z).mpr hz)
          simp only [List.length_cons]; omega⟩

-- A single deleted edge likewise costs at most one vertex.
theorem delete_bound (E : Rel V) (u v : V)
    (l : List V) (h : Legal (Add E u v) l) :
    ∃ r, Legal E r ∧ r ⊆ l ∧ l.length ≤ r.length + 1 := by
  classical
  induction l with
  | nil => exact ⟨[], trivial, List.Subset.refl _, by simp⟩
  | cons a l ih =>
    obtain ⟨hnot, hstep, hl⟩ := h
    by_cases valid : Step E a l
    · obtain ⟨r, hr, hsub, hlen⟩ := ih hl
      refine ⟨a :: r, ⟨fun hm => hnot (hsub hm), step_mono valid hsub, hr⟩, ?_, ?_⟩
      · intro z hz
        rcases List.mem_cons.mp hz with rfl | hz
        · simp
        · exact List.mem_cons_of_mem _ (hsub hz)
      · simp only [List.length_cons]; omega
    · obtain ⟨x, hx, hn⟩ := hstep
      have fail : ¬ (x = a ∨ E x a) := by
        intro hh
        exact valid ⟨x, hh, fun z hz he => hn z hz (Or.inl he)⟩
      rcases hx with he | he | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact False.elim (fail (Or.inl he))
      · exact False.elim (fail (Or.inr he))
      · obtain ⟨r, hr, hm⟩ := repair_delete hl hnot hn
        exact ⟨r, hr, fun z hz => List.mem_cons_of_mem _ ((hm z).mp hz), by
          have := (legal_nodup hl).length_le_of_subset (fun z hz => (hm z).mpr hz)
          simp only [List.length_cons]; omega⟩
      · rw [add_swap] at hl hn
        obtain ⟨r, hr, hm⟩ := repair_delete hl hnot hn
        exact ⟨r, hr, fun z hz => List.mem_cons_of_mem _ ((hm z).mp hz), by
          have := (legal_nodup hl).length_le_of_subset (fun z hz => (hm z).mpr hz)
          simp only [List.length_cons]; omega⟩


-- Literal published definition: each member of a distinct forward sequence
-- footprints a vertex in its closed neighborhood outside all previous open
-- neighborhoods. The decomposition quantifies every index of the sequence.
def Source (E : Rel V) (l : List V) : Prop :=
  l.Nodup ∧ ∀ p a s, l = p ++ a :: s →
    ∃ x, (x = a ∨ E a x) ∧ ∀ z ∈ p, ¬ E z x

def Sym (E : Rel V) : Prop := ∀ a b, E a b ↔ E b a

theorem nodup_rev {l : List V} (h : l.Nodup) : l.reverse.Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.reverse_cons, List.nodup_append]
    obtain ⟨ha, hl⟩ := List.nodup_cons.mp h
    refine ⟨ih hl, by simp, ?_⟩
    intro x hx y hy he
    have hy' : y = a := by simpa using hy
    subst y
    subst x
    exact ha (List.mem_reverse.mp hx)

theorem legal_decomp {E : Rel V} {l : List V} (h : Legal E l) :
    ∀ p a s, l = p ++ a :: s → Step E a s := by
  intro p
  induction p generalizing l with
  | nil =>
    intro a s eq
    subst l
    exact h.2.1
  | cons b p ih =>
    intro a s eq
    subst l
    exact ih h.2.2 a s rfl

theorem legal_of_decomp {E : Rel V} {l : List V} (h : l.Nodup)
    (hs : ∀ p a s, l = p ++ a :: s → Step E a s) : Legal E l := by
  induction l with
  | nil => trivial
  | cons a l ih =>
    have hd := List.nodup_cons.mp h
    refine ⟨hd.1, hs [] a l rfl, ih hd.2 ?_⟩
    intro p b s eq
    apply hs (a :: p) b s
    simpa using congrArg (List.cons a) eq

theorem reverse_decomp {l p s : List V} {a : V} (h : l = p ++ a :: s) :
    l.reverse = s.reverse ++ a :: p.reverse := by
  rw [h, List.reverse_append, List.reverse_cons]
  simp [List.append_assoc]

-- Exact source interface, not just a finite computation or a one-way model.
theorem source_iff_reverse {E : Rel V} (sym : Sym E) (l : List V) :
    Source E l ↔ Legal E l.reverse := by
  constructor
  · intro h
    apply legal_of_decomp (nodup_rev h.1)
    intro p a s eq
    have rev := reverse_decomp eq
    rw [List.reverse_reverse] at rev
    obtain ⟨x, hx, hn⟩ := h.2 s.reverse a p.reverse rev
    refine ⟨x, hx.imp id (sym a x).mp, ?_⟩
    intro z hz he
    exact hn z (List.mem_reverse.mpr hz) ((sym x z).mp he)
  · intro h
    refine ⟨?_, ?_⟩
    · have nd := nodup_rev (legal_nodup h)
      simpa using nd
    · intro p a s eq
      obtain ⟨x, hx, hn⟩ := legal_decomp h s.reverse a p.reverse (reverse_decomp eq)
      refine ⟨x, hx.imp id (sym x a).mp, ?_⟩
      intro z hz he
      exact hn z (List.mem_reverse.mpr hz) ((sym z x).mp he)

theorem add_sym {E : Rel V} (h : Sym E) (u v : V) : Sym (Add E u v) := by
  intro x y
  unfold Add
  constructor <;> intro he
  · rcases he with he | ⟨hx,hy⟩ | ⟨hx,hy⟩
    · exact Or.inl ((h x y).mp he)
    · exact Or.inr (Or.inr ⟨hy,hx⟩)
    · exact Or.inr (Or.inl ⟨hy,hx⟩)
  · rcases he with he | ⟨hy,hx⟩ | ⟨hy,hx⟩
    · exact Or.inl ((h x y).mpr he)
    · exact Or.inr (Or.inr ⟨hx,hy⟩)
    · exact Or.inr (Or.inl ⟨hx,hy⟩)

theorem source_add {E : Rel V} (sym : Sym E) {u v : V} (hne : u ≠ v)
    {l : List V} (h : Source E l) :
    ∃ r, Source (Add E u v) r ∧ r ⊆ l ∧ l.length ≤ r.length + 1 := by
  obtain ⟨r, hr, hsub, hlen⟩ := add_bound E u v hne l.reverse ((source_iff_reverse sym l).mp h)
  refine ⟨r.reverse, (source_iff_reverse (add_sym sym u v) r.reverse).mpr (by simpa using hr), ?_, ?_⟩
  · intro z hz
    exact List.mem_reverse.mp (hsub (List.mem_reverse.mp hz))
  · simpa using hlen

theorem source_delete {E : Rel V} (sym : Sym E) {u v : V}
    {l : List V} (h : Source (Add E u v) l) :
    ∃ r, Source E r ∧ r ⊆ l ∧ l.length ≤ r.length + 1 := by
  obtain ⟨r, hr, hsub, hlen⟩ := delete_bound E u v l.reverse ((source_iff_reverse (add_sym sym u v) l).mp h)
  refine ⟨r.reverse, (source_iff_reverse sym r.reverse).mpr (by simpa using hr), ?_, ?_⟩
  · intro z hz
    exact List.mem_reverse.mp (hsub (List.mem_reverse.mp hz))
  · simpa using hlen

-- A maximum is witnessed by an actual legal sequence, and bounds ALL legal
-- sequences. It is not a mere assumption about a computed candidate value.
def MaxL (E : Rel V) (k : Nat) : Prop :=
  (∃ l, Source E l ∧ l.length = k) ∧ ∀ l, Source E l → l.length ≤ k

theorem bounded_max (P : Nat → Prop) (n : Nat)
    (h : ∃ k, P k ∧ k ≤ n) : ∃ k, P k ∧ k ≤ n ∧ ∀ j, P j → j ≤ n → j ≤ k := by
  classical
  induction n with
  | zero =>
    obtain ⟨k, hk, hkn⟩ := h
    exact ⟨k, hk, hkn, fun j _ hj => by omega⟩
  | succ n ih =>
    by_cases hn : P (n+1)
    · exact ⟨n+1, hn, by omega, fun j _ hj => by omega⟩
    · have hex : ∃ k, P k ∧ k ≤ n := by
        obtain ⟨k, hk, hkn⟩ := h
        refine ⟨k, hk, ?_⟩
        have hne : k ≠ n+1 := fun e => hn (e ▸ hk)
        omega
      obtain ⟨k, hk, hkn, hmax⟩ := ih hex
      refine ⟨k, hk, by omega, ?_⟩
      intro j hj hjn
      have hne : j ≠ n+1 := fun e => hn (e ▸ hj)
      exact hmax j hj (by omega)

-- This covers every finite graph (choose any numbering of the vertices).
theorem maximum_exists (n : Nat) (E : Rel (Fin n)) : ∃ k, MaxL E k := by
  let P := fun k => ∃ l, Source E l ∧ l.length = k
  have hnil : Source E [] := by
    refine ⟨by simp, ?_⟩
    intro p a s eq
    have he := congrArg List.length eq
    simp at he
  have hbound : ∀ l, Source E l → l.length ≤ n := by
    intro l hl
    have h := hl.1.length_le_of_subset (fun {x} _ => List.mem_finRange x)
    simpa using h
  obtain ⟨k, hk, _, hmax⟩ := bounded_max P n ⟨0, ⟨[], hnil, rfl⟩, by omega⟩
  exact ⟨k, hk, fun l hl => hmax l.length ⟨l, hl, rfl⟩ (hbound l hl)⟩

theorem maxima_edge_bound {E : Rel V} (sym : Sym E) {u v : V} (hne : u ≠ v)
    {k m : Nat} (hE : MaxL E k) (hF : MaxL (Add E u v) m) :
    k ≤ m + 1 ∧ m ≤ k + 1 := by
  obtain ⟨l, hl, heq⟩ := hE.1
  obtain ⟨r, hr, _, hlen⟩ := source_add sym hne hl
  obtain ⟨l', hl', heq'⟩ := hF.1
  obtain ⟨r', hr', _, hlen'⟩ := source_delete sym hl'
  have hm := hF.2 r hr
  have hk := hE.2 r' hr'
  omega

def Del (G : Rel V) (u v : V) : Rel V :=
  fun x y => G x y ∧ ¬ ((x = u ∧ y = v) ∨ (x = v ∧ y = u))

theorem del_sym {G : Rel V} (sym : Sym G) (u v : V) : Sym (Del G u v) := by
  intro x y
  constructor <;> intro he
  · refine ⟨(sym x y).mp he.1, ?_⟩
    intro h
    rcases h with ⟨hy,hx⟩ | ⟨hy,hx⟩
    · exact he.2 (Or.inr ⟨hx,hy⟩)
    · exact he.2 (Or.inl ⟨hx,hy⟩)
  · refine ⟨(sym x y).mpr he.1, ?_⟩
    intro h
    rcases h with ⟨hx,hy⟩ | ⟨hx,hy⟩
    · exact he.2 (Or.inr ⟨hy,hx⟩)
    · exact he.2 (Or.inl ⟨hy,hx⟩)

theorem add_del {G : Rel V} (sym : Sym G) {u v : V} (he : G u v) :
    Add (Del G u v) u v = G := by
  funext x y
  apply propext
  constructor
  · intro h
    rcases h with h | ⟨hx,hy⟩ | ⟨hx,hy⟩
    · exact h.1
    · subst x; subst y; exact he
    · subst x; subst y; exact (sym u v).mp he
  · intro h
    classical
    by_cases hh : (x = u ∧ y = v) ∨ (x = v ∧ y = u)
    · exact Or.inr hh
    · exact Or.inl ⟨h,hh⟩

-- Exact source theorem: for a finite simple undirected graph and an actual
-- edge, its deletion cannot change the maximum L-sequence length by > 1.
-- The loopless assumption is not needed: the theorem is stronger.
theorem edge_deletion_bound {n : Nat} {G : Rel (Fin n)} (sym : Sym G)
    {u v : Fin n} (hne : u ≠ v) (he : G u v) {k m : Nat}
    (hG : MaxL G k) (hD : MaxL (Del G u v) m) :
    m ≤ k + 1 ∧ k ≤ m + 1 := by
  have eq := add_del sym he
  have hA : MaxL (Add (Del G u v) u v) k := eq.symm ▸ hG
  exact maxima_edge_bound (del_sym sym u v) hne hD hA

-- In particular the +2 value required by published Problem 4.5 never occurs.
theorem no_plus_two {n : Nat} {G : Rel (Fin n)} (sym : Sym G)
    {u v : Fin n} (hne : u ≠ v) (he : G u v) {k m : Nat}
    (hG : MaxL G k) (hD : MaxL (Del G u v) m) : m ≠ k+2 := by
  have h := (edge_deletion_bound sym hne he hG hD).1
  omega

#print axioms source_iff_reverse
#print axioms maximum_exists
#print axioms edge_deletion_bound
#print axioms no_plus_two

end LGrundyAgent23
