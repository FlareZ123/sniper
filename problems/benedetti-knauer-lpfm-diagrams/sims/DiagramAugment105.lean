import Std

namespace DiagramAugment105

abbrev Pred := Nat → Bool
abbrev Vec := Nat → Nat
abbrev Rank := Pred → Nat

def union (s t : Pred) : Pred := fun i => s i || t i
def inter (s t : Pred) : Pred := fun i => s i && t i
def compl (s : Pred) : Pred := fun i => !s i
def empty : Pred := fun _ => false
def full : Pred := fun _ => true

def count (x : Vec) (s : Pred) : Nat → Nat
  | 0 => 0
  | n+1 => count x s n + if s n then x n else 0

def total (x : Vec) (n : Nat) : Nat := count x full n

def bump (x : Vec) (i : Nat) : Vec := fun j => if i = j then x j + 1 else x j

def feasible (r : Rank) (x : Vec) (n : Nat) : Prop := ∀ s, count x s n ≤ r s

def submodular (r : Rank) : Prop := ∀ s t, r (union s t) + r (inter s t) ≤ r s + r t

theorem count_empty (x : Vec) (n : Nat) : count x empty n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [count, empty, ih]

theorem count_modular (x : Vec) (s t : Pred) (n : Nat) :
    count x (union s t) n + count x (inter s t) n = count x s n + count x t n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    cases hs : s n <;> cases ht : t n <;> simp [count, union, inter, hs, ht] <;> omega

theorem count_split (x : Vec) (s : Pred) (n : Nat) :
    total x n = count x s n + count x (compl s) n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    cases hs : s n <;> simp [total, count, full, compl, hs] at * <;> omega

theorem count_mono_on (x y : Vec) (s : Pred) (n : Nat)
    (h : ∀ i, i < n → s i = true → x i ≤ y i) : count x s n ≤ count y s n := by
  induction n with
  | zero => simp [count]
  | succ n ih =>
    have he := ih (fun i hi hs => h i (by omega) hs)
    cases hs : s n
    · simp [count, hs, he]
    · have hlast := h n (by omega) hs
      simp [count, hs]
      omega

theorem count_bump (x : Vec) (s : Pred) (n i : Nat) :
    count (bump x i) s n = count x s n + (if i < n ∧ s i = true then 1 else 0) := by
  induction n with
  | zero => simp [count]
  | succ n ih =>
    by_cases h : i = n
    · subst i
      simp [count, bump, ih]
      cases hs : s n <;> simp [hs] <;> omega
    · have hlt : i < n + 1 ↔ i < n := by omega
      simp [count, bump, ih, h, hlt]
      omega

theorem tight_union {r : Rank} {x : Vec} {n : Nat}
    (hr : submodular r) (hx : feasible r x n) (s t : Pred)
    (hs : count x s n = r s) (ht : count x t n = r t) :
    count x (union s t) n = r (union s t) := by
  have h1 := hr s t
  have h2 := hx (union s t)
  have h3 := hx (inter s t)
  have h4 := count_modular x s t n
  omega

theorem tight_cover {r : Rank} {x y : Vec} {n : Nat}
    (hr : submodular r) (he : r empty = 0) (hx : feasible r x n)
    (hw : ∀ i, i < n → x i < y i → ∃ s, s i = true ∧ count x s n = r s) :
    ∀ m, m ≤ n → ∃ t, count x t n = r t ∧ ∀ i, i < m → x i < y i → t i = true := by
  intro m
  induction m with
  | zero =>
    intro _
    exact ⟨empty, by rw [count_empty, he], fun i hi _ => by omega⟩
  | succ m ih =>
    intro hm
    obtain ⟨t, ht, hc⟩ := ih (by omega)
    by_cases hd : x m < y m
    · obtain ⟨s, hs, hst⟩ := hw m (by omega) hd
      refine ⟨union t s, tight_union hr hx t s ht hst, ?_⟩
      intro i hi hxy
      by_cases hh : i = m
      · subst i; simp [union, hs]
      · have hb := hc i (by omega) hxy
        simp [union, hb]
    · refine ⟨t, ht, ?_⟩
      intro i hi hxy
      have him : i ≠ m := fun e => hd (e ▸ hxy)
      exact hc i (by omega) hxy

theorem augment {r : Rank} {x y : Vec} {n : Nat}
    (hr : submodular r) (he : r empty = 0)
    (hx : feasible r x n) (hy : feasible r y n) (ht : total x n < total y n) :
    ∃ i, i < n ∧ x i < y i ∧ feasible r (bump x i) n := by
  classical
  apply Classical.byContradiction
  intro hn
  have hw : ∀ i, i < n → x i < y i → ∃ s, s i = true ∧ count x s n = r s := by
    intro i hi hxy
    have hb : ¬ feasible r (bump x i) n := fun h => hn ⟨i, hi, hxy, h⟩
    obtain ⟨s, hs⟩ := Classical.not_forall.mp hb
    have hc := count_bump x s n i
    have hf := hx s
    by_cases hm : s i = true
    · exact ⟨s, hm, by simp [hi, hm] at hc; omega⟩
    · simp [hi, hm] at hc
      omega
  obtain ⟨s, hs, hcover⟩ := tight_cover hr he hx hw n (Nat.le_refl n)
  have hyS := hy s
  have hout : count y (compl s) n ≤ count x (compl s) n := by
    apply count_mono_on
    intro i hi hnot
    apply Classical.byContradiction
    intro hbad
    have hb := hcover i hi (by omega)
    simp [compl, hb] at hnot
  have hxs := count_split x s n
  have hys := count_split y s n
  omega

