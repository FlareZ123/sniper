import Std

/-! Standalone finite-alphabet Higman and ordered-surjection ACC core.
    Lean 4.36.0-rc2; no Mathlib. -/
namespace OrderedSurjAgent49

universe u v

/-- Existence of a minimal natural-valued witness. -/
theorem exists_min_measure {α : Type u} (P : α → Prop) (μ : α → Nat)
    (hex : ∃ a, P a) : ∃ a, P a ∧ ∀ b, P b → μ a ≤ μ b := by
  obtain ⟨a, ha⟩ := hex
  have bound : ∀ n : Nat, ∀ a : α, P a → μ a = n →
      ∃ a, P a ∧ ∀ b, P b → μ a ≤ μ b := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro a ha hn
      classical
      by_cases h : ∃ b, P b ∧ μ b < μ a
      · obtain ⟨b, hb, hlt⟩ := h
        exact ih (μ b) (by omega) b hb rfl
      · exact ⟨a, ha, fun b hb => by
          by_cases hlt : μ b < μ a
          · exact False.elim (h ⟨b, hb, hlt⟩)
          · omega⟩
  exact bound (μ a) a ha rfl

/-- An infinite bad sequence of words has no increasing pair under sublist. -/
def Bad {α : Type u} (s : Nat → List α) : Prop :=
  ∀ i j, i < j → ¬ (s i).Sublist (s j)

abbrev BadSeq (α : Type u) := {s : Nat → List α // Bad s}

def SamePrefix {α : Type u} (n : Nat) (s t : Nat → List α) : Prop :=
  ∀ i, i < n → s i = t i

noncomputable def step {α : Type u} (n : Nat) (s : BadSeq α) : BadSeq α :=
  Classical.choose (exists_min_measure
    (fun t : BadSeq α => SamePrefix n t.val s.val)
    (fun t => (t.val n).length) ⟨s, fun _ _ => rfl⟩)

theorem step_spec {α : Type u} (n : Nat) (s : BadSeq α) :
    SamePrefix n (step n s).val s.val ∧
      ∀ t : BadSeq α, SamePrefix n t.val s.val →
        ((step n s).val n).length ≤ (t.val n).length :=
  Classical.choose_spec (exists_min_measure
    (fun t : BadSeq α => SamePrefix n t.val s.val)
    (fun t => (t.val n).length) ⟨s, fun _ _ => rfl⟩)

noncomputable def chosen {α : Type u} (seed : BadSeq α) : Nat → BadSeq α
  | 0 => seed
  | n+1 => step n (chosen seed n)

noncomputable def minimalSeq {α : Type u} (seed : BadSeq α) (n : Nat) : List α :=
  (chosen seed (n+1)).val n

theorem chosen_stable {α : Type u} (seed : BadSeq α) (i m : Nat) (h : i < m) :
    (chosen seed m).val i = minimalSeq seed i := by
  induction m with
  | zero => omega
  | succ m ih =>
    by_cases hm : i = m
    · subst m
      rfl
    · have hlt : i < m := by omega
      calc
        (chosen seed (m+1)).val i = (chosen seed m).val i :=
          (step_spec m (chosen seed m)).1 i hlt
        _ = minimalSeq seed i := ih hlt

theorem minimalSeq_bad {α : Type u} (seed : BadSeq α) : Bad (minimalSeq seed) := by
  intro i j hij hsub
  have hi := chosen_stable seed i (j+1) (by omega)
  have hj := chosen_stable seed j (j+1) (by omega)
  apply (chosen seed (j+1)).property i j hij
  simpa only [hi,hj] using hsub

theorem minimalSeq_min {α : Type u} (seed : BadSeq α) (n : Nat) (t : BadSeq α)
    (hp : SamePrefix n t.val (minimalSeq seed)) :
    (minimalSeq seed n).length ≤ (t.val n).length := by
  apply (step_spec n (chosen seed n)).2 t
  intro i hi
  exact (hp i hi).trans (chosen_stable seed i n hi).symm

theorem bad_nonempty {α : Type u} {s : Nat → List α} (hb : Bad s) (i : Nat) :
    s i ≠ [] := by
  intro h
  apply hb i (i+1) (by omega)
  rw [h]
  exact List.nil_sublist _

/-- A finite family of individually eventually false predicates is eventually
    false simultaneously. -/
theorem finite_eventually_false {α : Type u} (l : List α) (P : α → Nat → Prop)
    (h : ∀ a, a ∈ l → ∃ N, ∀ i, N ≤ i → ¬ P a i) :
    ∃ N, ∀ i, N ≤ i → ∀ a, a ∈ l → ¬ P a i := by
  induction l with
  | nil => exact ⟨0, by simp⟩
  | cons a l ih =>
    obtain ⟨N, hN⟩ := h a (by simp)
    obtain ⟨M, hM⟩ := ih (fun b hb => h b (by simp [hb]))
    refine ⟨max N M, ?_⟩
    intro i hi b hb
    simp only [List.mem_cons] at hb
    rcases hb with rfl | hb
    · exact hN i (by omega)
    · exact hM i (by omega) b hb

/-- Infinite pigeonhole, with an explicit finite covering list. -/
theorem frequent_value {α : Type u} (l : List α) (f : Nat → α)
    (hf : ∀ i, f i ∈ l) : ∃ a, ∀ N, ∃ i, N ≤ i ∧ f i = a := by
  classical
  apply Classical.byContradiction
  intro hn
  have h : ∀ a, a ∈ l → ∃ N, ∀ i, N ≤ i → ¬ f i = a := by
    intro a _
    apply Classical.byContradiction
    intro hc
    apply hn
    refine ⟨a, ?_⟩
    intro N
    apply Classical.byContradiction
    intro hd
    exact hc ⟨N, fun i hi he => hd ⟨i, hi, he⟩⟩
  obtain ⟨N, hN⟩ := finite_eventually_false l (fun a i => f i = a) h
  exact hN N (Nat.le_refl _) (f N) (hf N) rfl

noncomputable def indices (P : Nat → Prop) (h : ∀ N, ∃ i, N ≤ i ∧ P i) : Nat → Nat
  | 0 => Classical.choose (h 0)
  | n+1 => Classical.choose (h (indices P h n + 1))

theorem indices_property (P : Nat → Prop) (h : ∀ N, ∃ i, N ≤ i ∧ P i) (n : Nat) :
    P (indices P h n) := by
  cases n with
  | zero => exact (Classical.choose_spec (h 0)).2
  | succ n => exact (Classical.choose_spec (h (indices P h n + 1))).2

theorem indices_succ (P : Nat → Prop) (h : ∀ N, ∃ i, N ≤ i ∧ P i) (n : Nat) :
    indices P h n < indices P h (n+1) := by
  exact (Classical.choose_spec (h (indices P h n + 1))).1

theorem strict_of_succ (f : Nat → Nat) (hf : ∀ n, f n < f (n+1)) :
    ∀ i j, i < j → f i < f j := by
  intro i j h
  induction j with
  | zero => omega
  | succ j ih =>
    by_cases he : i = j
    · subst i; exact hf j
    · have hlt : i < j := by omega
      exact Nat.lt_trans (ih hlt) (hf j)

theorem indices_strict (P : Nat → Prop) (h : ∀ N, ∃ i, N ≤ i ∧ P i)
    (i j : Nat) (hij : i < j) : indices P h i < indices P h j :=
  strict_of_succ _ (indices_succ P h) i j hij

theorem indices_zero_le (P : Nat → Prop) (h : ∀ N, ∃ i, N ≤ i ∧ P i)
    (i : Nat) : indices P h 0 ≤ indices P h i := by
  cases i with
  | zero => omega
  | succ i => exact Nat.le_of_lt (indices_strict P h 0 (i+1) (by omega))

/-- The finite-alphabet Higman lemma, proved here by the minimal-bad-sequence
    argument (not imported or assumed). -/
theorem higman_finite {α : Type u} (alphabet : List α)
    (hcover : ∀ a : α, a ∈ alphabet) (s : Nat → List α) :
    ∃ i j, i < j ∧ (s i).Sublist (s j) := by
  classical
  apply Classical.byContradiction
  intro hn
  have hb : Bad s := fun i j hij hsub => hn ⟨i,j,hij,hsub⟩
  let seed : BadSeq α := ⟨s,hb⟩
  let w := minimalSeq seed
  have hw : Bad w := minimalSeq_bad seed
  have hex : ∀ i, ∃ a : α, w i = a :: (w i).tail := by
    intro i
    have hne := bad_nonempty hw i
    cases he : w i with
    | nil => exact False.elim (hne he)
    | cons a t => exact ⟨a,rfl⟩
  let head : Nat → α := fun i => Classical.choose (hex i)
  have split : ∀ i, w i = head i :: (w i).tail :=
    fun i => Classical.choose_spec (hex i)
  obtain ⟨a, ha⟩ := frequent_value alphabet head (fun i => hcover _)
  let idx := indices (fun i => head i = a) ha
  have hidx : ∀ i j, i < j → idx i < idx j :=
    indices_strict _ ha
  have hidx0 : ∀ i, idx 0 ≤ idx i := indices_zero_le _ ha
  have hhead : ∀ i, head (idx i) = a := indices_property _ ha
  have hspl : ∀ i, w (idx i) = a :: (w (idx i)).tail := by
    intro i
    rw [← hhead i]
    exact split _
  let n := idx 0
  let t : Nat → List α := fun i => if i < n then w i else (w (idx (i-n))).tail
  have ht : Bad t := by
    intro i j hij hsub
    by_cases hj : j < n
    · have hi : i < n := by omega
      simp only [t, ite_eq_left hi, ite_eq_left hj] at hsub
      exact hw i j hij hsub
    · by_cases hi : i < n
      · simp only [t, ite_eq_left hi, ite_eq_right hj] at hsub
        have hle : n ≤ idx (j-n) := hidx0 _
        apply hw i (idx (j-n)) (by omega)
        exact hsub.trans (by rw [hspl (j-n)]; exact List.Sublist.cons _ (List.Sublist.refl _))
      · simp only [t, ite_eq_right hi, ite_eq_right hj] at hsub
        have hlt : i-n < j-n := by omega
        apply hw (idx (i-n)) (idx (j-n)) (hidx _ _ hlt)
        rw [hspl (i-n),hspl (j-n)]
        exact List.Sublist.cons_cons a hsub
  have hmin := minimalSeq_min seed n ⟨t,ht⟩ (by
    intro i hi
    simp only [t, ite_eq_left hi]
    rfl)
  have htn : t n = (w n).tail := by
    simp [t,n]
  change (w n).length ≤ (t n).length at hmin
  rw [htn] at hmin
  have hne := bad_nonempty hw n
  cases he : w n with
  | nil => exact hne he
  | cons b l => simp [he] at hmin; omega


/-- Every length-n word over a finite alphabet is enumerated by this list. -/
def allWords {α : Type u} (alphabet : List α) : Nat → List (List α)
  | 0 => [[]]
  | n+1 => alphabet.flatMap fun a => (allWords alphabet n).map (fun w => a :: w)

theorem mem_allWords {α : Type u} (alphabet : List α) (cover : ∀ a : α, a ∈ alphabet)
    (w : List α) : w ∈ allWords alphabet w.length := by
  induction w with
  | nil => simp [allWords]
  | cons a w ih =>
    simp only [List.length_cons, allWords, List.mem_flatMap, List.mem_map]
    exact ⟨a, cover a, w, ih, rfl⟩

/-- A sublist comes with strictly increasing position matching. -/
theorem sublist_embedding {α : Type u} {xs ys : List α} (h : xs.Sublist ys) :
    ∃ f : Fin xs.length → Fin ys.length,
      (∀ i j, i < j → f i < f j) ∧ ∀ i, xs[i.val] = ys[(f i).val] := by
  induction h with
  | slnil =>
    exact ⟨fun i => Fin.elim0 i, fun i => Fin.elim0 i, fun i => Fin.elim0 i⟩
  | @cons l₁ l₂ a h ih =>
    obtain ⟨f,hf,he⟩ := ih
    refine ⟨fun i => (f i).succ, ?_, ?_⟩
    · intro i j hij
      exact Fin.succ_lt_succ_iff.mpr (hf i j hij)
    · intro i
      simpa only [Fin.val_succ,List.getElem_cons_succ] using he i
  | @cons_cons l₁ l₂ a h ih =>
    obtain ⟨f,hf,he⟩ := ih
    let g : Fin (l₁.length+1) → Fin (l₂.length+1) := Fin.cases 0 (fun i => (f i).succ)
    refine ⟨g, ?_, ?_⟩
    · intro i j hij
      refine Fin.cases (motive := fun i => i < j → g i < g j) ?_ ?_ i hij
      · intro hj
        refine Fin.cases (motive := fun j => 0 < j → g 0 < g j) ?_ ?_ j hj
        · intro hh; exact False.elim (Nat.lt_irrefl _ hh)
        · intro j _
          simp [g,Fin.lt_def]
      · intro i hj
        refine Fin.cases (motive := fun j => i.succ < j → g i.succ < g j) ?_ ?_ j hj
        · intro hh
          have hh' : i.val+1 < 0 := hh
          omega
        · intro j hh
          simpa [g] using Fin.succ_lt_succ_iff.mpr (hf i j (Fin.succ_lt_succ_iff.mp hh))
    · intro i
      refine Fin.cases (motive := fun i => (a::l₁)[i.val] = (a::l₂)[(g i).val]) ?_ ?_ i
      · simp [g]
      · intro j; simpa [g] using he j

/-- The length casts in the preceding statement disappear for finite functions. -/
theorem ofFn_sublist_embedding {α : Type u} {n m : Nat} {w : Fin n → α} {v : Fin m → α}
    (h : (List.ofFn w).Sublist (List.ofFn v)) :
    ∃ f : Fin n → Fin m, (∀ i j, i < j → f i < f j) ∧ ∀ i, w i = v (f i) := by
  obtain ⟨f,hf,he⟩ := sublist_embedding h
  let g : Fin n → Fin m := fun i => ⟨(f (Fin.cast List.length_ofFn.symm i)).val,
    by simpa only [List.length_ofFn] using (f (Fin.cast List.length_ofFn.symm i)).isLt⟩
  refine ⟨g, ?_, ?_⟩
  · intro i j hij
    exact hf _ _ hij
  · intro i
    have hh := he (Fin.cast List.length_ofFn.symm i)
    simpa [g,List.getElem_ofFn] using hh

/-- An ordered surjection from m to n, with explicit certified first fibers.
    These conditions are precisely surjectivity and increasing first occurrences. -/
structure OrderedSurj (m n : Nat) where
  map : Fin m → Fin n
  first : Fin n → Fin m
  right_inverse : ∀ i, map (first i) = i
  earliest : ∀ j, first (map j) ≤ j
  ordered : ∀ i j, i < j → first i < first j

theorem orderedSurj_injective_pullback {α : Type u} {m n : Nat} (s : OrderedSurj m n)
    {w v : Fin n → α} (h : ∀ j, w (s.map j) = v (s.map j)) : w = v := by
  funext i
  simpa only [s.right_inverse i] using h (s.first i)

/-- A first occurrence in a word. -/
def First {α : Type u} {n : Nat} (w : Fin n → α) (i : Fin n) : Prop :=
  ∀ j, j < i → w j ≠ w i

noncomputable def tag {α : Type u} {n : Nat} (w : Fin n → α) (i : Fin n) : α × Bool := by
  classical
  exact (w i, if First w i then true else false)

theorem tag_fst {α : Type u} {n : Nat} (w : Fin n → α) (i : Fin n) :
    (tag w i).1 = w i := rfl

theorem tag_first {α : Type u} {n : Nat} (w : Fin n → α) (i : Fin n) :
    (tag w i).2 = true ↔ First w i := by
  classical
  unfold tag
  by_cases h : First w i <;> simp [h]

/-- A tagged sublist with equal support produces an actual ordered surjection. -/
theorem tagged_embedding_ordered {α : Type u} {n m : Nat} {w : Fin n → α} {v : Fin m → α}
    (support : ∀ j : Fin m, ∃ i : Fin n, w i = v j)
    (f : Fin n → Fin m) (hf : ∀ i j, i < j → f i < f j)
    (htag : ∀ i, tag w i = tag v (f i)) :
    ∃ s : OrderedSurj m n, ∀ j, w (s.map j) = v j := by
  classical
  have hmatch : ∀ i, w i = v (f i) := fun i => congrArg Prod.fst (htag i)
  have hfFirst : ∀ i, First w i → First v (f i) := by
    intro i hi
    apply (tag_first v (f i)).mp
    rw [← htag i]
    exact (tag_first w i).mpr hi
  have f_inj : ∀ i j, f i = f j → i = j := by
    intro i j h
    apply Fin.eq_of_val_eq
    by_cases h1 : i.val < j.val
    · have hlt := hf i j h1
      rw [h] at hlt
      exact False.elim (Nat.lt_irrefl _ hlt)
    · by_cases h2 : j.val < i.val
      · have hlt := hf j i h2
        rw [h] at hlt
        exact False.elim (Nat.lt_irrefl _ hlt)
      · omega
  let g : Fin m → Fin n := fun j => Classical.choose (exists_min_measure
      (fun i : Fin n => w i = v j) Fin.val (support j))
  have gspec : ∀ j, w (g j) = v j ∧ ∀ i, w i = v j → (g j).val ≤ i.val := by
    intro j
    exact Classical.choose_spec (exists_min_measure (fun i : Fin n => w i = v j) Fin.val (support j))
  have gFirst : ∀ j, First w (g j) := by
    intro j i hi he
    have hle := (gspec j).2 i (he.trans (gspec j).1)
    have hlt : i.val < (g j).val := hi
    omega
  have gEarliest : ∀ j, f (g j) ≤ j := by
    intro j
    apply Nat.le_of_not_gt
    intro hlt
    have hF := hfFirst (g j) (gFirst j)
    apply hF j hlt
    exact (gspec j).1.symm.trans (hmatch (g j))
  let σ : Fin m → Fin n := fun j =>
    if h : ∃ i, f i = j then Classical.choose h else g j
  have hsec : ∀ i, σ (f i) = i := by
    intro i
    have h : ∃ k, f k = f i := ⟨i,rfl⟩
    unfold σ
    rw [dite_eq_left h]
    exact f_inj _ _ (Classical.choose_spec h)
  have hearly : ∀ j, f (σ j) ≤ j := by
    intro j
    by_cases h : ∃ i, f i = j
    · unfold σ; rw [dite_eq_left h,Classical.choose_spec h]
      exact Nat.le_refl _
    · unfold σ; rw [dite_eq_right h]
      exact gEarliest j
  refine ⟨⟨σ,f,hsec,hearly,hf⟩, ?_⟩
  intro j
  change w (σ j) = v j
  by_cases h : ∃ i, f i = j
  · unfold σ
    rw [dite_eq_left h, hmatch, Classical.choose_spec h]
  · unfold σ; rw [dite_eq_right h]
    exact (gspec j).1


/-- Basis word with a coefficient color and an arbitrary finite degree. -/
structure Index (α : Type u) (β : Type v) where
  degree : Nat
  color : β
  word : Fin degree → α

def Divides {α : Type u} {β : Type v} (x y : Index α β) : Prop :=
  x.color = y.color ∧ ∃ s : OrderedSurj y.degree x.degree, ∀ j, x.word (s.map j) = y.word j

noncomputable def supportBits {α : Type u} (alphabet : List α) {n : Nat}
    (w : Fin n → α) : List Bool := by
  classical
  exact alphabet.map fun a => if ∃ i, w i = a then true else false

theorem supportBits_length {α : Type u} (alphabet : List α) {n : Nat}
    (w : Fin n → α) : (supportBits alphabet w).length = alphabet.length := by
  simp [supportBits]

theorem supportBits_eq_support {α : Type u} (alphabet : List α) (ha : ∀ a : α, a ∈ alphabet)
    {n m : Nat} {w : Fin n → α} {v : Fin m → α}
    (h : supportBits alphabet w = supportBits alphabet v) :
    ∀ j : Fin m, ∃ i : Fin n, w i = v j := by
  classical
  intro j
  unfold supportBits at h
  have hh := List.map_inj_left.mp h (v j) (ha _)
  have he : ∃ k : Fin m, v k = v j := ⟨j,rfl⟩
  rw [ite_eq_left he] at hh
  by_cases hw : ∃ i : Fin n, w i = v j
  · exact hw
  · simp [hw] at hh

/-- The actual ordered-surjection divisibility on colored finite words is WQO. -/
theorem ordered_divisibility_wqo {α : Type u} {β : Type v}
    (alphabet : List α) (ha : ∀ a : α, a ∈ alphabet)
    (colors : List β) (hc : ∀ c : β, c ∈ colors)
    (f : Nat → Index α β) : ∃ i j, i < j ∧ Divides (f i) (f j) := by
  classical
  let sig : Nat → β × List Bool := fun i => ((f i).color,supportBits alphabet (f i).word)
  let sigList := colors.flatMap fun c =>
    (allWords [false,true] alphabet.length).map fun bits => (c,bits)
  have hs : ∀ i, sig i ∈ sigList := by
    intro i
    apply List.mem_flatMap.mpr
    refine ⟨(f i).color,hc _,List.mem_map.mpr ⟨supportBits alphabet (f i).word,?_,rfl⟩⟩
    have hb := mem_allWords [false,true] (fun a : Bool => by cases a <;> simp) (supportBits alphabet (f i).word)
    rw [supportBits_length] at hb
    exact hb
  obtain ⟨s,hfreq⟩ := frequent_value sigList sig hs
  let idx := indices (fun i => sig i = s) hfreq
  have hidx : ∀ i j, i < j → idx i < idx j := indices_strict _ hfreq
  have heq : ∀ i j, sig (idx i) = sig (idx j) := by
    intro i j
    exact (indices_property _ hfreq i).trans (indices_property _ hfreq j).symm
  let taggedAlphabet := alphabet.flatMap fun a => [(a,false),(a,true)]
  have ht : ∀ ab : α × Bool, ab ∈ taggedAlphabet := by
    rintro ⟨a,b⟩
    exact List.mem_flatMap.mpr ⟨a,ha a, by cases b <;> simp⟩
  obtain ⟨i,j,hij,hsub⟩ := higman_finite taggedAlphabet ht
      (fun i => List.ofFn (tag (f (idx i)).word))
  obtain ⟨g,hg,hmatch⟩ := ofFn_sublist_embedding hsub
  have hsupport : ∀ k : Fin (f (idx j)).degree,
      ∃ l : Fin (f (idx i)).degree, (f (idx i)).word l = (f (idx j)).word k :=
    supportBits_eq_support alphabet ha (congrArg Prod.snd (heq i j))
  obtain ⟨surj,hsurj⟩ := tagged_embedding_ordered hsupport g hg hmatch
  exact ⟨idx i,idx j,hidx i j hij,congrArg Prod.fst (heq i j),surj,hsurj⟩

/-- Lex order expressed by the first unequal coordinate. -/
def LexLess {α : Type u} {n : Nat} (lt : α → α → Prop) (w v : Fin n → α) : Prop :=
  ∃ i : Fin n, (∀ j, j < i → w j = v j) ∧ lt (w i) (v i)

theorem ordered_lex_preserved {α : Type u} {n m : Nat} (lt : α → α → Prop)
    (s : OrderedSurj m n) {w v : Fin n → α} (h : LexLess lt w v) :
    LexLess lt (fun j => w (s.map j)) (fun j => v (s.map j)) := by
  obtain ⟨i,hi,hlt⟩ := h
  refine ⟨s.first i, ?_, ?_⟩
  · intro j hj
    apply hi
    have hs := s.earliest j
    by_cases hlt : s.map j < i
    · exact hlt
    · have hge : i ≤ s.map j := Nat.le_of_not_gt hlt
      by_cases he : s.map j = i
      · rw [he] at hs
        exact False.elim (by omega)
      · have hneq : (s.map j).val ≠ i.val := fun hh => he (Fin.eq_of_val_eq hh)
        have hit : i < s.map j := by omega
        have hord := s.ordered i (s.map j) hit
        exact False.elim (by omega)
  · simpa only [s.right_inverse i] using hlt

/-- Upward-closed families over a WQO cannot grow strictly forever. -/
def Upward {X : Type u} (R : X → X → Prop) (U : X → Prop) : Prop :=
  ∀ x y, U x → R x y → U y

theorem monotone_of_succ {X : Type u} (U : Nat → X → Prop)
    (h : ∀ n x, U n x → U (n+1) x) :
    ∀ i j, i ≤ j → ∀ x, U i x → U j x := by
  intro i j hij x hx
  induction j with
  | zero =>
    have he : i = 0 := by omega
    simpa [he] using hx
  | succ j ih =>
    by_cases he : i = j+1
    · simpa [he] using hx
    · exact h j x (ih (by omega))

theorem wqo_no_strict_upward_chain {X : Type u} (R : X → X → Prop)
    (wqo : ∀ f : Nat → X, ∃ i j, i < j ∧ R (f i) (f j))
    (U : Nat → X → Prop) (up : ∀ n, Upward R (U n))
    (mono : ∀ n x, U n x → U (n+1) x) :
    ¬ ∀ n, ∃ x, U (n+1) x ∧ ¬ U n x := by
  classical
  intro strict
  let f : Nat → X := fun n => Classical.choose (strict n)
  have hf : ∀ n, U (n+1) (f n) ∧ ¬ U n (f n) :=
    fun n => Classical.choose_spec (strict n)
  obtain ⟨i,j,hij,hR⟩ := wqo f
  have hi : U j (f i) := monotone_of_succ U mono (i+1) j (by omega) _ (hf i).1
  exact (hf j).2 (up j (f i) (f j) hi hR)

/-- Concrete leading-set ACC for colored ordered-surjection divisibility. -/
theorem ordered_no_strict_upward_chain {α : Type u} {β : Type v}
    (alphabet : List α) (ha : ∀ a : α, a ∈ alphabet)
    (colors : List β) (hc : ∀ c : β, c ∈ colors)
    (U : Nat → Index α β → Prop) (up : ∀ n, Upward Divides (U n))
    (mono : ∀ n x, U n x → U (n+1) x) :
    ¬ ∀ n, ∃ x, U (n+1) x ∧ ¬ U n x :=
  wqo_no_strict_upward_chain Divides (ordered_divisibility_wqo alphabet ha colors hc) U up mono


/-- A strict total order, in the minimal form needed here. -/
structure StrictTotal (α : Type u) where
  lt : α → α → Prop
  irrefl : ∀ a, ¬ lt a a
  trans : ∀ a b c, lt a b → lt b c → lt a c
  trichotomy : ∀ a b, lt a b ∨ a = b ∨ lt b a

def StrictTotal.reverse {α : Type u} (o : StrictTotal α) : StrictTotal α where
  lt a b := o.lt b a
  irrefl := o.irrefl
  trans a b c h1 h2 := o.trans c b a h2 h1
  trichotomy a b := by
    rcases o.trichotomy b a with h | h | h
    · exact Or.inl h
    · exact Or.inr (Or.inl h.symm)
    · exact Or.inr (Or.inr h)

theorem StrictTotal.asymm {α : Type u} (o : StrictTotal α) {a b : α}
    (h : o.lt a b) : ¬ o.lt b a := fun h' => o.irrefl a (o.trans a b a h h')

