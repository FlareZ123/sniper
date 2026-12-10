import Std

/-! Independent weak order-map / linear-extension bridge for finite
naturally labelled strict posets; order ideals give the exact cut/glue
bijection. All statements below are unbounded in the number of labels. -/
namespace OrderBridge107

def Lex (f : Nat → Nat) (a b : Nat) : Prop :=
  f a < f b ∨ (f a = f b ∧ a ≤ b)
instance (f : Nat → Nat) (a b : Nat) : Decidable (Lex f a b) :=
  inferInstanceAs (Decidable (_ ∨ (_ ∧ _)))

theorem lex_trans {f a b c} (hab : Lex f a b) (hbc : Lex f b c) : Lex f a c := by
  unfold Lex at *; omega

theorem lex_total (f : Nat → Nat) (a b : Nat) : Lex f a b ∨ Lex f b a := by
  unfold Lex; omega

theorem lex_antisymm {f a b} (hab : Lex f a b) (hba : Lex f b a) : a = b := by
  unfold Lex at *; omega

def sortedLabels (n : Nat) (f : Nat → Nat) : List Nat :=
  (List.range n).mergeSort (fun a b => decide (Lex f a b))

theorem sorted_perm (n : Nat) (f : Nat → Nat) :
    (sortedLabels n f).Perm (List.range n) := List.mergeSort_perm _ _

theorem sorted_pairwise (n : Nat) (f : Nat → Nat) :
    (sortedLabels n f).Pairwise (Lex f) := by
  unfold sortedLabels
  have h := List.pairwise_mergeSort
    (le := fun a b => decide (Lex f a b))
    (fun a b c hab hbc => decide_eq_true (lex_trans (of_decide_eq_true hab) (of_decide_eq_true hbc)))
    (fun a b => by
      rcases lex_total f a b with h | h <;> simp [h]) (List.range n)
  exact h.imp (fun h => of_decide_eq_true h)

def LinearExtension (n : Nat) (r : Nat → Nat → Prop) (xs : List Nat) : Prop :=
  xs.Perm (List.range n) ∧
  ∀ a b, a < n → b < n → r a b → xs.idxOf a < xs.idxOf b

def Natural (n : Nat) (r : Nat → Nat → Prop) : Prop :=
  ∀ a b, a < n → b < n → r a b → a < b

def WeakMap (n : Nat) (r : Nat → Nat → Prop) (t : Nat) (f : Nat → Nat) : Prop :=
  (∀ a, a < n → 1 ≤ f a ∧ f a ≤ t) ∧
  ∀ a b, a < n → b < n → r a b → f a ≤ f b

theorem idx_lex {f : Nat → Nat} {xs : List Nat} (h : xs.Pairwise (Lex f))
    {a b : Nat} (ha : a ∈ xs) (hb : b ∈ xs)
    (hlt : xs.idxOf a < xs.idxOf b) : Lex f a b := by
  have ia := List.idxOf_lt_length_of_mem ha
  have ib := List.idxOf_lt_length_of_mem hb
  have hget := List.pairwise_iff_getElem.mp h (xs.idxOf a) (xs.idxOf b) ia ib hlt
  rwa [List.getElem_idxOf ia, List.getElem_idxOf ib] at hget