-- A rank chain step: x is feasible at the next rank, a witness y fits under
-- the final capacity q and has strictly greater mass.  Augment within q.
theorem bounded_step {r : Rank} {x y q : Vec} {n : Nat}
    (hr : submodular r) (he : r empty = 0) (hx : feasible r x n)
    (hy : feasible r y n) (ht : total x n < total y n)
    (hxq : ∀ i, i < n → x i ≤ q i) (hyq : ∀ i, i < n → y i ≤ q i) :
    ∃ i, i < n ∧ feasible r (bump x i) n ∧
      total (bump x i) n = total x n + 1 ∧
      (∀ j, j < n → bump x i j ≤ q j) ∧ (∀ j, x j ≤ bump x i j) := by
  obtain ⟨i, hi, hxy, hfeas⟩ := augment hr he hx hy ht
  refine ⟨i, hi, hfeas, ?_, ?_, ?_⟩
  · unfold total
    rw [count_bump]
    simp [hi, full]
  · intro j hj
    by_cases h : i = j
    · subst j
      simp [bump]
      have := hyq i hi
      omega
    · simp [bump, h, hxq j hj]
  · intro j
    by_cases h : i = j <;> simp [bump, h]

-- Finite path construction.  Only the first n coordinates are used.
inductive Walk (r : Nat → Rank) (n : Nat) : Nat → Vec → Nat → Vec → Prop
  | nil (h : Nat) (x : Vec) : Walk r n h x h x
  | cons {h t : Nat} {x q : Vec} (i : Nat) (hi : i < n)
      (hb : feasible (r (h+1)) (bump x i) n)
      (rest : Walk r n (h+1) (bump x i) t q) : Walk r n h x t q

theorem total_eq_pointwise {x y : Vec} {n : Nat}
    (hle : ∀ i, i < n → x i ≤ y i) (h : total x n = total y n) :
    ∀ i, i < n → x i = y i := by
  intro i hi
  have hcount := count_mono_on x y full n (fun j hj _ => hle j hj)
  apply Classical.byContradiction
  intro hne
  have hxy : x i < y i := by have := hle i hi; omega
  have hbumple : ∀ j, j < n → bump x i j ≤ y j := by
    intro j hj
    by_cases hji : i = j
    · subst j; simp [bump]; omega
    · simp [bump, hji, hle j hj]
  have h1 := count_mono_on (bump x i) y full n (fun j hj _ => hbumple j hj)
  have h2 := count_bump x full n i
  simp [hi, full] at h2
  unfold total at h
  omega

theorem bounded_walk {r : Nat → Rank} {n t : Nat} {q : Vec}
    (hr : ∀ h, submodular (r h)) (he : ∀ h, r h empty = 0)
    (hmon : ∀ h s, r h s ≤ r (h+1) s)
    (hw : ∀ h, h ≤ t → ∃ y, feasible (r h) y n ∧ total y n = h ∧
       ∀ i, i < n → y i ≤ q i)
    (hq : total q n = t) :
    ∀ d h x, h+d=t → feasible (r h) x n → total x n = h →
       (∀ i, i < n → x i ≤ q i) →
       ∃ z, Walk r n h x t z ∧ ∀ i, i < n → z i = q i := by
  intro d
  induction d with
  | zero =>
    intro h x hht hx htx hxq
    have heq : h = t := by omega
    rw [heq]
    exact ⟨x, Walk.nil t x, total_eq_pointwise hxq (by omega)⟩
  | succ d ih =>
    intro h x hht hx htx hxq
    obtain ⟨y, hy, hty, hyq⟩ := hw (h+1) (by omega)
    have hxnext : feasible (r (h+1)) x n := fun s => Nat.le_trans (hx s) (hmon h s)
    obtain ⟨i, hi, hb, htotal, hqcap, _⟩ := bounded_step (hr (h+1)) (he (h+1)) hxnext hy (by omega) hxq hyq
    obtain ⟨z, hz, heq⟩ := ih (h+1) (bump x i) (by omega) hb (by omega) hqcap
    exact ⟨z, Walk.cons i hi hb hz, heq⟩

#print axioms count_modular
#print axioms count_bump
#print axioms tight_union
#print axioms augment
#print axioms bounded_step
#print axioms bounded_walk

end DiagramAugment105