theorem lex_irrefl {α : Type u} {n : Nat} (o : StrictTotal α) (w : Fin n → α) :
    ¬ LexLess o.lt w w := by
  rintro ⟨i,_,h⟩
  exact o.irrefl _ h

theorem lex_trans {α : Type u} {n : Nat} (o : StrictTotal α) (w v z : Fin n → α)
    (h1 : LexLess o.lt w v) (h2 : LexLess o.lt v z) : LexLess o.lt w z := by
  obtain ⟨i,hi,hil⟩ := h1
  obtain ⟨j,hj,hjl⟩ := h2
  by_cases hij : i < j
  · refine ⟨i,fun k hk => (hi k hk).trans (hj k (by omega)),?_⟩
    rw [← hj i hij]
    exact hil
  · by_cases hji : j < i
    · refine ⟨j,fun k hk => (hi k (by omega)).trans (hj k hk),?_⟩
      rw [hi j hji]
      exact hjl
    · have he : i = j := Fin.eq_of_val_eq (by omega)
      subst j
      exact ⟨i,fun k hk => (hi k hk).trans (hj k hk),o.trans _ _ _ hil hjl⟩

theorem lex_trichotomy {α : Type u} {n : Nat} (o : StrictTotal α) (w v : Fin n → α) :
    LexLess o.lt w v ∨ w = v ∨ LexLess o.lt v w := by
  classical
  by_cases he : w = v
  · exact Or.inr (Or.inl he)
  · have hex : ∃ i : Fin n, w i ≠ v i := by
      apply Classical.byContradiction
      intro hn
      apply he
      funext i
      apply Classical.byContradiction
      intro h
      exact hn ⟨i,h⟩
    obtain ⟨i,hi,hmin⟩ := exists_min_measure (fun i : Fin n => w i ≠ v i) Fin.val hex
    have hb : ∀ j, j < i → w j = v j := by
      intro j hj
      apply Classical.byContradiction
      intro hn
      have hl := hmin j hn
      omega
    rcases o.trichotomy (w i) (v i) with h | h | h
    · exact Or.inl ⟨i,hb,h⟩
    · exact False.elim (hi h)
    · exact Or.inr (Or.inr ⟨i,fun j hj => (hb j hj).symm,h⟩)

def lexOrder {α : Type u} (o : StrictTotal α) (n : Nat) : StrictTotal (Fin n → α) where
  lt := LexLess o.lt
  irrefl := lex_irrefl o
  trans := lex_trans o
  trichotomy := lex_trichotomy o

/-- Lexicographic product with the first factor primary. -/
def productOrder {α : Type u} {β : Type v} (oa : StrictTotal α) (ob : StrictTotal β) :
    StrictTotal (α × β) where
  lt x y := oa.lt x.1 y.1 ∨ x.1 = y.1 ∧ ob.lt x.2 y.2
  irrefl x := by
    rintro (h|⟨_,h⟩)
    · exact oa.irrefl _ h
    · exact ob.irrefl _ h
  trans x y z hxy hyz := by
    rcases hxy with hxy | ⟨hexy,hxy⟩ <;> rcases hyz with hyz | ⟨heyz,hyz⟩
    · exact Or.inl (oa.trans _ _ _ hxy hyz)
    · exact Or.inl (heyz ▸ hxy)
    · exact Or.inl (hexy.symm ▸ hyz)
    · exact Or.inr ⟨hexy.trans heyz,ob.trans _ _ _ hxy hyz⟩
  trichotomy x y := by
    rcases oa.trichotomy x.1 y.1 with h | h | h
    · exact Or.inl (Or.inl h)
    · rcases ob.trichotomy x.2 y.2 with hh | hh | hh
      · exact Or.inl (Or.inr ⟨h,hh⟩)
      · exact Or.inr (Or.inl (Prod.ext h hh))
      · exact Or.inr (Or.inr (Or.inr ⟨h.symm,hh⟩))
    · exact Or.inr (Or.inr (Or.inl h))

abbrev Basis (α : Type u) (β : Type v) (n : Nat) := β × (Fin n → α)

def basisOrder {α : Type u} {β : Type v} (oa : StrictTotal α) (ob : StrictTotal β) (n : Nat) :
    StrictTotal (Basis α β n) := productOrder ob (lexOrder oa n)

def basisMap {α : Type u} {β : Type v} {m n : Nat} (s : OrderedSurj m n)
    (b : Basis α β n) : Basis α β m := (b.1,fun j => b.2 (s.map j))

theorem basisMap_inj {α : Type u} {β : Type v} {m n : Nat} (s : OrderedSurj m n)
    (b c : Basis α β n) (h : basisMap s b = basisMap s c) : b = c := by
  refine Prod.ext ?_ ?_
  · exact congrArg (fun p : Basis α β m => p.1) h
  · exact orderedSurj_injective_pullback s (fun j => congrFun (congrArg (fun p : Basis α β m => p.2) h) j)

theorem basisMap_ordered {α : Type u} {β : Type v} (oa : StrictTotal α) (ob : StrictTotal β)
    {m n : Nat} (s : OrderedSurj m n) {b c : Basis α β n}
    (h : (basisOrder oa ob n).lt b c) :
    (basisOrder oa ob m).lt (basisMap s b) (basisMap s c) := by
  rcases h with h | ⟨he,h⟩
  · exact Or.inl h
  · exact Or.inr ⟨he,ordered_lex_preserved oa.lt s h⟩