theorem sorted_extension {n r t f} (hn : Natural n r) (hw : WeakMap n r t f) :
    LinearExtension n r (sortedLabels n f) := by
  refine ⟨sorted_perm n f, ?_⟩
  intro a b ha hb hr
  have hnat := hn a b ha hb hr
  have hweak := hw.2 a b ha hb hr
  have ma : a ∈ sortedLabels n f := (sorted_perm n f).mem_iff.mpr (List.mem_range.mpr ha)
  have mb : b ∈ sortedLabels n f := (sorted_perm n f).mem_iff.mpr (List.mem_range.mpr hb)
  by_cases h : (sortedLabels n f).idxOf a < (sortedLabels n f).idxOf b
  · exact h
  exfalso
  have hle : (sortedLabels n f).idxOf b ≤ (sortedLabels n f).idxOf a := by omega
  rcases Nat.lt_or_eq_of_le hle with hlt | heq
  · have hh := idx_lex (sorted_pairwise n f) mb ma hlt
    unfold Lex at hh
    omega
  · have ia := List.idxOf_lt_length_of_mem ma
    have ib := List.idxOf_lt_length_of_mem mb
    have e1 := List.getElem_idxOf ia
    have e2 := List.getElem_idxOf ib
    have e1' : (sortedLabels n f)[(sortedLabels n f).idxOf a]? = some a := by
      rw [List.getElem?_eq_getElem ia, e1]
    have e2' : (sortedLabels n f)[(sortedLabels n f).idxOf b]? = some b := by
      rw [List.getElem?_eq_getElem ib, e2]
    have e : a = b := by
      rw [heq, e1'] at e2'
      exact Option.some.inj e2'
    omega

theorem extension_compatible_weak {n r t f xs}
    (he : LinearExtension n r xs) (hp : xs.Pairwise (Lex f))
    (hb : ∀ a, a < n → 1 ≤ f a ∧ f a ≤ t) : WeakMap n r t f := by
  refine ⟨hb, ?_⟩
  intro a b ha hb' hr
  have ma : a ∈ xs := he.1.mem_iff.mpr (List.mem_range.mpr ha)
  have mb : b ∈ xs := he.1.mem_iff.mpr (List.mem_range.mpr hb')
  have h := idx_lex hp ma mb (he.2 a b ha hb' hr)
  unfold Lex at h; omega

theorem sorted_unique {n f xs} (hp : xs.Perm (List.range n))
    (h : xs.Pairwise (Lex f)) : xs = sortedLabels n f := by
  apply List.Perm.eq_of_pairwise (le := Lex f) (fun a b _ _ h1 h2 => lex_antisymm h1 h2)
    h (sorted_pairwise n f)
  exact hp.trans (sorted_perm n f).symm

/-! Adjacent weak inequalities, strict exactly when the labels descend,
are equivalent to the full sortedness of the (value,label) pairs. -/
def Adjacent (r : Nat → Nat → Prop) : List Nat → Prop
  | [] => True
  | [_] => True
  | a::b::xs => r a b ∧ Adjacent r (b::xs)

theorem adjacent_of_pairwise {r xs} (h : List.Pairwise r xs) : Adjacent r xs := by
  induction xs with
  | nil => trivial
  | cons a xs ih =>
    cases xs with
    | nil => trivial
    | cons b ys =>
      exact ⟨(List.pairwise_cons.mp h).1 b (by simp), ih (List.pairwise_cons.mp h).2⟩

theorem pairwise_of_adjacent {r : Nat → Nat → Prop}
    (ht : ∀ a b c, r a b → r b c → r a c) {xs}
    (h : Adjacent r xs) : List.Pairwise r xs := by
  induction xs with
  | nil => exact List.Pairwise.nil
  | cons a xs ih =>
    cases xs with
    | nil => simp
    | cons b ys =>
      have hb : r a b := h.1
      have hp := ih h.2
      apply List.Pairwise.cons _ hp
      intro c hc
      rcases List.mem_cons.mp hc with heq | hm
      · simpa [heq] using hb
      · exact ht a b c hb ((List.pairwise_cons.mp hp).1 c hm)

def DescentStep (f : Nat → Nat) (a b : Nat) : Prop :=
  f a ≤ f b ∧ (b < a → f a < f b)

theorem step_iff_lex (f : Nat → Nat) (a b : Nat) : DescentStep f a b ↔ Lex f a b := by
  unfold DescentStep Lex; omega

theorem adjacent_congr {r s : Nat → Nat → Prop} (h : ∀ a b, r a b ↔ s a b)
    (xs : List Nat) : Adjacent r xs ↔ Adjacent s xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases xs with
    | nil => rfl
    | cons b ys => exact and_congr (h a b) ih

theorem step_iff_pairwise (f : Nat → Nat) (xs : List Nat) :
    Adjacent (DescentStep f) xs ↔ xs.Pairwise (Lex f) := by
  rw [adjacent_congr (step_iff_lex f) xs]
  exact ⟨pairwise_of_adjacent (r := Lex f) (fun _ _ _ h1 h2 => lex_trans h1 h2), adjacent_of_pairwise⟩

/-! Main bijective sorting theorem: exactly one extension for each
isotone map, characterized by descent-compatible adjacent values. -/
theorem weak_iff_unique_extension {n r t f} (hn : Natural n r)
    (hb : ∀ a, a < n → 1 ≤ f a ∧ f a ≤ t) :
    WeakMap n r t f ↔ ∃ xs, (LinearExtension n r xs ∧ Adjacent (DescentStep f) xs) ∧
      ∀ ys, LinearExtension n r ys ∧ Adjacent (DescentStep f) ys → ys = xs := by
  constructor
  · intro hw
    refine ⟨sortedLabels n f, ⟨sorted_extension hn hw, (step_iff_pairwise f _).mpr (sorted_pairwise n f)⟩, ?_⟩
    intro ys hy
    exact sorted_unique hy.1.1 ((step_iff_pairwise f ys).mp hy.2)
  · rintro ⟨xs, ⟨he, ha⟩, _⟩
    exact extension_compatible_weak he ((step_iff_pairwise f xs).mp ha) hb

/-! The ideal coproduct is a literal restriction/translation bijection,
not an assumed formal polynomial identity. Domain D can be any set. -/
def WeakOn (D : Nat → Prop) (r : Nat → Nat → Prop) (t : Nat) (f : Nat → Nat) : Prop :=
  (∀ a, D a → 1 ≤ f a ∧ f a ≤ t) ∧
  ∀ a b, D a → D b → r a b → f a ≤ f b

def Lower (D I : Nat → Prop) (r : Nat → Nat → Prop) : Prop :=
  (∀ a, I a → D a) ∧ ∀ a b, D a → I b → r a b → I a

def Cut (D : Nat → Prop) (f : Nat → Nat) (u : Nat) (a : Nat) : Prop := D a ∧ f a ≤ u

def Complement (D I : Nat → Prop) (a : Nat) : Prop := D a ∧ ¬ I a

theorem cut_lower {D r u v f} (h : WeakOn D r (u+v) f) : Lower D (Cut D f u) r := by
  refine ⟨fun _ ha => ha.1, ?_⟩
  intro a b ha hb hr
  exact ⟨ha, Nat.le_trans (h.2 a b ha hb.1 hr) hb.2⟩

theorem cut_left {D r u v f} (h : WeakOn D r (u+v) f) : WeakOn (Cut D f u) r u f := by
  refine ⟨fun a ha => ⟨(h.1 a ha.1).1, ha.2⟩, ?_⟩
  intro a b ha hb hr
  exact h.2 a b ha.1 hb.1 hr

theorem cut_right {D r u v f} (h : WeakOn D r (u+v) f) :
    WeakOn (Complement D (Cut D f u)) r v (fun a => f a-u) := by
  constructor
  · intro a ha
    have hu : u < f a := by
      apply Nat.lt_of_not_ge
      intro hh; exact ha.2 ⟨ha.1, hh⟩
    have hb := h.1 a ha.1
    change 1 ≤ f a-u ∧ f a-u ≤ v
    omega
  · intro a b ha hb hr
    have hle := h.2 a b ha.1 hb.1 hr
    change f a-u ≤ f b-u
    omega

def glue (I : Nat → Prop) [DecidablePred I] (u : Nat) (f g : Nat → Nat) (a : Nat) : Nat :=
  if I a then f a else u + g a

theorem glue_weak {D I r u v f g} [DecidablePred I]
    (hi : Lower D I r) (hf : WeakOn I r u f) (hg : WeakOn (Complement D I) r v g) :
    WeakOn D r (u+v) (glue I u f g) := by
  constructor
  · intro a ha
    by_cases h : I a
    · have h1 := hf.1 a h
      simp [glue,h]; omega
    · have h1 := hg.1 a ⟨ha,h⟩
      simp [glue,h]; omega
  · intro a b ha hb hr
    by_cases hA : I a <;> by_cases hB : I b
    · simpa [glue,hA,hB] using hf.2 a b hA hB hr
    · have h1 := hf.1 a hA
      simp [glue,hA,hB]; omega
    · exact False.elim (hA (hi.2 a b ha hB hr))
    · have h1 := hg.2 a b ⟨ha,hA⟩ ⟨hb,hB⟩ hr
      simp [glue,hA,hB]; omega

theorem glue_cut {D I r u v f g} [DecidablePred I]
    (hi : Lower D I r) (hf : WeakOn I r u f) (hg : WeakOn (Complement D I) r v g) :
    ∀ a, Cut D (glue I u f g) u a ↔ I a := by
  intro a
  by_cases h : I a
  · have h1 := hf.1 a h
    simp [Cut,glue,h,hi.1 a h,h1.2]
  · constructor
    · intro ha
      have h1 := hg.1 a ⟨ha.1,h⟩
      have h2 := ha.2
      simp [glue,h] at h2
      omega
    · intro hh; contradiction

theorem glue_restrict {D I r u v f g} [DecidablePred I]
    (_hi : Lower D I r) (_hf : WeakOn I r u f) (_hg : WeakOn (Complement D I) r v g) :
    (∀ a, I a → glue I u f g a = f a) ∧
    (∀ a, Complement D I a → glue I u f g a - u = g a) := by
  exact ⟨fun a ha => by simp [glue,ha], fun a ha => by simp [glue,ha.2]⟩

theorem cut_glue_inverse {D r u v f} [DecidablePred (Cut D f u)]
    (_h : WeakOn D r (u+v) f) :
    ∀ a, D a → glue (Cut D f u) u f (fun a => f a-u) a = f a := by
  intro a ha
  by_cases hc : Cut D f u a
  · simp [glue,hc]
  · have hh : u < f a := by
      apply Nat.lt_of_not_ge
      intro h; exact hc ⟨ha,h⟩
    simp [glue,hc]; omega

/-! Strict rises at the marked descent positions can be removed by
subtracting the cumulative number of marks. This gives the precise shift
of the weak-sequence parameter, including the empty/infeasible cases. -/
def jump (m : Nat → Bool) (i : Nat) : Nat := if m i then 1 else 0

def offset (m : Nat → Bool) : Nat → Nat
  | 0 => 0
  | i+1 => offset m i + jump m i

def ValidSeq (n t : Nat) (m : Nat → Bool) (f : Nat → Nat) : Prop :=
  (∀ i, i < n → 1 ≤ f i ∧ f i ≤ t) ∧
  ∀ i, i+1 < n → f i + jump m i ≤ f (i+1)

def WeakSeq (n t : Nat) (f : Nat → Nat) : Prop :=
  (∀ i, i < n → 1 ≤ f i ∧ f i ≤ t) ∧
  ∀ i, i+1 < n → f i ≤ f (i+1)

theorem step_monotone {n : Nat} {f : Nat → Nat}
    (h : ∀ i, i+1 < n → f i ≤ f (i+1)) :
    ∀ j i, i ≤ j → j < n → f i ≤ f j := by
  intro j
  induction j with
  | zero =>
    intro i hi hj
    have e : i = 0 := by omega
    simp [e]
  | succ j ih =>
    intro i hi hj
    by_cases e : i = j+1
    · simp [e]
    · exact Nat.le_trans (ih i (by omega) (by omega)) (h j hj)

theorem offset_mono (m : Nat → Bool) {i j : Nat} (h : i ≤ j) : offset m i ≤ offset m j := by
  induction j with
  | zero =>
    have e : i = 0 := by omega
    simp [e]
  | succ j ih =>
    by_cases e : i = j+1
    · simp [e]
    · have h' := ih (by omega)
      simp only [offset]; omega

theorem offset_lower {n t m f} (h : ValidSeq n t m f) :
    ∀ i, i < n → 1 + offset m i ≤ f i := by
  intro i
  induction i with
  | zero => simpa [offset] using fun hi => (h.1 0 hi).1
  | succ i ih =>
    intro hi
    have hb := ih (by omega)
    have hs := h.2 i hi
    simp only [offset]; omega

theorem remove_offsets {n t m f} (h : ValidSeq n t m f) (hn : 0 < n) :
    offset m (n-1) < t ∧
    WeakSeq n (t-offset m (n-1)) (fun i => f i-offset m i) := by
  have hl := offset_lower h (n-1) (by omega)
  have hu := (h.1 (n-1) (by omega)).2
  have hs : ∀ i, i+1 < n → f i-offset m i ≤ f (i+1)-offset m (i+1) := by
    intro i hi
    have h1 := offset_lower h i (by omega)
    have h2 := h.2 i hi
    simp only [offset]; omega
  refine ⟨by omega, ⟨?_, hs⟩⟩
  intro i hi
  have h1 := offset_lower h i hi
  have h2 := step_monotone (f := fun i => f i-offset m i) hs (n-1) i (by omega) (by omega)
  change f i-offset m i ≤ f (n-1)-offset m (n-1) at h2
  change 1 ≤ f i-offset m i ∧ f i-offset m i ≤ t-offset m (n-1)
  omega

theorem restore_offsets {n t m g} (h : WeakSeq n (t-offset m (n-1)) g) (hn : 0 < n) :
    ValidSeq n t m (fun i => g i+offset m i) := by
  have hg := h.1 (n-1) (by omega)
  constructor
  · intro i hi
    have h1 := h.1 i hi
    have h2 := offset_mono m (i := i) (j := n-1) (by omega)
    change 1 ≤ g i+offset m i ∧ g i+offset m i ≤ t
    omega
  · intro i hi
    have h1 := h.2 i hi
    change g i+offset m i+jump m i ≤ g (i+1)+offset m (i+1)
    simp only [offset]; omega

theorem offsets_inverse {n t m f} (h : ValidSeq n t m f) :
    ∀ i, i < n → (f i-offset m i)+offset m i = f i := by
  intro i hi
  have h1 := offset_lower h i hi
  omega

theorem offsets_inverse_other (m : Nat → Bool) (g : Nat → Nat) :
    ∀ i, g i+offset m i-offset m i = g i := by
  intro i; omega

theorem full_offsets (i : Nat) : offset (fun _ => true) i = i := by
  induction i with
  | zero => rfl
  | succ i ih => simp [offset,jump,ih]

/-! Weakly increasing sequences with n values in [1,t] correspond to
strictly increasing sequences in [1,t+n-1] by adding the index. -/
theorem weak_to_strict {n t g} (h : WeakSeq n t g) :
    ValidSeq n (t+n-1) (fun _ => true) (fun i => g i+i) := by
  constructor
  · intro i hi
    have h1 := h.1 i hi
    change 1 ≤ g i+i ∧ g i+i ≤ t+n-1
    omega
  · intro i hi
    have h1 := h.2 i hi
    change g i+i+1 ≤ g (i+1)+(i+1)
    omega

theorem strict_to_weak {n t f} (h : ValidSeq n (t+n-1) (fun _ => true) f)
    (hn : 0 < n) : WeakSeq n t (fun i => f i-i) := by
  have hh := (remove_offsets h hn).2
  simp only [full_offsets] at hh
  have e : t+n-1-(n-1) = t := by omega
  simpa [e] using hh

#print axioms sorted_extension
#print axioms sorted_unique
#print axioms step_iff_pairwise
#print axioms weak_iff_unique_extension
#print axioms cut_lower
#print axioms cut_left
#print axioms cut_right
#print axioms glue_weak
#print axioms glue_cut
#print axioms glue_restrict
#print axioms cut_glue_inverse
#print axioms remove_offsets
#print axioms restore_offsets
#print axioms offsets_inverse
#print axioms offsets_inverse_other
#print axioms weak_to_strict
#print axioms strict_to_weak
end OrderBridge107