/-- Finite enumeration of all functions on a finite ordinal. -/
noncomputable def enumFunctions {α : Type u} (alphabet : List α) (n : Nat) : List (Fin n → α) := by
  classical
  exact (allWords alphabet n).filterMap fun w =>
    if h : w.length = n then some (fun i => w[i.val]'(by omega)) else none

theorem enumFunctions_cover {α : Type u} (alphabet : List α) (ha : ∀ a : α, a ∈ alphabet)
    (n : Nat) (w : Fin n → α) : w ∈ enumFunctions alphabet n := by
  classical
  unfold enumFunctions
  apply List.mem_filterMap.mpr
  refine ⟨List.ofFn w,?_,?_⟩
  · have h := mem_allWords alphabet ha (List.ofFn w)
    rwa [List.length_ofFn] at h
  · rw [dite_eq_left List.length_ofFn]
    congr
    funext i
    simp [List.getElem_ofFn]

noncomputable def enumBasis {α : Type u} {β : Type v} (alphabet : List α) (colors : List β) (n : Nat) :
    List (Basis α β n) := colors.flatMap fun c => (enumFunctions alphabet n).map fun w => (c,w)

theorem enumBasis_cover {α : Type u} {β : Type v} (alphabet : List α) (ha : ∀ a : α, a ∈ alphabet)
    (colors : List β) (hc : ∀ c : β, c ∈ colors) (n : Nat) (b : Basis α β n) :
    b ∈ enumBasis alphabet colors n := by
  exact List.mem_flatMap.mpr ⟨b.1,hc _,List.mem_map.mpr ⟨b.2,enumFunctions_cover alphabet ha n _,rfl⟩⟩

/-- Finite maximum of a nonempty predicate with respect to a strict total order. -/
theorem finite_max {α : Type u} (o : StrictTotal α) (xs : List α) (P : α → Prop)
    (hex : ∃ x, x ∈ xs ∧ P x) :
    ∃ x, x ∈ xs ∧ P x ∧ ∀ y, y ∈ xs → P y → ¬ o.lt x y := by
  classical
  induction xs with
  | nil => simp at hex
  | cons a xs ih =>
    by_cases htail : ∃ x, x ∈ xs ∧ P x
    · obtain ⟨b,hb,hPb,hmax⟩ := ih htail
      by_cases ha : P a
      · by_cases hab : o.lt b a
        · refine ⟨a,by simp,ha,?_⟩
          intro y hy hPy hylt
          simp only [List.mem_cons] at hy
          rcases hy with rfl | hy
          · exact o.irrefl _ hylt
          · exact hmax y hy hPy (o.trans _ _ _ hab hylt)
        · refine ⟨b,by simp [hb],hPb,?_⟩
          intro y hy hPy
          simp only [List.mem_cons] at hy
          rcases hy with rfl | hy
          · exact hab
          · exact hmax _ hy hPy
      · refine ⟨b,by simp [hb],hPb,?_⟩
        intro y hy hPy
        simp only [List.mem_cons] at hy
        rcases hy with rfl | hy
        · exact False.elim (ha hPy)
        · exact hmax _ hy hPy
    · obtain ⟨x,hx,hPx⟩ := hex
      simp only [List.mem_cons] at hx
      have hPa : P a := by
        rcases hx with rfl | hx
        · exact hPx
        · exact False.elim (htail ⟨x,hx,hPx⟩)
      refine ⟨a,by simp,hPa,?_⟩
      intro y hy hPy
      simp only [List.mem_cons] at hy
      rcases hy with rfl | hy
      · exact o.irrefl _
      · exact False.elim (htail ⟨y,hy,hPy⟩)

/-- Every finite type supplied with an explicit cover admits a strict total order. -/
noncomputable def orderFromList {α : Type u} (xs : List α) (cover : ∀ a : α, a ∈ xs) : StrictTotal α := by
  classical
  let rank : α → Nat := fun a => (Classical.choose (List.mem_iff_getElem.mp (cover a)))
  have hr : ∀ a, ∃ h : rank a < xs.length, xs[rank a] = a := fun a =>
    Classical.choose_spec (List.mem_iff_getElem.mp (cover a))
  have inj : ∀ a b, rank a = rank b → a = b := by
    intro a b h
    obtain ⟨ha,hea⟩ := hr a
    obtain ⟨hb,heb⟩ := hr b
    have he : xs[rank a] = xs[rank b] := by simp [h]
    exact hea.symm.trans (he.trans heb)
  exact ⟨fun a b => rank a < rank b,fun a => Nat.lt_irrefl _,
    fun _ _ _ => Nat.lt_trans,fun a b => by
      by_cases h : rank a < rank b
      · exact Or.inl h
      · by_cases he : rank a = rank b
        · exact Or.inr (Or.inl (inj a b he))
        · exact Or.inr (Or.inr (by omega))⟩


universe w

/-- Ordinary commutative field operations and axioms. No imported algebraic
    library is needed; we use only these standard equations. -/
structure FieldOps (K : Type w) where
  zero : K
  one : K
  add : K → K → K
  neg : K → K
  mul : K → K → K
  inv : K → K
  add_assoc : ∀ a b c, add (add a b) c = add a (add b c)
  add_comm : ∀ a b, add a b = add b a
  add_zero : ∀ a, add a zero = a
  add_neg : ∀ a, add a (neg a) = zero
  mul_assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  mul_comm : ∀ a b, mul a b = mul b a
  mul_one : ∀ a, mul a one = a
  mul_zero : ∀ a, mul a zero = zero
  mul_add : ∀ a b c, mul a (add b c) = add (mul a b) (mul a c)
  inv_cancel : ∀ a, a ≠ zero → mul (inv a) a = one
  zero_ne_one : zero ≠ one

theorem FieldOps.zero_add {K : Type w} (F : FieldOps K) (a : K) : F.add F.zero a = a := by
  rw [F.add_comm,F.add_zero]

theorem FieldOps.neg_zero {K : Type w} (F : FieldOps K) : F.neg F.zero = F.zero := by
  have h := F.add_neg F.zero
  rwa [F.zero_add] at h

theorem FieldOps.add_sub_cancel {K : Type w} (F : FieldOps K) (a b : K) :
    F.add (F.add a (F.neg b)) b = a := by
  rw [F.add_assoc,F.add_comm (F.neg b) b,F.add_neg,F.add_zero]

theorem FieldOps.ratio_cancel {K : Type w} (F : FieldOps K) (a b : K) (hb : b ≠ F.zero) :
    F.mul (F.mul a (F.inv b)) b = a := by
  rw [F.mul_assoc,F.inv_cancel b hb,F.mul_one]

abbrev Vec (K : Type w) (I : Type u) := I → K

def vzero {K : Type w} {I : Type u} (F : FieldOps K) : Vec K I := fun _ => F.zero
def vadd {K : Type w} {I : Type u} (F : FieldOps K) (v u : Vec K I) : Vec K I :=
  fun b => F.add (v b) (u b)
def vneg {K : Type w} {I : Type u} (F : FieldOps K) (v : Vec K I) : Vec K I :=
  fun b => F.neg (v b)
def vsmul {K : Type w} {I : Type u} (F : FieldOps K) (a : K) (v : Vec K I) : Vec K I :=
  fun b => F.mul a (v b)
def vsub {K : Type w} {I : Type u} (F : FieldOps K) (v u : Vec K I) : Vec K I :=
  vadd F v (vneg F u)

/-- Actual subspaces of coordinate vector spaces. -/
structure Subspace {K : Type w} (F : FieldOps K) (I : Type u) where
  mem : Vec K I → Prop
  zero_mem : mem (vzero F)
  add_mem : ∀ v u, mem v → mem u → mem (vadd F v u)
  neg_mem : ∀ v, mem v → mem (vneg F v)
  smul_mem : ∀ a v, mem v → mem (vsmul F a v)

theorem Subspace.sub_mem {K : Type w} {F : FieldOps K} {I : Type u}
    (M : Subspace F I) {v u : Vec K I} (hv : M.mem v) (hu : M.mem u) : M.mem (vsub F v u) :=
  M.add_mem v (vneg F u) hv (M.neg_mem u hu)

/-- Leading coordinate in a finite ordered basis. -/
def Leading {K : Type w} {I : Type u} (F : FieldOps K) (o : StrictTotal I)
    (v : Vec K I) (b : I) : Prop :=
  v b ≠ F.zero ∧ ∀ c, o.lt b c → v c = F.zero

theorem leading_exists {K : Type w} {I : Type u} (F : FieldOps K) (o : StrictTotal I)
    (xs : List I) (cover : ∀ i : I, i ∈ xs) (v : Vec K I) (hv : v ≠ vzero F) :
    ∃ b, Leading F o v b := by
  classical
  have hex : ∃ b : I, v b ≠ F.zero := by
    apply Classical.byContradiction
    intro hn
    apply hv
    funext b
    apply Classical.byContradiction
    intro hb
    exact hn ⟨b,hb⟩
  obtain ⟨b,hb⟩ := hex
  obtain ⟨c,_,hc,hmax⟩ := finite_max o xs (fun c => v c ≠ F.zero) ⟨b,cover b,hb⟩
  refine ⟨c,hc,?_⟩
  intro j hj
  apply Classical.byContradiction
  intro hne
  exact hmax j (cover j) hne hj

theorem leading_unique {K : Type w} {I : Type u} (F : FieldOps K) (o : StrictTotal I)
    {v : Vec K I} {b c : I} (hb : Leading F o v b) (hc : Leading F o v c) : b = c := by
  rcases o.trichotomy b c with h | h | h
  · exact False.elim (hc.1 (hb.2 c h))
  · exact h
  · exact False.elim (hb.1 (hc.2 b h))

def Leads {K : Type w} {I : Type u} {F : FieldOps K} (o : StrictTotal I)
    (M : Subspace F I) (b : I) : Prop := ∃ v, M.mem v ∧ Leading F o v b

theorem leads_mono {K : Type w} {I : Type u} {F : FieldOps K} (o : StrictTotal I)
    {M N : Subspace F I} (h : ∀ v, M.mem v → N.mem v) {b : I} (hb : Leads o M b) : Leads o N b := by
  obtain ⟨v,hv,hl⟩ := hb
  exact ⟨v,h v hv,hl⟩

/-- Strict subspace inclusion gives strict leading-coordinate inclusion. The
    proof carries out a Gaussian pivot cancellation and uses finite minimality. -/
theorem strict_subspace_strict_leads {K : Type w} {I : Type u} {F : FieldOps K}
    (o : StrictTotal I) (xs : List I) (cover : ∀ i : I, i ∈ xs)
    (M N : Subspace F I) (inc : ∀ v, M.mem v → N.mem v)
    (strict : ∃ v, N.mem v ∧ ¬ M.mem v) : ∃ b, Leads o N b ∧ ¬ Leads o M b := by
  classical
  apply Classical.byContradiction
  intro hn
  have allleads : ∀ b, Leads o N b → Leads o M b := by
    intro b hb
    apply Classical.byContradiction
    intro hm
    exact hn ⟨b,hb,hm⟩
  let badLead : I → Prop := fun b => ∃ v, N.mem v ∧ ¬ M.mem v ∧ Leading F o v b
  obtain ⟨v,hvN,hvM⟩ := strict
  have hvzero : v ≠ vzero F := fun he => hvM (he.symm ▸ M.zero_mem)
  obtain ⟨b,hb⟩ := leading_exists F o xs cover v hvzero
  obtain ⟨c,_,hc,hmin⟩ := finite_max o.reverse xs badLead ⟨b,cover b,⟨v,hvN,hvM,hb⟩⟩
  obtain ⟨y,hyN,hyM,hyl⟩ := hc
  obtain ⟨z,hzM,hzl⟩ := allleads c ⟨y,hyN,hyl⟩
  let a := F.mul (y c) (F.inv (z c))
  let t := vsmul F a z
  let r := vsub F y t
  have htM : M.mem t := M.smul_mem a z hzM
  have hrN : N.mem r := N.sub_mem hyN (inc _ htM)
  have hrM : ¬ M.mem r := by
    intro hr
    apply hyM
    have he : vadd F r t = y := by
      funext i
      exact F.add_sub_cancel (y i) (t i)
    rw [← he]
    exact M.add_mem r t hr htM
  have hrc : r c = F.zero := by
    change F.add (y c) (F.neg (F.mul (F.mul (y c) (F.inv (z c))) (z c))) = F.zero
    rw [F.ratio_cancel _ _ hzl.1,F.add_neg]
  have hrAbove : ∀ j, o.lt c j → r j = F.zero := by
    intro j hj
    change F.add (y j) (F.neg (F.mul a (z j))) = F.zero
    rw [hyl.2 j hj,hzl.2 j hj,F.mul_zero,F.neg_zero,F.add_zero]
  have hrzero : r ≠ vzero F := fun he => hrM (he.symm ▸ M.zero_mem)
  obtain ⟨d,hd⟩ := leading_exists F o xs cover r hrzero
  have hdc : o.lt d c := by
    rcases o.trichotomy d c with h | h | h
    · exact h
    · exact False.elim (hd.1 (h.symm ▸ hrc))
    · exact False.elim (hd.1 (hrAbove d h))
  exact hmin d (cover d) ⟨r,hrN,hrM,hd⟩ hdc

/-- The linear map on ambient dual coordinate spaces: inject basis words by
    ordered pullback and extend coefficients by zero. -/
noncomputable def push {K : Type w} {α : Type u} {β : Type v} (F : FieldOps K)
    {m n : Nat} (s : OrderedSurj m n) (v : Vec K (Basis α β n)) : Vec K (Basis α β m) := by
  classical
  exact fun b => if h : ∃ a : Basis α β n, basisMap s a = b then v (Classical.choose h) else F.zero

theorem push_on_image {K : Type w} {α : Type u} {β : Type v} (F : FieldOps K)
    {m n : Nat} (s : OrderedSurj m n) (v : Vec K (Basis α β n)) (b : Basis α β n) :
    push F s v (basisMap s b) = v b := by
  classical
  have hex : ∃ a : Basis α β n, basisMap s a = basisMap s b := ⟨b,rfl⟩
  unfold push
  rw [dite_eq_left hex]
  exact congrArg v (basisMap_inj s _ _ (Classical.choose_spec hex))

theorem push_off_image {K : Type w} {α : Type u} {β : Type v} (F : FieldOps K)
    {m n : Nat} (s : OrderedSurj m n) (v : Vec K (Basis α β n)) (b : Basis α β m)
    (h : ¬ ∃ a : Basis α β n, basisMap s a = b) : push F s v b = F.zero := by
  classical
  unfold push
  rw [dite_eq_right h]

theorem push_leading {K : Type w} {α : Type u} {β : Type v} (F : FieldOps K)
    (oa : StrictTotal α) (ob : StrictTotal β) {m n : Nat} (s : OrderedSurj m n)
    (v : Vec K (Basis α β n)) (b : Basis α β n) (hl : Leading F (basisOrder oa ob n) v b) :
    Leading F (basisOrder oa ob m) (push F s v) (basisMap s b) := by
  classical
  refine ⟨by rw [push_on_image]; exact hl.1,?_⟩
  intro c hc
  by_cases hex : ∃ a : Basis α β n, basisMap s a = c
  · obtain ⟨a,rfl⟩ := hex
    rw [push_on_image]
    apply hl.2
    rcases (basisOrder oa ob n).trichotomy b a with h | h | h
    · exact h
    · subst a
      exact False.elim ((basisOrder oa ob m).irrefl _ hc)
    · exact False.elim ((basisOrder oa ob m).asymm hc (basisMap_ordered oa ob s h))
  · exact push_off_image F s v c hex

/-- Compatible families of genuine linear subspaces in every finite degree. -/
structure CompatibleFamily {K : Type w} (F : FieldOps K) (α : Type u) (β : Type v) where
  space : (n : Nat) → Subspace F (Basis α β n)
  compatible : ∀ m n (s : OrderedSurj m n) v, (space n).mem v → (space m).mem (push F s v)

def FamilyIncl {K : Type w} {F : FieldOps K} {α : Type u} {β : Type v}
    (M N : CompatibleFamily F α β) : Prop := ∀ n v, (M.space n).mem v → (N.space n).mem v

def FamilyStrict {K : Type w} {F : FieldOps K} {α : Type u} {β : Type v}
    (M N : CompatibleFamily F α β) : Prop := ∃ n v, (N.space n).mem v ∧ ¬ (M.space n).mem v

def FamilyLeads {K : Type w} {F : FieldOps K} {α : Type u} {β : Type v}
    (oa : StrictTotal α) (ob : StrictTotal β) (M : CompatibleFamily F α β) (x : Index α β) : Prop :=
  Leads (basisOrder oa ob x.degree) (M.space x.degree) (x.color,x.word)

theorem family_leads_upward {K : Type w} {F : FieldOps K} {α : Type u} {β : Type v}
    (oa : StrictTotal α) (ob : StrictTotal β) (M : CompatibleFamily F α β) :
    Upward Divides (FamilyLeads oa ob M) := by
  intro x y hx hdiv
  obtain ⟨hc,s,hs⟩ := hdiv
  obtain ⟨v,hv,hl⟩ := hx
  have hm := M.compatible y.degree x.degree s v hv
  have hl' := push_leading F oa ob s v (x.color,x.word) hl
  have he : basisMap s (x.color,x.word) = (y.color,y.word) := Prod.ext hc (funext hs)
  rw [he] at hl'
  exact ⟨push F s v,hm,hl'⟩

theorem family_leads_mono {K : Type w} {F : FieldOps K} {α : Type u} {β : Type v}
    (oa : StrictTotal α) (ob : StrictTotal β) {M N : CompatibleFamily F α β}
    (inc : FamilyIncl M N) (x : Index α β) (hx : FamilyLeads oa ob M x) : FamilyLeads oa ob N x :=
  leads_mono (basisOrder oa ob x.degree) (inc x.degree) hx

theorem family_strict_leads {K : Type w} {F : FieldOps K} {α : Type u} {β : Type v}
    (alphabet : List α) (ha : ∀ a : α, a ∈ alphabet)
    (colors : List β) (hc : ∀ c : β, c ∈ colors)
    (oa : StrictTotal α) (ob : StrictTotal β) {M N : CompatibleFamily F α β}
    (inc : FamilyIncl M N) (strict : FamilyStrict M N) :
    ∃ x, FamilyLeads oa ob N x ∧ ¬ FamilyLeads oa ob M x := by
  obtain ⟨n,v,hN,hM⟩ := strict
  obtain ⟨b,hbN,hbM⟩ := strict_subspace_strict_leads (basisOrder oa ob n)
      (enumBasis alphabet colors n) (enumBasis_cover alphabet ha colors hc n)
      (M.space n) (N.space n) (inc n) ⟨v,hN,hM⟩
  exact ⟨⟨n,b.1,b.2⟩,hbN,hbM⟩

/-- NOETHERIANITY: no infinite strictly ascending chain of compatible linear
    subspace families. Fully kernel-checked for arbitrary scalar field operations. -/
theorem compatible_family_acc {K : Type w} {F : FieldOps K} {α : Type u} {β : Type v}
    (alphabet : List α) (ha : ∀ a : α, a ∈ alphabet)
    (colors : List β) (hc : ∀ c : β, c ∈ colors)
    (M : Nat → CompatibleFamily F α β)
    (inc : ∀ n, FamilyIncl (M n) (M (n+1))) : ¬ ∀ n, FamilyStrict (M n) (M (n+1)) := by
  let oa := orderFromList alphabet ha
  let ob := orderFromList colors hc
  apply fun strict => ordered_no_strict_upward_chain alphabet ha colors hc
    (fun n => FamilyLeads oa ob (M n))
    (fun n => family_leads_upward oa ob (M n))
    (fun n => family_leads_mono oa ob (inc n))
    (fun n => family_strict_leads alphabet ha colors hc oa ob (inc n) (strict n))


/-! Finite-dimensional duality and separation, proved directly so that the
    algebra application does not assume a linear-algebra black box. -/

theorem FieldOps.zero_mul {K : Type w} (F : FieldOps K) (a : K) : F.mul F.zero a = F.zero := by
  rw [F.mul_comm,F.mul_zero]

theorem FieldOps.one_mul {K : Type w} (F : FieldOps K) (a : K) : F.mul F.one a = a := by
  rw [F.mul_comm,F.mul_one]

theorem FieldOps.neg_add_self {K : Type w} (F : FieldOps K) (a : K) : F.add (F.neg a) a = F.zero := by
  rw [F.add_comm,F.add_neg]

theorem FieldOps.add_left_cancel {K : Type w} (F : FieldOps K) {a b c : K}
    (h : F.add a b = F.add a c) : b = c := by
  have hh := congrArg (F.add (F.neg a)) h
  simp only [← F.add_assoc,F.neg_add_self,F.zero_add] at hh
  exact hh

theorem FieldOps.add_right_cancel {K : Type w} (F : FieldOps K) {a b c : K}
    (h : F.add b a = F.add c a) : b = c := by
  apply F.add_left_cancel (a:=a)
  simpa only [F.add_comm a b,F.add_comm a c] using h

theorem FieldOps.neg_unique {K : Type w} (F : FieldOps K) {a b : K}
    (h : F.add a b = F.zero) : b = F.neg a :=
  F.add_left_cancel (h.trans (F.add_neg a).symm)

theorem FieldOps.neg_neg {K : Type w} (F : FieldOps K) (a : K) : F.neg (F.neg a) = a :=
  (F.neg_unique (F.neg_add_self a)).symm

theorem FieldOps.add_left_comm {K : Type w} (F : FieldOps K) (a b c : K) :
    F.add a (F.add b c) = F.add b (F.add a c) := by
  rw [← F.add_assoc,F.add_comm a b,F.add_assoc]

theorem FieldOps.add_add_swap {K : Type w} (F : FieldOps K) (a b c d : K) :
    F.add (F.add a b) (F.add c d) = F.add (F.add a c) (F.add b d) := by
  rw [F.add_assoc,F.add_left_comm b c d,← F.add_assoc]

theorem FieldOps.neg_add {K : Type w} (F : FieldOps K) (a b : K) :
    F.neg (F.add a b) = F.add (F.neg a) (F.neg b) := by
  symm
  apply F.neg_unique
  rw [F.add_add_swap,F.add_neg,F.add_neg,F.add_zero]

theorem FieldOps.add_mul {K : Type w} (F : FieldOps K) (a b c : K) :
    F.mul (F.add a b) c = F.add (F.mul a c) (F.mul b c) := by
  rw [F.mul_comm (F.add a b) c,F.mul_add,F.mul_comm c a,F.mul_comm c b]

theorem FieldOps.mul_neg {K : Type w} (F : FieldOps K) (a b : K) :
    F.mul a (F.neg b) = F.neg (F.mul a b) := by
  apply F.neg_unique
  rw [← F.mul_add,F.add_neg,F.mul_zero]

theorem FieldOps.neg_mul {K : Type w} (F : FieldOps K) (a b : K) :
    F.mul (F.neg a) b = F.neg (F.mul a b) := by
  rw [F.mul_comm (F.neg a) b,F.mul_neg,F.mul_comm b a]

theorem FieldOps.neg_one_mul {K : Type w} (F : FieldOps K) (a : K) :
    F.mul (F.neg F.one) a = F.neg a := by rw [F.neg_mul,F.one_mul]

theorem FieldOps.sub_nonzero {K : Type w} (F : FieldOps K) {a b : K} (h : a ≠ b) :
    F.add a (F.neg b) ≠ F.zero := by
  intro he
  apply h
  have hh := F.add_sub_cancel a b
  rw [he,F.zero_add] at hh
  exact hh.symm

theorem FieldOps.diff_of_add_eq {K : Type w} (F : FieldOps K) {a b x y : K}
    (h : F.add a x = F.add b y) :
    F.add x (F.neg y) = F.add b (F.neg a) := by
  have hh := congrArg (fun z => F.add z (F.neg y)) h
  simp only [F.add_assoc,F.add_neg,F.add_zero] at hh
  apply F.add_left_cancel (a:=a)
  rw [F.add_left_comm a b (F.neg a),F.add_neg,F.add_zero]
  exact hh

theorem vadd_zero {K : Type w} {F : FieldOps K} {I : Type u} (v : Vec K I) :
    vadd F v (vzero F) = v := by funext i; exact F.add_zero _

theorem vzero_add {K : Type w} {F : FieldOps K} {I : Type u} (v : Vec K I) :
    vadd F (vzero F) v = v := by funext i; exact F.zero_add _

theorem vsmul_zero {K : Type w} {F : FieldOps K} {I : Type u} (a : K) :
    vsmul F a (vzero F : Vec K I) = vzero F := by funext i; exact F.mul_zero _

theorem vzero_smul {K : Type w} {F : FieldOps K} {I : Type u} (v : Vec K I) :
    vsmul F F.zero v = vzero F := by funext i; exact F.zero_mul _

theorem vone_smul {K : Type w} {F : FieldOps K} {I : Type u} (v : Vec K I) :
    vsmul F F.one v = v := by funext i; exact F.one_mul _

theorem vneg_one_smul {K : Type w} {F : FieldOps K} {I : Type u} (v : Vec K I) :
    vsmul F (F.neg F.one) v = vneg F v := by funext i; exact F.neg_one_mul _

theorem vadd_assoc {K : Type w} {F : FieldOps K} {I : Type u} (a b c : Vec K I) :
    vadd F (vadd F a b) c = vadd F a (vadd F b c) := by funext i; exact F.add_assoc _ _ _

theorem vadd_comm {K : Type w} {F : FieldOps K} {I : Type u} (a b : Vec K I) :
    vadd F a b = vadd F b a := by funext i; exact F.add_comm _ _

theorem vadd_neg {K : Type w} {F : FieldOps K} {I : Type u} (a : Vec K I) :
    vadd F a (vneg F a) = vzero F := by funext i; exact F.add_neg _

theorem vneg_add {K : Type w} {F : FieldOps K} {I : Type u} (a b : Vec K I) :
    vneg F (vadd F a b) = vadd F (vneg F a) (vneg F b) := by funext i; exact F.neg_add _ _

theorem vsmul_add {K : Type w} {F : FieldOps K} {I : Type u} (a : K) (v u : Vec K I) :
    vsmul F a (vadd F v u) = vadd F (vsmul F a v) (vsmul F a u) := by funext i; exact F.mul_add _ _ _

theorem vadd_smul {K : Type w} {F : FieldOps K} {I : Type u} (a b : K) (v : Vec K I) :
    vsmul F (F.add a b) v = vadd F (vsmul F a v) (vsmul F b v) := by funext i; exact F.add_mul _ _ _

theorem vsmul_smul {K : Type w} {F : FieldOps K} {I : Type u} (a b : K) (v : Vec K I) :
    vsmul F a (vsmul F b v) = vsmul F (F.mul a b) v := by funext i; exact (F.mul_assoc _ _ _).symm

theorem vneg_smul {K : Type w} {F : FieldOps K} {I : Type u} (a : K) (v : Vec K I) :
    vneg F (vsmul F a v) = vsmul F (F.neg a) v := by funext i; exact (F.neg_mul _ _).symm

theorem vadd_add_swap {K : Type w} {F : FieldOps K} {I : Type u} (a b c d : Vec K I) :
    vadd F (vadd F a b) (vadd F c d) = vadd F (vadd F a c) (vadd F b d) := by
  funext i; exact F.add_add_swap _ _ _ _

theorem vadd_sub_cancel {K : Type w} {F : FieldOps K} {I : Type u} (a b : Vec K I) :
    vadd F (vsub F a b) b = a := by funext i; exact F.add_sub_cancel _ _

theorem vadd_left_cancel {K : Type w} {F : FieldOps K} {I : Type u} {a b c : Vec K I}
    (h : vadd F a b = vadd F a c) : b = c := by
  funext i
  exact F.add_left_cancel (congrFun h i)

theorem vadd_right_cancel {K : Type w} {F : FieldOps K} {I : Type u} {a b c : Vec K I}
    (h : vadd F b a = vadd F c a) : b = c := by
  funext i
  exact F.add_right_cancel (congrFun h i)

/-- The subspace obtained by adjoining one vector. -/
def SpanMem {K : Type w} {F : FieldOps K} {I : Type u} (M : Subspace F I) (p v : Vec K I) : Prop :=
  ∃ m a, M.mem m ∧ v = vadd F m (vsmul F a p)

def extendSpan {K : Type w} {F : FieldOps K} {I : Type u} (M : Subspace F I) (p : Vec K I) :
    Subspace F I where
  mem := SpanMem M p
  zero_mem := by
    refine ⟨vzero F,F.zero,M.zero_mem,?_⟩
    rw [vzero_smul,vadd_zero]
  add_mem v u hv hu := by
    obtain ⟨m,a,hm,rfl⟩ := hv
    obtain ⟨n,b,hn,rfl⟩ := hu
    refine ⟨vadd F m n,F.add a b,M.add_mem _ _ hm hn,?_⟩
    rw [vadd_smul,vadd_add_swap]
  neg_mem v hv := by
    obtain ⟨m,a,hm,rfl⟩ := hv
    refine ⟨vneg F m,F.neg a,M.neg_mem _ hm,?_⟩
    rw [vneg_add,vneg_smul]
  smul_mem a v hv := by
    obtain ⟨m,b,hm,rfl⟩ := hv
    refine ⟨vsmul F a m,F.mul a b,M.smul_mem _ _ hm,?_⟩
    rw [vsmul_add,vsmul_smul]

theorem extendSpan_incl {K : Type w} {F : FieldOps K} {I : Type u} (M : Subspace F I)
    (p v : Vec K I) (hv : M.mem v) : (extendSpan M p).mem v := by
  refine ⟨v,F.zero,hv,?_⟩
  rw [vzero_smul,vadd_zero]

theorem extendSpan_contains {K : Type w} {F : FieldOps K} {I : Type u} (M : Subspace F I)
    (p : Vec K I) : (extendSpan M p).mem p := by
  refine ⟨vzero F,F.one,M.zero_mem,?_⟩
  rw [vone_smul,vzero_add]

/-- Uniqueness of the coefficient of an adjoined vector outside the subspace,
    and consequently of the old component. -/
theorem decomposition_unique {K : Type w} {F : FieldOps K} {I : Type u}
    (M : Subspace F I) (p : Vec K I) (hp : ¬ M.mem p)
    {m n : Vec K I} {a b : K} (hm : M.mem m) (hn : M.mem n)
    (he : vadd F m (vsmul F a p) = vadd F n (vsmul F b p)) : m = n ∧ a = b := by
  classical
  have ha : a = b := by
    apply Classical.byContradiction
    intro hab
    let c := F.add a (F.neg b)
    have hc : c ≠ F.zero := F.sub_nonzero hab
    have hdiff : vsmul F c p = vsub F n m := by
      funext i
      change F.mul (F.add a (F.neg b)) (p i) = F.add (n i) (F.neg (m i))
      rw [F.add_mul,F.neg_mul]
      exact F.diff_of_add_eq (congrFun he i)
    have hcp : M.mem (vsmul F c p) := hdiff.symm ▸ M.sub_mem hn hm
    have hmem := M.smul_mem (F.inv c) (vsmul F c p) hcp
    rw [vsmul_smul,F.inv_cancel c hc,vone_smul] at hmem
    exact hp hmem
  subst b
  exact ⟨vadd_right_cancel he,rfl⟩

/-- A linear functional on a subspace, represented by any total extension of
    its values. Only the linearity equations on its domain are required. -/
structure FunctionalOn {K : Type w} {F : FieldOps K} {I : Type u} (M : Subspace F I) where
  value : Vec K I → K
  map_zero : value (vzero F) = F.zero
  map_add : ∀ v u, M.mem v → M.mem u → value (vadd F v u) = F.add (value v) (value u)
  map_smul : ∀ a v, M.mem v → value (vsmul F a v) = F.mul a (value v)

def zeroFunctional {K : Type w} {F : FieldOps K} {I : Type u} (M : Subspace F I) :
    FunctionalOn M where
  value _ := F.zero
  map_zero := rfl
  map_add _ _ _ _ := (F.add_zero _).symm
  map_smul a _ _ := (F.mul_zero a).symm

noncomputable def extendedValue {K : Type w} {F : FieldOps K} {I : Type u}
    {M : Subspace F I} (L : FunctionalOn M) (p : Vec K I) (c : K) (v : Vec K I) : K := by
  classical
  exact if h : SpanMem M p v then
    F.add (L.value (Classical.choose h)) (F.mul (Classical.choose (Classical.choose_spec h)) c)
    else F.zero

theorem extendedValue_decomp {K : Type w} {F : FieldOps K} {I : Type u}
    {M : Subspace F I} (L : FunctionalOn M) (p : Vec K I) (hp : ¬ M.mem p) (c a : K)
    (m : Vec K I) (hm : M.mem m) :
    extendedValue L p c (vadd F m (vsmul F a p)) = F.add (L.value m) (F.mul a c) := by
  classical
  let v := vadd F m (vsmul F a p)
  have h : SpanMem M p v := ⟨m,a,hm,rfl⟩
  change extendedValue L p c v = _
  unfold extendedValue
  rw [dite_eq_left h]
  have hspec := Classical.choose_spec (Classical.choose_spec h)
  obtain ⟨hm_eq,ha_eq⟩ := decomposition_unique M p hp hspec.1 hm hspec.2.symm
  have he : (Classical.choose h, Classical.choose (Classical.choose_spec h)) = (m,a) :=
    Prod.ext hm_eq ha_eq
  exact congrArg (fun z : Vec K I × K => F.add (L.value z.1) (F.mul z.2 c)) he

noncomputable def extendFunctional {K : Type w} {F : FieldOps K} {I : Type u}
    {M : Subspace F I} (L : FunctionalOn M) (p : Vec K I) (hp : ¬ M.mem p) (c : K) :
    FunctionalOn (extendSpan M p) where
  value := extendedValue L p c
  map_zero := by
    have h := extendedValue_decomp L p hp c F.zero (vzero F) M.zero_mem
    rw [vzero_smul,vadd_zero,L.map_zero,F.zero_mul,F.add_zero] at h
    exact h
  map_add v u hv hu := by
    obtain ⟨m,a,hm,rfl⟩ := hv
    obtain ⟨n,b,hn,rfl⟩ := hu
    rw [vadd_add_swap,← vadd_smul,extendedValue_decomp L p hp c (F.add a b) _ (M.add_mem _ _ hm hn),
      L.map_add _ _ hm hn,F.add_mul,← F.add_add_swap,
      extendedValue_decomp L p hp c a m hm,extendedValue_decomp L p hp c b n hn]
  map_smul a v hv := by
    obtain ⟨m,b,hm,rfl⟩ := hv
    rw [vsmul_add,vsmul_smul,extendedValue_decomp L p hp c (F.mul a b) _ (M.smul_mem _ _ hm),
      L.map_smul _ _ hm,F.mul_assoc,← F.mul_add,extendedValue_decomp L p hp c b m hm]

theorem extendFunctional_agrees {K : Type w} {F : FieldOps K} {I : Type u}
    {M : Subspace F I} (L : FunctionalOn M) (p : Vec K I) (hp : ¬ M.mem p) (c : K)
    (v : Vec K I) (hv : M.mem v) : (extendFunctional L p hp c).value v = L.value v := by
  have h := extendedValue_decomp L p hp c F.zero v hv
  rw [vzero_smul,vadd_zero,F.zero_mul,F.add_zero] at h
  exact h

theorem extendFunctional_value {K : Type w} {F : FieldOps K} {I : Type u}
    {M : Subspace F I} (L : FunctionalOn M) (p : Vec K I) (hp : ¬ M.mem p) (c : K) :
    (extendFunctional L p hp c).value p = c := by
  have h := extendedValue_decomp L p hp c F.one (vzero F) M.zero_mem
  rw [vone_smul,vzero_add,L.map_zero,F.one_mul,F.zero_add] at h
  exact h


/-- The standard basis vector. -/
noncomputable def basisVector {K : Type w} {I : Type u} (F : FieldOps K) (i : I) : Vec K I := by
  classical
  exact fun j => if j = i then F.one else F.zero

theorem basisVector_self {K : Type w} {I : Type u} (F : FieldOps K) (i : I) :
    basisVector F i i = F.one := by simp [basisVector]

theorem basisVector_other {K : Type w} {I : Type u} (F : FieldOps K) (i j : I) (h : j ≠ i) :
    basisVector F i j = F.zero := by simp [basisVector,h]

def SupportedOn {K : Type w} {F : FieldOps K} {I : Type u} (xs : List I) (v : Vec K I) : Prop :=
  ∀ i, i ∉ xs → v i = F.zero

/-- Standard basis vectors span, proved by successively cancelling coordinates.
    No uniqueness of the enumeration is required. -/
theorem supported_mem {K : Type w} {F : FieldOps K} {I : Type u} (M : Subspace F I)
    (xs : List I) (hb : ∀ i, i ∈ xs → M.mem (basisVector F i))
    (v : Vec K I) (hv : @SupportedOn K F I xs v) : M.mem v := by
  classical
  induction xs generalizing v with
  | nil =>
    have he : v = vzero F := by funext i; exact hv i (by simp)
    rw [he]
    exact M.zero_mem
  | cons i xs ih =>
    let t := vsmul F (v i) (basisVector F i)
    let r := vsub F v t
    have ht : M.mem t := M.smul_mem _ _ (hb i (by simp))
    have hr : @SupportedOn K F I xs r := by
      intro j hj
      by_cases he : j = i
      · subst j
        change F.add (v i) (F.neg (F.mul (v i) (basisVector F i i))) = F.zero
        rw [basisVector_self,F.mul_one,F.add_neg]
      · have hvj := hv j (by simp [he,hj])
        change F.add (v j) (F.neg (F.mul (v i) (basisVector F i j))) = F.zero
        rw [hvj,basisVector_other F i j he,F.mul_zero,F.neg_zero,F.add_zero]
    have hrM := ih (fun j hj => hb j (by simp [hj])) r hr
    rw [← vadd_sub_cancel v t]
    exact M.add_mem r t hrM ht

theorem basis_spans {K : Type w} {F : FieldOps K} {I : Type u} (M : Subspace F I)
    (xs : List I) (cover : ∀ i : I, i ∈ xs) (hb : ∀ i, M.mem (basisVector F i))
    (v : Vec K I) : M.mem v :=
  supported_mem M xs (fun i _ => hb i) v (fun i hi => False.elim (hi (cover i)))

/-- Extend a functional along any finite list of standard basis vectors. -/
theorem extend_along_basis {K : Type w} {F : FieldOps K} {I : Type u}
    (xs : List I) (M : Subspace F I) (L : FunctionalOn M) :
    ∃ (N : Subspace F I) (J : FunctionalOn N),
      (∀ v, M.mem v → N.mem v) ∧
      (∀ i, i ∈ xs → N.mem (basisVector F i)) ∧
      (∀ v, M.mem v → J.value v = L.value v) := by
  classical
  induction xs generalizing M with
  | nil => exact ⟨M,L,fun _ h => h,by simp,fun _ _ => rfl⟩
  | cons i xs ih =>
    by_cases hi : M.mem (basisVector F i)
    · obtain ⟨N,J,hinc,hbases,hagree⟩ := ih M L
      refine ⟨N,J,hinc,?_,hagree⟩
      intro j hj
      simp only [List.mem_cons] at hj
      rcases hj with rfl | hj
      · exact hinc _ hi
      · exact hbases j hj
    · let M' := extendSpan M (basisVector F i)
      let L' := extendFunctional L (basisVector F i) hi F.zero
      obtain ⟨N,J,hinc,hbases,hagree⟩ := ih M' L'
      refine ⟨N,J,fun v hv => hinc v (extendSpan_incl M _ v hv),?_,?_⟩
      · intro j hj
        simp only [List.mem_cons] at hj
        rcases hj with rfl | hj
        · exact hinc _ (extendSpan_contains M _)
        · exact hbases j hj
      · intro v hv
        exact (hagree v (extendSpan_incl M _ v hv)).trans
          (extendFunctional_agrees L _ hi F.zero v hv)

def fullSubspace {K : Type w} (F : FieldOps K) (I : Type u) : Subspace F I where
  mem _ := True
  zero_mem := trivial
  add_mem _ _ _ _ := trivial
  neg_mem _ _ := trivial
  smul_mem _ _ _ := trivial

abbrev LinearFunctional {K : Type w} (F : FieldOps K) (I : Type u) :=
  FunctionalOn (fullSubspace F I)

theorem functional_extension {K : Type w} {F : FieldOps K} {I : Type u}
    (xs : List I) (cover : ∀ i : I, i ∈ xs) (M : Subspace F I) (L : FunctionalOn M) :
    ∃ J : LinearFunctional F I, ∀ v, M.mem v → J.value v = L.value v := by
  obtain ⟨N,J,_,hb,ha⟩ := extend_along_basis xs M L
  have hfull : ∀ v, N.mem v := basis_spans N xs cover (fun i => hb i (cover i))
  exact ⟨⟨J.value,J.map_zero,fun v u _ _ => J.map_add v u (hfull v) (hfull u),
    fun a v _ => J.map_smul a v (hfull v)⟩,ha⟩

/-- Finite-dimensional separation, including explicit nonzero value 1. -/
theorem linear_separation {K : Type w} {F : FieldOps K} {I : Type u}
    (xs : List I) (cover : ∀ i : I, i ∈ xs) (M : Subspace F I) (p : Vec K I) (hp : ¬ M.mem p) :
    ∃ L : LinearFunctional F I, (∀ v, M.mem v → L.value v = F.zero) ∧ L.value p = F.one := by
  let M' := extendSpan M p
  let L' := extendFunctional (zeroFunctional M) p hp F.one
  obtain ⟨L,hL⟩ := functional_extension xs cover M' L'
  refine ⟨L,?_,?_⟩
  · intro v hv
    exact (hL v (extendSpan_incl M p v hv)).trans
      (extendFunctional_agrees (zeroFunctional M) p hp F.one v hv)
  · exact (hL p (extendSpan_contains M p)).trans
      (extendFunctional_value (zeroFunctional M) p hp F.one)

def addFunctional {K : Type w} {F : FieldOps K} {I : Type u}
    (L J : LinearFunctional F I) : LinearFunctional F I where
  value v := F.add (L.value v) (J.value v)
  map_zero := by rw [L.map_zero,J.map_zero,F.add_zero]
  map_add v u _ _ := by
    rw [L.map_add v u trivial trivial,J.map_add v u trivial trivial,F.add_add_swap]
  map_smul a v _ := by
    rw [L.map_smul a v trivial,J.map_smul a v trivial,F.mul_add]

def smulFunctional {K : Type w} {F : FieldOps K} {I : Type u}
    (a : K) (L : LinearFunctional F I) : LinearFunctional F I where
  value v := F.mul a (L.value v)
  map_zero := by rw [L.map_zero,F.mul_zero]
  map_add v u _ _ := by rw [L.map_add v u trivial trivial,F.mul_add]
  map_smul b v _ := by
    rw [L.map_smul b v trivial,← F.mul_assoc,F.mul_comm a b,F.mul_assoc]

theorem functional_map_neg {K : Type w} {F : FieldOps K} {I : Type u}
    (L : LinearFunctional F I) (v : Vec K I) : L.value (vneg F v) = F.neg (L.value v) := by
  rw [← vneg_one_smul v,L.map_smul _ _ trivial,F.neg_one_mul]

noncomputable def coeff {K : Type w} {F : FieldOps K} {I : Type u} (L : LinearFunctional F I) : Vec K I :=
  fun i => L.value (basisVector F i)

/-- A functional is uniquely determined by its coefficient values on the
    standard basis. -/
theorem coeff_determines {K : Type w} {F : FieldOps K} {I : Type u}
    (xs : List I) (cover : ∀ i : I, i ∈ xs) (L J : LinearFunctional F I)
    (he : coeff L = coeff J) : ∀ v, L.value v = J.value v := by
  let M : Subspace F I := {
    mem := fun v => L.value v = J.value v
    zero_mem := L.map_zero.trans J.map_zero.symm
    add_mem := fun v u hv hu => by
      rw [L.map_add v u trivial trivial,J.map_add v u trivial trivial,hv,hu]
    neg_mem := fun v hv => by rw [functional_map_neg, functional_map_neg,hv]
    smul_mem := fun a v hv => by rw [L.map_smul a v trivial,J.map_smul a v trivial,hv]
  }
  exact basis_spans M xs cover (fun i => congrFun he i)

/-- The true annihilator: coefficient vectors of linear functionals vanishing
    on a specified subspace. -/
noncomputable def annihilator {K : Type w} {F : FieldOps K} {I : Type u} (M : Subspace F I) :
    Subspace F I where
  mem v := ∃ L : LinearFunctional F I, coeff L = v ∧ ∀ u, M.mem u → L.value u = F.zero
  zero_mem := ⟨zeroFunctional (fullSubspace F I),rfl,fun _ _ => rfl⟩
  add_mem v u hv hu := by
    obtain ⟨L,rfl,hL⟩ := hv
    obtain ⟨J,rfl,hJ⟩ := hu
    refine ⟨addFunctional L J,rfl,?_⟩
    intro w hw
    change F.add (L.value w) (J.value w) = F.zero
    rw [hL w hw,hJ w hw,F.add_zero]
  neg_mem v hv := by
    obtain ⟨L,rfl,hL⟩ := hv
    refine ⟨smulFunctional (F.neg F.one) L,?_,?_⟩
    · funext i
      exact F.neg_one_mul _
    · intro w hw
      change F.mul (F.neg F.one) (L.value w) = F.zero
      rw [hL w hw,F.mul_zero]
  smul_mem a v hv := by
    obtain ⟨L,rfl,hL⟩ := hv
    refine ⟨smulFunctional a L,rfl,?_⟩
    intro w hw
    change F.mul a (L.value w) = F.zero
    rw [hL w hw,F.mul_zero]

theorem annihilator_reverse_incl {K : Type w} {F : FieldOps K} {I : Type u}
    {M N : Subspace F I} (inc : ∀ v, M.mem v → N.mem v) (v : Vec K I)
    (hv : (annihilator N).mem v) : (annihilator M).mem v := by
  obtain ⟨L,hc,hL⟩ := hv
  exact ⟨L,hc,fun u hu => hL u (inc u hu)⟩

theorem annihilator_strict {K : Type w} {F : FieldOps K} {I : Type u}
    (xs : List I) (cover : ∀ i : I, i ∈ xs) {M N : Subspace F I}
    (strict : ∃ v, N.mem v ∧ ¬ M.mem v) :
    ∃ v, (annihilator M).mem v ∧ ¬ (annihilator N).mem v := by
  obtain ⟨p,hpN,hpM⟩ := strict
  obtain ⟨L,hL,hpL⟩ := linear_separation xs cover M p hpM
  refine ⟨coeff L,⟨L,rfl,hL⟩,?_⟩
  rintro ⟨J,hJ,hJN⟩
  have he := coeff_determines xs cover J L hJ p
  rw [hJN p hpN,hpL] at he
  exact F.zero_ne_one he

/-- Pullback of coordinate functions along an ordered identification. -/
def pull {K : Type w} {α : Type u} {β : Type v} {m n : Nat} (s : OrderedSurj m n)
    (v : Vec K (Basis α β m)) : Vec K (Basis α β n) := fun b => v (basisMap s b)

def precompose {K : Type w} {F : FieldOps K} {α : Type u} {β : Type v} {m n : Nat}
    (s : OrderedSurj m n) (L : LinearFunctional F (Basis α β n)) :
    LinearFunctional F (Basis α β m) where
  value v := L.value (pull s v)
  map_zero := L.map_zero
  map_add _ _ _ _ := L.map_add _ _ trivial trivial
  map_smul _ _ _ := L.map_smul _ _ trivial

theorem pull_basis_image {K : Type w} {α : Type u} {β : Type v} (F : FieldOps K)
    {m n : Nat} (s : OrderedSurj m n) (a : Basis α β n) :
    pull s (basisVector F (basisMap s a)) = basisVector F a := by
  classical
  funext b
  by_cases h : b = a
  · subst b
    change basisVector F (basisMap s a) (basisMap s a) = basisVector F a a
    rw [basisVector_self,basisVector_self]
  · change basisVector F (basisMap s a) (basisMap s b) = basisVector F a b
    rw [basisVector_other F _ _ (fun he => h (basisMap_inj s _ _ he)),basisVector_other F _ _ h]

theorem pull_basis_off {K : Type w} {α : Type u} {β : Type v} (F : FieldOps K)
    {m n : Nat} (s : OrderedSurj m n) (b : Basis α β m)
    (h : ¬ ∃ a : Basis α β n, basisMap s a = b) :
    pull s (basisVector F b) = vzero F := by
  funext a
  exact basisVector_other F b (basisMap s a) (fun he => h ⟨a,he⟩)

/-- Naturality: precomposing a functional with pull is exactly the zero-
    extended pushforward of its coefficients. -/
theorem coeff_precompose {K : Type w} {F : FieldOps K} {α : Type u} {β : Type v}
    {m n : Nat} (s : OrderedSurj m n) (L : LinearFunctional F (Basis α β n)) :
    coeff (precompose s L) = push F s (coeff L) := by
  classical
  funext b
  by_cases h : ∃ a : Basis α β n, basisMap s a = b
  · obtain ⟨a,rfl⟩ := h
    rw [push_on_image]
    change L.value (pull s (basisVector F (basisMap s a))) = L.value (basisVector F a)
    rw [pull_basis_image]
  · rw [push_off_image F s _ b h]
    change L.value (pull s (basisVector F b)) = F.zero
    rw [pull_basis_off F s b h,L.map_zero]

/-- Contravariant compatible subspaces of the finite coordinate function
    spaces. These will be the spaces of term identities. -/
structure IdentityFamily {K : Type w} (F : FieldOps K) (α : Type u) (β : Type v) where
  space : (n : Nat) → Subspace F (Basis α β n)
  compatible : ∀ m n (s : OrderedSurj m n) v, (space m).mem v → (space n).mem (pull s v)

noncomputable def annihilatorFamily {K : Type w} {F : FieldOps K} {α : Type u} {β : Type v}
    (M : IdentityFamily F α β) : CompatibleFamily F α β where
  space n := annihilator (M.space n)
  compatible m n s v hv := by
    obtain ⟨L,rfl,hL⟩ := hv
    exact ⟨precompose s L,coeff_precompose s L,fun u hu => hL (pull s u) (M.compatible m n s u hu)⟩

/-- The descending chain condition for identity-function subspaces follows
    by true finite-dimensional annihilator duality. -/
theorem identity_family_dcc {K : Type w} {F : FieldOps K} {α : Type u} {β : Type v}
    (alphabet : List α) (ha : ∀ a : α, a ∈ alphabet)
    (colors : List β) (hc : ∀ c : β, c ∈ colors)
    (M : Nat → IdentityFamily F α β)
    (dec : ∀ i n v, ((M (i+1)).space n).mem v → ((M i).space n).mem v) :
    ¬ ∀ i, ∃ n v, ((M i).space n).mem v ∧ ¬ ((M (i+1)).space n).mem v := by
  intro strict
  apply compatible_family_acc alphabet ha colors hc (fun i => annihilatorFamily (M i))
    (fun i n v hv => annihilator_reverse_incl (dec i n) v hv)
  intro i
  obtain ⟨n,v,hv,hv'⟩ := strict i
  obtain ⟨u,hu,hu'⟩ := annihilator_strict (enumBasis alphabet colors n)
      (enumBasis_cover alphabet ha colors hc n) (M:=(M (i+1)).space n) (N:=(M i).space n) ⟨v,hv,hv'⟩
  exact ⟨n,u,hu,hu'⟩


/-! The precise equational-algebra application. The multiplication below is
    bilinear only: there is no associative, Lie, or unital assumption. -/
universe z

structure Algebra {K : Type w} (F : FieldOps K) where
  Carrier : Type z
  zero : Carrier
  add : Carrier → Carrier → Carrier
  neg : Carrier → Carrier
  smul : K → Carrier → Carrier
  mul : Carrier → Carrier → Carrier
  add_assoc : ∀ a b c, add (add a b) c = add a (add b c)
  add_comm : ∀ a b, add a b = add b a
  add_zero : ∀ a, add a zero = a
  add_neg : ∀ a, add a (neg a) = zero
  one_smul : ∀ a, smul F.one a = a
  zero_smul : ∀ a, smul F.zero a = zero
  smul_zero : ∀ c, smul c zero = zero
  smul_add : ∀ c a b, smul c (add a b) = add (smul c a) (smul c b)
  add_smul : ∀ c e a, smul (F.add c e) a = add (smul c a) (smul e a)
  smul_smul : ∀ c e a, smul c (smul e a) = smul (F.mul c e) a
  mul_add : ∀ a b c, mul a (add b c) = add (mul a b) (mul a c)
  add_mul : ∀ a b c, mul (add a b) c = add (mul a c) (mul b c)
  mul_smul : ∀ c a b, mul a (smul c b) = smul c (mul a b)
  smul_mul : ∀ c a b, mul (smul c a) b = smul c (mul a b)

theorem Algebra.zero_add {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F) (a : A.Carrier) :
    A.add A.zero a = a := by rw [A.add_comm,A.add_zero]

theorem Algebra.neg_zero {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F) : A.neg A.zero = A.zero := by
  have h := A.add_neg A.zero
  rwa [A.zero_add] at h

theorem Algebra.sub_zero_iff {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F) (a b : A.Carrier) :
    A.add a (A.neg b) = A.zero ↔ a = b := by
  constructor
  · intro h
    have hh := congrArg (fun x => A.add x b) h
    rw [A.add_assoc,A.add_comm (A.neg b) b,A.add_neg,A.add_zero,A.zero_add] at hh
    exact hh
  · intro h
    rw [h,A.add_neg]

/-- Terms for the nonassociative linear-algebra signature over k. -/
inductive Term (K : Type w) (n : Nat) where
  | var : Fin n → Term K n
  | zero : Term K n
  | add : Term K n → Term K n → Term K n
  | neg : Term K n → Term K n
  | smul : K → Term K n → Term K n
  | mul : Term K n → Term K n → Term K n

def eval {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F) {n : Nat}
    (x : Fin n → A.Carrier) : Term K n → A.Carrier
  | .var i => x i
  | .zero => A.zero
  | .add t u => A.add (eval A x t) (eval A x u)
  | .neg t => A.neg (eval A x t)
  | .smul c t => A.smul c (eval A x t)
  | .mul t u => A.mul (eval A x t) (eval A x u)

def subst {K : Type w} {m n : Nat} (s : Fin m → Fin n) : Term K m → Term K n
  | .var i => .var (s i)
  | .zero => .zero
  | .add t u => .add (subst s t) (subst s u)
  | .neg t => .neg (subst s t)
  | .smul c t => .smul c (subst s t)
  | .mul t u => .mul (subst s t) (subst s u)

theorem eval_subst {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F) {m n : Nat}
    (s : Fin m → Fin n) (x : Fin n → A.Carrier) (t : Term K m) :
    eval A x (subst s t) = eval A (fun i => x (s i)) t := by
  induction t <;> simp [subst, eval, *]

def Identity {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F) {n : Nat} (t : Term K n) : Prop :=
  ∀ x : Fin n → A.Carrier, eval A x t = A.zero

def IdOn {K : Type w} {F : FieldOps K} (C : Algebra.{w,z} F → Prop) {n : Nat} (t : Term K n) : Prop :=
  ∀ B, C B → Identity B t

/-- All equations can be written as zero identities in a linear algebra. -/
theorem difference_identity {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F) {n : Nat}
    (t u : Term K n) : Identity A (.add t (.neg u)) ↔
      ∀ x : Fin n → A.Carrier, eval A x t = eval A x u := by
  constructor
  · intro h x
    exact (A.sub_zero_iff _ _).mp (h x)
  · intro h x
    exact (A.sub_zero_iff _ _).mpr (h x)

/-- The equational variety generated by A: the class satisfying every
    identity of A (ordinary Birkhoff semantics). -/
def VarGen {K : Type w} {F : FieldOps K} (A B : Algebra.{w,z} F) : Prop :=
  ∀ (n : Nat) (t : Term K n), Identity A t → Identity B t

/-- Equational subvarieties of VarGen A, not arbitrary subclasses. -/
structure Subvariety {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F) where
  mem : Algebra.{w,z} F → Prop
  inside : ∀ B, mem B → VarGen A B
  by_identities : ∀ B, (∀ (n : Nat) (t : Term K n), IdOn mem t → Identity B t) → mem B

/-- Coordinates in a finite-dimensional vector space: an injective linear
    coordinate map. A usual basis gives such a map. -/
structure Coordinates {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F) (d : Nat) where
  encode : A.Carrier → Fin d → K
  inj : ∀ a b, encode a = encode b → a = b
  map_zero : encode A.zero = vzero F
  map_add : ∀ a b, encode (A.add a b) = vadd F (encode a) (encode b)
  map_neg : ∀ a, encode (A.neg a) = vneg F (encode a)
  map_smul : ∀ c a, encode (A.smul c a) = vsmul F c (encode a)

def termFunction {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F} {d n : Nat}
    (C : Coordinates A d) (t : Term K n) : Vec K (Basis A.Carrier (Fin d) n) :=
  fun b => C.encode (eval A b.2 t) b.1

theorem termFunction_eq {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F} {d n : Nat}
    (C : Coordinates A d) (t u : Term K n) (h : termFunction C t = termFunction C u) :
    ∀ x : Fin n → A.Carrier, eval A x t = eval A x u := by
  intro x
  apply C.inj
  funext i
  exact congrFun h (i,x)

theorem termFunction_zero {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F} {d n : Nat}
    (C : Coordinates A d) : termFunction (n:=n) C .zero = vzero F := by
  funext b
  exact congrFun C.map_zero b.1

theorem termFunction_add {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F} {d n : Nat}
    (C : Coordinates A d) (t u : Term K n) :
    termFunction C (.add t u) = vadd F (termFunction C t) (termFunction C u) := by
  funext b
  exact congrFun (C.map_add (eval A b.2 t) (eval A b.2 u)) b.1

theorem termFunction_neg {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F} {d n : Nat}
    (C : Coordinates A d) (t : Term K n) : termFunction C (.neg t) = vneg F (termFunction C t) := by
  funext b
  exact congrFun (C.map_neg (eval A b.2 t)) b.1

theorem termFunction_smul {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F} {d n : Nat}
    (C : Coordinates A d) (a : K) (t : Term K n) : termFunction C (.smul a t) = vsmul F a (termFunction C t) := by
  funext b
  exact congrFun (C.map_smul a (eval A b.2 t)) b.1

theorem termFunction_subst {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F} {d n m : Nat}
    (C : Coordinates A d) (s : OrderedSurj m n) (t : Term K m) :
    termFunction C (subst s.map t) = pull s (termFunction C t) := by
  funext b
  exact congrArg (fun x => C.encode x b.1) (eval_subst A s.map b.2 t)

/-- Identity-function spaces: a subvariety's zero identities, represented as
    term functions on the finite generator A. -/
def identitySpace {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F} {d : Nat}
    (C : Coordinates A d) (W : Subvariety A) (n : Nat) : Subspace F (Basis A.Carrier (Fin d) n) where
  mem v := ∃ t : Term K n, termFunction C t = v ∧ IdOn W.mem t
  zero_mem := ⟨.zero,termFunction_zero C,fun _ _ _ => rfl⟩
  add_mem v u hv hu := by
    obtain ⟨t,rfl,ht⟩ := hv
    obtain ⟨s,rfl,hs⟩ := hu
    refine ⟨.add t s,termFunction_add C t s,?_⟩
    intro B hB x
    change B.add (eval B x t) (eval B x s) = B.zero
    rw [ht B hB x,hs B hB x,B.add_zero]
  neg_mem v hv := by
    obtain ⟨t,rfl,ht⟩ := hv
    refine ⟨.neg t,termFunction_neg C t,?_⟩
    intro B hB x
    change B.neg (eval B x t) = B.zero
    rw [ht B hB x,B.neg_zero]
  smul_mem a v hv := by
    obtain ⟨t,rfl,ht⟩ := hv
    refine ⟨.smul a t,termFunction_smul C a t,?_⟩
    intro B hB x
    change B.smul a (eval B x t) = B.zero
    rw [ht B hB x,B.smul_zero]

def identities {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F} {d : Nat}
    (C : Coordinates A d) (W : Subvariety A) : IdentityFamily F A.Carrier (Fin d) where
  space n := identitySpace C W n
  compatible m n s v hv := by
    obtain ⟨t,rfl,ht⟩ := hv
    refine ⟨subst s.map t,termFunction_subst C s t,?_⟩
    intro B hB x
    rw [eval_subst]
    exact ht B hB _

/-- Equality of term functions on A implies equality of their values on every
    member of the variety generated by A. -/
theorem termFunction_eq_on_variety {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F} {d n : Nat}
    (C : Coordinates A d) (t u : Term K n) (h : termFunction C t = termFunction C u)
    (B : Algebra.{w,z} F) (hB : VarGen A B) :
    ∀ x : Fin n → B.Carrier, eval B x t = eval B x u := by
  have hA := (difference_identity A t u).mpr (termFunction_eq C t u h)
  exact (difference_identity B t u).mp (hB n (.add t (.neg u)) hA)

/-- Membership of an identity-function vector is equivalent to the original
    term being an identity; this checks that no information was lost. -/
theorem term_identity_iff_space {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F} {d n : Nat}
    (C : Coordinates A d) (W : Subvariety A) (t : Term K n) :
    (identitySpace C W n).mem (termFunction C t) ↔ IdOn W.mem t := by
  constructor
  · rintro ⟨u,he,hu⟩ B hB x
    have hval := termFunction_eq_on_variety C u t he B (W.inside B hB) x
    exact hval.symm.trans (hu B hB x)
  · intro h
    exact ⟨t,rfl,h⟩

theorem identitySpace_reverse_incl {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F} {d : Nat}
    (C : Coordinates A d) {W V : Subvariety A} (inc : ∀ B, W.mem B → V.mem B)
    (n : Nat) (v : Vec K (Basis A.Carrier (Fin d) n)) (hv : (identitySpace C V n).mem v) :
    (identitySpace C W n).mem v := by
  obtain ⟨t,he,ht⟩ := hv
  exact ⟨t,he,fun B hB => ht B (inc B hB)⟩

theorem identitySpace_strict {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F} {d : Nat}
    (C : Coordinates A d) {W V : Subvariety A} (strict : ∃ B, V.mem B ∧ ¬ W.mem B) :
    ∃ n v, (identitySpace C W n).mem v ∧ ¬ (identitySpace C V n).mem v := by
  classical
  obtain ⟨B,hVB,hWB⟩ := strict
  have hbad : ∃ (n : Nat) (t : Term K n), IdOn W.mem t ∧ ¬ Identity B t := by
    apply Classical.byContradiction
    intro hn
    apply hWB
    apply W.by_identities B
    intro n t ht
    apply Classical.byContradiction
    intro hnt
    exact hn ⟨n,t,ht,hnt⟩
  obtain ⟨n,t,ht,hnt⟩ := hbad
  refine ⟨n,termFunction C t,⟨t,rfl,ht⟩,?_⟩
  intro hv
  exact hnt ((term_identity_iff_space C V t).mp hv B hVB)

/-- Actual subvariety ACC, for arbitrary finite-field linear algebras with
    an explicit finite underlying carrier and finite coordinate model. -/
theorem subvariety_no_strict_chain {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F} {d : Nat}
    (C : Coordinates A d) (alphabet : List A.Carrier) (cover : ∀ a : A.Carrier, a ∈ alphabet)
    (W : Nat → Subvariety A) (inc : ∀ i B, (W i).mem B → (W (i+1)).mem B) :
    ¬ ∀ i, ∃ B, (W (i+1)).mem B ∧ ¬ (W i).mem B := by
  intro strict
  apply identity_family_dcc alphabet cover (List.finRange d) List.mem_finRange
    (fun i => identities C (W i)) (fun i n v hv => identitySpace_reverse_incl C (inc i) n v hv)
  intro i
  exact identitySpace_strict C (strict i)


/-! Countability itself, not just absence of an infinite strictly increasing
    chain. Every compatible family is determined by finitely many vectors. -/

theorem Subspace.extensional {K : Type w} {F : FieldOps K} {I : Type u}
    (M N : Subspace F I) (h : ∀ v, M.mem v ↔ N.mem v) : M = N := by
  have he : M.mem = N.mem := funext (fun v => propext (h v))
  cases M
  cases N
  cases he
  rfl

theorem CompatibleFamily.extensional {K : Type w} {F : FieldOps K} {α : Type u} {β : Type v}
    (M N : CompatibleFamily F α β) (h : ∀ n v, (M.space n).mem v ↔ (N.space n).mem v) : M = N := by
  have he : M.space = N.space := funext (fun n => Subspace.extensional _ _ (h n))
  cases M
  cases N
  cases he
  rfl

theorem family_mono_all {K : Type w} {F : FieldOps K} {α : Type u} {β : Type v}
    (M : Nat → CompatibleFamily F α β) (inc : ∀ i, FamilyIncl (M i) (M (i+1)))
    (i j : Nat) (hij : i ≤ j) : FamilyIncl (M i) (M j) := by
  intro n v hv
  exact monotone_of_succ (fun i (v : Vec K (Basis α β n)) => ((M i).space n).mem v)
    (fun i v hv => inc i n v hv) i j hij v hv

/-- The non-strict version of ACC: every increasing sequence stabilizes. -/
theorem compatible_family_stabilizes {K : Type w} {F : FieldOps K} {α : Type u} {β : Type v}
    (alphabet : List α) (ha : ∀ a : α, a ∈ alphabet)
    (colors : List β) (hc : ∀ c : β, c ∈ colors)
    (M : Nat → CompatibleFamily F α β) (inc : ∀ i, FamilyIncl (M i) (M (i+1))) :
    ∃ N, ∀ n, N ≤ n → M n = M N := by
  classical
  apply Classical.byContradiction
  intro hn
  have hex : ∀ i, ∃ j, i < j ∧ FamilyStrict (M i) (M j) := by
    intro i
    apply Classical.byContradiction
    intro hh
    apply hn
    refine ⟨i,?_⟩
    intro j hij
    apply CompatibleFamily.extensional
    intro n v
    constructor
    · intro hv
      apply Classical.byContradiction
      intro hnot
      have hlt : i < j := by
        by_cases he : i = j
        · subst j; exact False.elim (hnot hv)
        · omega
      exact hh ⟨j,hlt,n,v,hv,hnot⟩
    · exact family_mono_all M inc i j hij n v
  let idx : Nat → Nat := fun n => Nat.rec 0 (fun _ i => Classical.choose (hex i)) n
  have hstep : ∀ n, idx n < idx (n+1) ∧ FamilyStrict (M (idx n)) (M (idx (n+1))) :=
    fun n => Classical.choose_spec (hex (idx n))
  exact compatible_family_acc alphabet ha colors hc (fun n => M (idx n))
    (fun n => family_mono_all M inc _ _ (Nat.le_of_lt (hstep n).1)) (fun n => (hstep n).2)

/-- A generator consists of a degree and a vector in that degree. -/
structure Generator {K : Type w} (F : FieldOps K) (α : Type u) (β : Type v) where
  degree : Nat
  vec : Vec K (Basis α β degree)

def Contains {K : Type w} {F : FieldOps K} {α : Type u} {β : Type v}
    (M : CompatibleFamily F α β) (g : Generator F α β) : Prop := (M.space g.degree).mem g.vec

/-- The compatible family generated by a list: the intersection of all
    compatible families containing its vectors. -/
def generatedFamily {K : Type w} {F : FieldOps K} {α : Type u} {β : Type v}
    (gs : List (Generator F α β)) : CompatibleFamily F α β where
  space n := {
    mem := fun v => ∀ M : CompatibleFamily F α β, (∀ g, g ∈ gs → Contains M g) → (M.space n).mem v
    zero_mem := fun M _ => (M.space n).zero_mem
    add_mem := fun v u hv hu M hm => (M.space n).add_mem v u (hv M hm) (hu M hm)
    neg_mem := fun v hv M hm => (M.space n).neg_mem v (hv M hm)
    smul_mem := fun a v hv M hm => (M.space n).smul_mem a v (hv M hm)
  }
  compatible m n s v hv M hm := M.compatible m n s v (hv M hm)

theorem generated_contains {K : Type w} {F : FieldOps K} {α : Type u} {β : Type v}
    (gs : List (Generator F α β)) (g : Generator F α β) (hg : g ∈ gs) : Contains (generatedFamily gs) g :=
  fun _M hm => hm g hg

theorem generated_minimal {K : Type w} {F : FieldOps K} {α : Type u} {β : Type v}
    (gs : List (Generator F α β)) (M : CompatibleFamily F α β)
    (hm : ∀ g, g ∈ gs → Contains M g) : FamilyIncl (generatedFamily gs) M :=
  fun _ _ hv => hv M hm

theorem generated_mono {K : Type w} {F : FieldOps K} {α : Type u} {β : Type v}
    {gs hs : List (Generator F α β)} (h : ∀ g, g ∈ gs → g ∈ hs) :
    FamilyIncl (generatedFamily gs) (generatedFamily hs) :=
  generated_minimal gs _ (fun g hg => generated_contains hs g (h g hg))

/-- Enumerate all maps on a finite listed domain with values in a finite
    listed codomain; duplicates in the input lists are harmless. -/
noncomputable def enumMaps {I : Type u} {K : Type w} (ys : List K) (default : K) : List I → List (I → K)
  | [] => [fun _ => default]
  | i::xs => by
    classical
    exact ys.flatMap fun a => (enumMaps ys default xs).map fun f => fun j => if j = i then a else f j

theorem enumMaps_agrees {I : Type u} {K : Type w} (ys : List K) (hy : ∀ a : K, a ∈ ys)
    (default : K) (xs : List I) (f : I → K) :
    ∃ g, g ∈ enumMaps ys default xs ∧ ∀ i, i ∈ xs → g i = f i := by
  classical
  induction xs with
  | nil => exact ⟨fun _ => default,by simp [enumMaps],by simp⟩
  | cons i xs ih =>
    obtain ⟨g,hg,hagree⟩ := ih
    let h : I → K := fun j => if j = i then f i else g j
    refine ⟨h,?_,?_⟩
    · unfold enumMaps
      exact List.mem_flatMap.mpr ⟨f i,hy _,List.mem_map.mpr ⟨g,hg,rfl⟩⟩
    · intro j hj
      by_cases he : j = i
      · subst j; simp [h]
      · have hj' : j ∈ xs := by simpa [he] using hj
        simp [h,he,hagree j hj']

theorem enumMaps_cover {I : Type u} {K : Type w} (ys : List K) (hy : ∀ a : K, a ∈ ys)
    (default : K) (xs : List I) (hx : ∀ i : I, i ∈ xs) (f : I → K) : f ∈ enumMaps ys default xs := by
  obtain ⟨g,hg,hagree⟩ := enumMaps_agrees ys hy default xs f
  have he : g = f := funext (fun i => hagree i (hx i))
  rwa [he] at hg

noncomputable def enumLevel {K : Type w} (F : FieldOps K) {α : Type u} {β : Type v}
    (alphabet : List α) (colors : List β) (scalars : List K) (n : Nat) : List (Generator F α β) :=
  (enumMaps scalars F.zero (enumBasis alphabet colors n)).map fun v => ⟨n,v⟩

theorem enumLevel_cover {K : Type w} (F : FieldOps K) {α : Type u} {β : Type v}
    (alphabet : List α) (ha : ∀ a : α, a ∈ alphabet)
    (colors : List β) (hc : ∀ c : β, c ∈ colors) (scalars : List K) (hk : ∀ a : K, a ∈ scalars)
    (n : Nat) (v : Vec K (Basis α β n)) : (⟨n,v⟩ : Generator F α β) ∈ enumLevel F alphabet colors scalars n :=
  List.mem_map.mpr ⟨v,enumMaps_cover scalars hk F.zero _ (enumBasis_cover alphabet ha colors hc n) v,rfl⟩

noncomputable def enumGenerators {K : Type w} (F : FieldOps K) {α : Type u} {β : Type v}
    (alphabet : List α) (colors : List β) (scalars : List K) : Nat → List (Generator F α β)
  | 0 => enumLevel F alphabet colors scalars 0
  | n+1 => enumGenerators F alphabet colors scalars n ++ enumLevel F alphabet colors scalars (n+1)

theorem enumGenerators_cover {K : Type w} (F : FieldOps K) {α : Type u} {β : Type v}
    (alphabet : List α) (ha : ∀ a : α, a ∈ alphabet)
    (colors : List β) (hc : ∀ c : β, c ∈ colors) (scalars : List K) (hk : ∀ a : K, a ∈ scalars)
    (N : Nat) (g : Generator F α β) (h : g.degree ≤ N) : g ∈ enumGenerators F alphabet colors scalars N := by
  rcases g with ⟨n,v⟩
  change n ≤ N at h
  induction N with
  | zero =>
    have he : n = 0 := by omega
    subst n
    exact enumLevel_cover F alphabet ha colors hc scalars hk 0 v
  | succ N ih =>
    by_cases he : n = N+1
    · subst n
      exact List.mem_append.mpr (Or.inr (enumLevel_cover F alphabet ha colors hc scalars hk (N+1) v))
    · exact List.mem_append.mpr (Or.inl (ih (by omega)))

noncomputable def selected {K : Type w} {F : FieldOps K} {α : Type u} {β : Type v}
    (M : CompatibleFamily F α β) (gs : List (Generator F α β)) : List (Generator F α β) := by
  classical
  exact gs.filter (fun g => if Contains M g then true else false)

theorem mem_selected {K : Type w} {F : FieldOps K} {α : Type u} {β : Type v}
    (M : CompatibleFamily F α β) (gs : List (Generator F α β)) (g : Generator F α β) :
    g ∈ selected M gs ↔ g ∈ gs ∧ Contains M g := by
  classical
  simp [selected,List.mem_filter]

/-- Every compatible family is generated by a finite list of vectors, all in
    some bounded range of degrees. -/
theorem compatible_family_finitely_generated {K : Type w} {F : FieldOps K} {α : Type u} {β : Type v}
    (alphabet : List α) (ha : ∀ a : α, a ∈ alphabet)
    (colors : List β) (hc : ∀ c : β, c ∈ colors) (scalars : List K) (hk : ∀ a : K, a ∈ scalars)
    (M : CompatibleFamily F α β) :
    ∃ N, M = generatedFamily (selected M (enumGenerators F alphabet colors scalars N)) := by
  let gs := enumGenerators F alphabet colors scalars
  let G : Nat → CompatibleFamily F α β := fun N => generatedFamily (selected M (gs N))
  have hinc : ∀ N, FamilyIncl (G N) (G (N+1)) := by
    intro N
    apply generated_mono
    intro g hg
    have h := (mem_selected M (gs N) g).mp hg
    apply (mem_selected M (gs (N+1)) g).mpr
    exact ⟨List.mem_append.mpr (Or.inl h.1),h.2⟩
  obtain ⟨N,hN⟩ := compatible_family_stabilizes alphabet ha colors hc G hinc
  refine ⟨N,?_⟩
  change M = G N
  apply CompatibleFamily.extensional
  intro n v
  constructor
  · intro hv
    let g : Generator F α β := ⟨n,v⟩
    have hmem : g ∈ selected M (gs n) := (mem_selected M (gs n) g).mpr
      ⟨enumGenerators_cover F alphabet ha colors hc scalars hk n g (Nat.le_refl _),hv⟩
    have hgn : ((G n).space n).mem v := generated_contains _ g hmem
    by_cases hn : N ≤ n
    · rw [hN n hn] at hgn
      exact hgn
    · exact family_mono_all G hinc n N (by omega) n v hgn
  · intro hv
    exact generated_minimal (selected M (gs N)) M (fun g hg => ((mem_selected M (gs N) g).mp hg).2) n v hv

def allSubLists {I : Type u} : List I → List (List I)
  | [] => [[]]
  | a::xs => allSubLists xs ++ (allSubLists xs).map (fun s => a::s)

theorem filter_mem_allSubLists {I : Type u} (p : I → Bool) (xs : List I) : xs.filter p ∈ allSubLists xs := by
  induction xs with
  | nil => simp [allSubLists]
  | cons a xs ih =>
    by_cases h : p a = true
    · rw [List.filter_cons,ite_eq_left h]
      exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨xs.filter p,ih,rfl⟩))
    · rw [List.filter_cons,ite_eq_right h]
      exact List.mem_append.mpr (Or.inl ih)

/-- Standard countability as a countable union of finite lists. -/
def CountableByLists (X : Type u) : Prop := ∃ enum : Nat → List X, ∀ x, ∃ n, x ∈ enum n

theorem compatible_families_countable_lists {K : Type w} {F : FieldOps K} {α : Type u} {β : Type v}
    (alphabet : List α) (ha : ∀ a : α, a ∈ alphabet)
    (colors : List β) (hc : ∀ c : β, c ∈ colors) (scalars : List K) (hk : ∀ a : K, a ∈ scalars) :
    CountableByLists (CompatibleFamily F α β) := by
  classical
  refine ⟨fun n => (allSubLists (enumGenerators F alphabet colors scalars n)).map generatedFamily,?_⟩
  intro M
  obtain ⟨N,hN⟩ := compatible_family_finitely_generated alphabet ha colors hc scalars hk M
  refine ⟨N,List.mem_map.mpr ⟨selected M (enumGenerators F alphabet colors scalars N),?_,hN.symm⟩⟩
  exact filter_mem_allSubLists _ _

/-- An elementary injective natural-number pairing. -/
def pairNat (a b : Nat) : Nat := (a+b)*(a+b)+a

theorem pairNat_lt_next (a b : Nat) : pairNat a b < (a+b+1)*(a+b+1) := by
  unfold pairNat
  have h : (a+b+1)*(a+b+1) = (a+b)*(a+b) + (a+b) + (a+b) + 1 := by
    rw [Nat.add_mul,Nat.mul_add,Nat.one_mul,Nat.mul_one]
    omega
  rw [h]
  omega

theorem pairNat_inj (a b c d : Nat) (he : pairNat a b = pairNat c d) : a = c ∧ b = d := by
  have hs : a+b = c+d := by
    by_cases hlt : a+b < c+d
    · have hsq := Nat.mul_le_mul (show a+b+1 ≤ c+d by omega) (show a+b+1 ≤ c+d by omega)
      have hupper := pairNat_lt_next a b
      have hlower : (c+d)*(c+d) ≤ pairNat c d := by unfold pairNat; omega
      omega
    · by_cases hgt : c+d < a+b
      · have hsq := Nat.mul_le_mul (show c+d+1 ≤ a+b by omega) (show c+d+1 ≤ a+b by omega)
        have hupper := pairNat_lt_next c d
        have hlower : (a+b)*(a+b) ≤ pairNat a b := by unfold pairNat; omega
        omega
      · omega
  unfold pairNat at he
  have hac : a = c := by rw [hs] at he; omega
  exact ⟨hac,by omega⟩

def Countable (X : Type u) : Prop := ∃ code : X → Nat, Function.Injective code

theorem countable_of_lists {X : Type u} (h : CountableByLists X) : Countable X := by
  classical
  obtain ⟨enum,hcover⟩ := h
  have hloc : ∀ x : X, ∃ p : Nat × Nat, (enum p.1)[p.2]? = some x := by
    intro x
    obtain ⟨n,hn⟩ := hcover x
    obtain ⟨i,hi,he⟩ := List.mem_iff_getElem.mp hn
    exact ⟨(n,i),List.getElem?_eq_some_iff.mpr ⟨hi,he⟩⟩
  let loc : X → Nat × Nat := fun x => Classical.choose (hloc x)
  let code : X → Nat := fun x => pairNat (loc x).1 (loc x).2
  refine ⟨code,?_⟩
  intro x y he
  obtain ⟨h1,h2⟩ := pairNat_inj _ _ _ _ he
  have hl : loc x = loc y := Prod.ext h1 h2
  have hx := Classical.choose_spec (hloc x)
  have hy := Classical.choose_spec (hloc y)
  change (enum (loc x).1)[(loc x).2]? = some x at hx
  change (enum (loc y).1)[(loc y).2]? = some y at hy
  rw [hl,hy] at hx
  exact (Option.some.inj hx).symm

theorem countable_of_injective {X : Type u} {Y : Type v} (h : Countable Y)
    (f : X → Y) (hf : Function.Injective f) : Countable X := by
  obtain ⟨code,hcode⟩ := h
  exact ⟨fun x => code (f x),fun _ _ he => hf (hcode he)⟩

theorem Subvariety.extensional {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F}
    (W V : Subvariety A) (h : ∀ B, W.mem B ↔ V.mem B) : W = V := by
  have he : W.mem = V.mem := funext (fun B => propext (h B))
  cases W
  cases V
  cases he
  rfl

noncomputable def dualFamily {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F} {d : Nat}
    (C : Coordinates A d) (W : Subvariety A) : CompatibleFamily F A.Carrier (Fin d) :=
  annihilatorFamily (identities C W)

theorem dualFamily_injective {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F} {d : Nat}
    (C : Coordinates A d) (alphabet : List A.Carrier) (cover : ∀ a : A.Carrier, a ∈ alphabet) :
    Function.Injective (dualFamily C) := by
  classical
  intro W V h
  have forbid : ∀ (P Q : Subvariety A), dualFamily C P = dualFamily C Q →
      ¬ ∃ B, Q.mem B ∧ ¬ P.mem B := by
    intro P Q he hstrict
    obtain ⟨n,v,hv,hv'⟩ := identitySpace_strict C hstrict
    obtain ⟨u,hu,hu'⟩ := annihilator_strict (enumBasis alphabet (List.finRange d) n)
      (enumBasis_cover alphabet cover (List.finRange d) List.mem_finRange n)
      (M:=identitySpace C Q n) (N:=identitySpace C P n) ⟨v,hv,hv'⟩
    change ((dualFamily C Q).space n).mem u at hu
    change ¬ ((dualFamily C P).space n).mem u at hu'
    rw [he] at hu'
    exact hu' hu
  apply Subvariety.extensional
  intro B
  constructor
  · intro hW
    apply Classical.byContradiction
    intro hV
    exact forbid V W h.symm ⟨B,hW,hV⟩
  · intro hV
    apply Classical.byContradiction
    intro hW
    exact forbid W V h ⟨B,hV,hW⟩

/-- PROBLEM 1, negative answer, in the precise finite-field linear-algebra
    setting. The entire type of equational subvarieties admits an injective
    map into Nat. Coordinates and finite covers are the ordinary finiteness
    hypotheses, and every proof obligation from these is discharged here. -/
theorem problem1_countable_subvarieties {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F} {d : Nat}
    (C : Coordinates A d) (alphabet : List A.Carrier) (cover : ∀ a : A.Carrier, a ∈ alphabet)
    (scalars : List K) (finiteField : ∀ a : K, a ∈ scalars) : Countable (Subvariety A) :=
  countable_of_injective
    (countable_of_lists (compatible_families_countable_lists alphabet cover (List.finRange d) List.mem_finRange scalars finiteField))
    (dualFamily C) (dualFamily_injective C alphabet cover)


/-! Derive a finite coordinate embedding from the actual finite carrier.
    This removes the auxiliary coordinate-model hypothesis from the final
    statement, without invoking an unformalized basis theorem. -/

theorem Algebra.neg_add_self {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F) (a : A.Carrier) :
    A.add (A.neg a) a = A.zero := by rw [A.add_comm,A.add_neg]

theorem Algebra.add_left_cancel {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F)
    {a b c : A.Carrier} (h : A.add a b = A.add a c) : b = c := by
  have hh := congrArg (A.add (A.neg a)) h
  simp only [← A.add_assoc,A.neg_add_self,A.zero_add] at hh
  exact hh

theorem Algebra.add_right_cancel {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F)
    {a b c : A.Carrier} (h : A.add b a = A.add c a) : b = c := by
  apply A.add_left_cancel (a:=a)
  simpa only [A.add_comm a b,A.add_comm a c] using h

theorem Algebra.neg_unique {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F)
    {a b : A.Carrier} (h : A.add a b = A.zero) : b = A.neg a :=
  A.add_left_cancel (h.trans (A.add_neg a).symm)

theorem Algebra.add_left_comm {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F)
    (a b c : A.Carrier) : A.add a (A.add b c) = A.add b (A.add a c) := by
  rw [← A.add_assoc,A.add_comm a b,A.add_assoc]

theorem Algebra.add_add_swap {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F)
    (a b c d : A.Carrier) : A.add (A.add a b) (A.add c d) = A.add (A.add a c) (A.add b d) := by
  rw [A.add_assoc,A.add_left_comm b c d,← A.add_assoc]

theorem Algebra.neg_add {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F) (a b : A.Carrier) :
    A.neg (A.add a b) = A.add (A.neg a) (A.neg b) := by
  symm
  apply A.neg_unique
  rw [A.add_add_swap,A.add_neg,A.add_neg,A.add_zero]

theorem Algebra.neg_smul {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F) (c : K) (a : A.Carrier) :
    A.smul (F.neg c) a = A.neg (A.smul c a) := by
  apply A.neg_unique
  rw [← A.add_smul,F.add_neg,A.zero_smul]

theorem Algebra.neg_one_smul {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F) (a : A.Carrier) :
    A.smul (F.neg F.one) a = A.neg a := by rw [A.neg_smul,A.one_smul]

theorem Algebra.diff_of_add_eq {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F)
    {a b x y : A.Carrier} (h : A.add a x = A.add b y) :
    A.add x (A.neg y) = A.add b (A.neg a) := by
  have hh := congrArg (fun z => A.add z (A.neg y)) h
  simp only [A.add_assoc,A.add_neg,A.add_zero] at hh
  apply A.add_left_cancel (a:=a)
  rw [A.add_left_comm a b (A.neg a),A.add_neg,A.add_zero]
  exact hh

structure AlgSubspace {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F) where
  mem : A.Carrier → Prop
  zero_mem : mem A.zero
  add_mem : ∀ a b, mem a → mem b → mem (A.add a b)
  neg_mem : ∀ a, mem a → mem (A.neg a)
  smul_mem : ∀ c a, mem a → mem (A.smul c a)

def algSpanMem {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F}
    (M : AlgSubspace A) (p v : A.Carrier) : Prop :=
  ∃ m c, M.mem m ∧ v = A.add m (A.smul c p)

def algExtendSpan {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F}
    (M : AlgSubspace A) (p : A.Carrier) : AlgSubspace A where
  mem := algSpanMem M p
  zero_mem := by
    refine ⟨A.zero,F.zero,M.zero_mem,?_⟩
    rw [A.zero_smul,A.add_zero]
  add_mem v u hv hu := by
    obtain ⟨m,a,hm,rfl⟩ := hv
    obtain ⟨n,b,hn,rfl⟩ := hu
    refine ⟨A.add m n,F.add a b,M.add_mem m n hm hn,?_⟩
    rw [A.add_smul,A.add_add_swap]
  neg_mem v hv := by
    obtain ⟨m,a,hm,rfl⟩ := hv
    refine ⟨A.neg m,F.neg a,M.neg_mem m hm,?_⟩
    rw [A.neg_add,A.neg_smul]
  smul_mem a v hv := by
    obtain ⟨m,b,hm,rfl⟩ := hv
    refine ⟨A.smul a m,F.mul a b,M.smul_mem a m hm,?_⟩
    rw [A.smul_add,A.smul_smul]

theorem algExtendSpan_incl {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F}
    (M : AlgSubspace A) (p v : A.Carrier) (hv : M.mem v) : (algExtendSpan M p).mem v := by
  refine ⟨v,F.zero,hv,?_⟩
  rw [A.zero_smul,A.add_zero]

theorem algExtendSpan_contains {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F}
    (M : AlgSubspace A) (p : A.Carrier) : (algExtendSpan M p).mem p := by
  refine ⟨A.zero,F.one,M.zero_mem,?_⟩
  rw [A.one_smul,A.zero_add]

theorem algDecomp_unique {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F}
    (M : AlgSubspace A) (p : A.Carrier) (hp : ¬ M.mem p)
    {m n : A.Carrier} {a b : K} (hm : M.mem m) (hn : M.mem n)
    (he : A.add m (A.smul a p) = A.add n (A.smul b p)) : m = n ∧ a = b := by
  classical
  have ha : a = b := by
    apply Classical.byContradiction
    intro hab
    let c := F.add a (F.neg b)
    have hc : c ≠ F.zero := F.sub_nonzero hab
    have hd : A.smul c p = A.add n (A.neg m) := by
      change A.smul (F.add a (F.neg b)) p = _
      rw [A.add_smul,A.neg_smul]
      exact A.diff_of_add_eq he
    have hcp : M.mem (A.smul c p) := hd.symm ▸ M.add_mem n (A.neg m) hn (M.neg_mem m hm)
    have hmem := M.smul_mem (F.inv c) _ hcp
    rw [A.smul_smul,F.inv_cancel c hc,A.one_smul] at hmem
    exact hp hmem
  subst b
  exact ⟨A.add_right_cancel he,rfl⟩

structure AlgFunctionalOn {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F}
    (M : AlgSubspace A) where
  value : A.Carrier → K
  map_zero : value A.zero = F.zero
  map_add : ∀ a b, M.mem a → M.mem b → value (A.add a b) = F.add (value a) (value b)
  map_smul : ∀ c a, M.mem a → value (A.smul c a) = F.mul c (value a)

def algZeroFunctional {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F} (M : AlgSubspace A) :
    AlgFunctionalOn M where
  value _ := F.zero
  map_zero := rfl
  map_add _ _ _ _ := (F.add_zero _).symm
  map_smul c _ _ := (F.mul_zero c).symm

noncomputable def algExtendedValue {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F}
    {M : AlgSubspace A} (L : AlgFunctionalOn M) (p : A.Carrier) (c : K) (v : A.Carrier) : K := by
  classical
  exact if h : algSpanMem M p v then
    F.add (L.value (Classical.choose h)) (F.mul (Classical.choose (Classical.choose_spec h)) c)
    else F.zero

theorem algExtendedValue_decomp {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F}
    {M : AlgSubspace A} (L : AlgFunctionalOn M) (p : A.Carrier) (hp : ¬ M.mem p) (c a : K)
    (m : A.Carrier) (hm : M.mem m) :
    algExtendedValue L p c (A.add m (A.smul a p)) = F.add (L.value m) (F.mul a c) := by
  classical
  let v := A.add m (A.smul a p)
  have h : algSpanMem M p v := ⟨m,a,hm,rfl⟩
  change algExtendedValue L p c v = _
  unfold algExtendedValue
  rw [dite_eq_left h]
  have hspec := Classical.choose_spec (Classical.choose_spec h)
  obtain ⟨hm_eq,ha_eq⟩ := algDecomp_unique M p hp hspec.1 hm hspec.2.symm
  have he : (Classical.choose h,Classical.choose (Classical.choose_spec h)) = (m,a) := Prod.ext hm_eq ha_eq
  exact congrArg (fun z : A.Carrier × K => F.add (L.value z.1) (F.mul z.2 c)) he

noncomputable def algExtendFunctional {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F}
    {M : AlgSubspace A} (L : AlgFunctionalOn M) (p : A.Carrier) (hp : ¬ M.mem p) (c : K) :
    AlgFunctionalOn (algExtendSpan M p) where
  value := algExtendedValue L p c
  map_zero := by
    have h := algExtendedValue_decomp L p hp c F.zero A.zero M.zero_mem
    rw [A.zero_smul,A.add_zero,L.map_zero,F.zero_mul,F.add_zero] at h
    exact h
  map_add v u hv hu := by
    obtain ⟨m,a,hm,rfl⟩ := hv
    obtain ⟨n,b,hn,rfl⟩ := hu
    rw [A.add_add_swap,← A.add_smul,algExtendedValue_decomp L p hp c (F.add a b) _ (M.add_mem _ _ hm hn),
      L.map_add _ _ hm hn,F.add_mul,← F.add_add_swap,
      algExtendedValue_decomp L p hp c a m hm,algExtendedValue_decomp L p hp c b n hn]
  map_smul a v hv := by
    obtain ⟨m,b,hm,rfl⟩ := hv
    rw [A.smul_add,A.smul_smul,algExtendedValue_decomp L p hp c (F.mul a b) _ (M.smul_mem _ _ hm),
      L.map_smul _ _ hm,F.mul_assoc,← F.mul_add,algExtendedValue_decomp L p hp c b m hm]

theorem algExtendFunctional_agrees {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F}
    {M : AlgSubspace A} (L : AlgFunctionalOn M) (p : A.Carrier) (hp : ¬ M.mem p) (c : K)
    (v : A.Carrier) (hv : M.mem v) : (algExtendFunctional L p hp c).value v = L.value v := by
  have h := algExtendedValue_decomp L p hp c F.zero v hv
  rw [A.zero_smul,A.add_zero,F.zero_mul,F.add_zero] at h
  exact h

theorem algExtendFunctional_value {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F}
    {M : AlgSubspace A} (L : AlgFunctionalOn M) (p : A.Carrier) (hp : ¬ M.mem p) (c : K) :
    (algExtendFunctional L p hp c).value p = c := by
  have h := algExtendedValue_decomp L p hp c F.one A.zero M.zero_mem
  rw [A.one_smul,A.zero_add,L.map_zero,F.one_mul,F.zero_add] at h
  exact h

theorem algExtend_along {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F}
    (xs : List A.Carrier) (M : AlgSubspace A) (L : AlgFunctionalOn M) :
    ∃ (N : AlgSubspace A) (J : AlgFunctionalOn N),
      (∀ v, M.mem v → N.mem v) ∧ (∀ i, i ∈ xs → N.mem i) ∧
      (∀ v, M.mem v → J.value v = L.value v) := by
  classical
  induction xs generalizing M with
  | nil => exact ⟨M,L,fun _ h => h,by simp,fun _ _ => rfl⟩
  | cons i xs ih =>
    by_cases hi : M.mem i
    · obtain ⟨N,J,hinc,hmem,hagree⟩ := ih M L
      refine ⟨N,J,hinc,?_,hagree⟩
      intro j hj
      simp only [List.mem_cons] at hj
      rcases hj with rfl | hj
      · exact hinc _ hi
      · exact hmem j hj
    · let M' := algExtendSpan M i
      let L' := algExtendFunctional L i hi F.zero
      obtain ⟨N,J,hinc,hmem,hagree⟩ := ih M' L'
      refine ⟨N,J,fun v hv => hinc v (algExtendSpan_incl M _ v hv),?_,?_⟩
      · intro j hj
        simp only [List.mem_cons] at hj
        rcases hj with rfl | hj
        · exact hinc _ (algExtendSpan_contains M _)
        · exact hmem j hj
      · intro v hv
        exact (hagree v (algExtendSpan_incl M _ v hv)).trans
          (algExtendFunctional_agrees L _ hi F.zero v hv)

def algFullSubspace {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F) : AlgSubspace A where
  mem _ := True
  zero_mem := trivial
  add_mem _ _ _ _ := trivial
  neg_mem _ _ := trivial
  smul_mem _ _ _ := trivial

def algZeroSubspace {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F) : AlgSubspace A where
  mem a := a = A.zero
  zero_mem := rfl
  add_mem a b ha hb := by
    change A.add a b = A.zero
    rw [ha,hb,A.add_zero]
  neg_mem a ha := by
    change A.neg a = A.zero
    rw [ha,A.neg_zero]
  smul_mem c a ha := by
    change A.smul c a = A.zero
    rw [ha,A.smul_zero]

abbrev AlgLinearFunctional {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F) :=
  AlgFunctionalOn (algFullSubspace A)

theorem algFunctional_extension {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F}
    (xs : List A.Carrier) (cover : ∀ i : A.Carrier, i ∈ xs)
    (M : AlgSubspace A) (L : AlgFunctionalOn M) :
    ∃ J : AlgLinearFunctional A, ∀ v, M.mem v → J.value v = L.value v := by
  obtain ⟨N,J,_,hmem,ha⟩ := algExtend_along xs M L
  have hfull : ∀ v, N.mem v := fun v => hmem v (cover v)
  exact ⟨⟨J.value,J.map_zero,fun v u _ _ => J.map_add v u (hfull v) (hfull u),
    fun a v _ => J.map_smul a v (hfull v)⟩,ha⟩

theorem algSeparate {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F}
    (xs : List A.Carrier) (cover : ∀ i : A.Carrier, i ∈ xs) (p : A.Carrier) (hp : p ≠ A.zero) :
    ∃ L : AlgLinearFunctional A, L.value p = F.one := by
  let M := algZeroSubspace A
  let M' := algExtendSpan M p
  have hnot : ¬ M.mem p := hp
  let L' := algExtendFunctional (algZeroFunctional M) p hnot F.one
  obtain ⟨L,hL⟩ := algFunctional_extension xs cover M' L'
  exact ⟨L,(hL p (algExtendSpan_contains M p)).trans
    (algExtendFunctional_value (algZeroFunctional M) p hnot F.one)⟩

theorem algFunctional_map_neg {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F}
    (L : AlgLinearFunctional A) (a : A.Carrier) : L.value (A.neg a) = F.neg (L.value a) := by
  rw [← A.neg_one_smul a,L.map_smul _ _ trivial,F.neg_one_mul]

noncomputable def separatingFunctional {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F}
    (xs : List A.Carrier) (cover : ∀ i : A.Carrier, i ∈ xs) (p : A.Carrier) : AlgLinearFunctional A := by
  classical
  exact if h : p ≠ A.zero then Classical.choose (algSeparate xs cover p h) else algZeroFunctional (algFullSubspace A)

theorem separatingFunctional_value {K : Type w} {F : FieldOps K} {A : Algebra.{w,z} F}
    (xs : List A.Carrier) (cover : ∀ i : A.Carrier, i ∈ xs) (p : A.Carrier) (hp : p ≠ A.zero) :
    (separatingFunctional xs cover p).value p = F.one := by
  classical
  unfold separatingFunctional
  rw [dite_eq_left hp]
  exact Classical.choose_spec (algSeparate xs cover p hp)

/-- Every finite linear algebra has an injective linear map into a finite
    coordinate space, constructed from finitely many separating functionals. -/
noncomputable def finiteCoordinates {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F)
    (xs : List A.Carrier) (cover : ∀ i : A.Carrier, i ∈ xs) : Coordinates A xs.length where
  encode a i := (separatingFunctional xs cover xs[i.val]).value a
  inj a b he := by
    classical
    apply Classical.byContradiction
    intro hne
    let p := A.add a (A.neg b)
    have hp : p ≠ A.zero := fun h => hne ((A.sub_zero_iff a b).mp h)
    obtain ⟨j,hj,hjp⟩ := List.mem_iff_getElem.mp (cover p)
    let i : Fin xs.length := ⟨j,hj⟩
    have hval := congrFun he i
    change (separatingFunctional xs cover xs[i.val]).value a =
      (separatingFunctional xs cover xs[i.val]).value b at hval
    have hi : xs[i.val] = p := hjp
    rw [hi] at hval
    let L := separatingFunctional xs cover p
    have hone : L.value p = F.one := separatingFunctional_value xs cover p hp
    have hzero : L.value p = F.zero := by
      change L.value (A.add a (A.neg b)) = F.zero
      rw [L.map_add _ _ trivial trivial,algFunctional_map_neg,hval,F.add_neg]
    exact F.zero_ne_one (hzero.symm.trans hone)
  map_zero := by funext i; exact (separatingFunctional xs cover xs[i.val]).map_zero
  map_add a b := by funext i; exact (separatingFunctional xs cover xs[i.val]).map_add a b trivial trivial
  map_neg a := by funext i; exact algFunctional_map_neg (separatingFunctional xs cover xs[i.val]) a
  map_smul c a := by funext i; exact (separatingFunctional xs cover xs[i.val]).map_smul c a trivial

/-- FINAL SOURCE-LEVEL THEOREM: over any finite field, the equational
    subvarieties of the variety generated by any finite (not necessarily
    associative) linear algebra admit an injection into the natural numbers.
    Only finite covering lists for field and carrier are required. -/
theorem problem1_finite_algebra_countable {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F)
    (alphabet : List A.Carrier) (cover : ∀ a : A.Carrier, a ∈ alphabet)
    (scalars : List K) (finiteField : ∀ a : K, a ∈ scalars) : Countable (Subvariety A) :=
  problem1_countable_subvarieties (finiteCoordinates A alphabet cover) alphabet cover scalars finiteField

/-- The stronger ACC for actual finite algebras. -/
theorem finite_algebra_subvariety_no_strict_chain {K : Type w} {F : FieldOps K} (A : Algebra.{w,z} F)
    (alphabet : List A.Carrier) (cover : ∀ a : A.Carrier, a ∈ alphabet)
    (W : Nat → Subvariety A) (inc : ∀ i B, (W i).mem B → (W (i+1)).mem B) :
    ¬ ∀ i, ∃ B, (W (i+1)).mem B ∧ ¬ (W i).mem B :=
  subvariety_no_strict_chain (finiteCoordinates A alphabet cover) alphabet cover W inc

#print axioms higman_finite
#print axioms ordered_divisibility_wqo
#print axioms compatible_family_acc
#print axioms linear_separation
#print axioms subvariety_no_strict_chain
#print axioms problem1_countable_subvarieties
#print axioms finiteCoordinates
#print axioms finite_algebra_subvariety_no_strict_chain
#print axioms problem1_finite_algebra_countable

end OrderedSurjAgent49
