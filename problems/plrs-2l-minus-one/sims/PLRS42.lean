import Lean
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace PLRS42

def coeff : List Nat := [1,0,2,2,1,4,1,4,2,2,3,1,2]

def nextTerm (c h : List Nat) : Nat :=
  ((c.zip h.reverse).map (fun p => p.1 * p.2)).sum +
    if h.length < c.length then 1 else 0

def mkPrefix (c : List Nat) : Nat → List Nat
  | 0 => []
  | n+1 => if n = 0 then [1] else
      let h := mkPrefix c n
      h ++ [nextTerm c h]

def seq (c : List Nat) (n : Nat) : Nat :=
  if n = 0 then 1 else nextTerm c (mkPrefix c n)

theorem prefix_succ (c : List Nat) (n : Nat) : mkPrefix c (n+1) = mkPrefix c n ++ [seq c n] := by
  cases n with
  | zero => rfl
  | succ n => simp [mkPrefix, seq]

theorem prefix_length (c : List Nat) (n : Nat) : (mkPrefix c n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [prefix_succ]; simp [ih]

theorem prefix_range (c : List Nat) (n : Nat) : mkPrefix c n = (List.range n).map (seq c) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [prefix_succ, ih, List.range_succ, List.map_append]; rfl

-- Source indexing: seq c j = H_(j+1).
def IsPLRS (c : List Nat) (H : Nat → Nat) : Prop :=
  2 ≤ c.length ∧ 0 < c.headD 0 ∧ 0 < c.getLastD 0 ∧
  H 0 = 1 ∧ (∀ n, 0 < H n) ∧
  ∀ n, 0 < n → H n = nextTerm c ((List.range n).map H)

theorem next_lower (n : Nat) : seq coeff n ≤ seq coeff (n+1) := by
  rw [show seq coeff (n+1) = nextTerm coeff (mkPrefix coeff (n+1)) from by simp [seq]]
  rw [prefix_succ]
  simp [nextTerm, coeff, List.reverse_append]
  omega

theorem seq_positive (n : Nat) : 0 < seq coeff n := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.lt_of_lt_of_le ih (next_lower n)

theorem literal_plrs : IsPLRS coeff (seq coeff) := by
  refine ⟨by decide, by decide, by decide, by decide, seq_positive, ?_⟩
  intro n hn
  rw [show seq coeff n = nextTerm coeff (mkPrefix coeff n) from by simp [seq, show n ≠ 0 by omega]]
  rw [prefix_range]

-- Exact signed Brown gap for the source term H_(n+1).
def gap (H : Nat → Nat) (n : Nat) : Int :=
  1 + (((List.range n).map H).sum : Int) - (H n : Int)

theorem prefix_passes : ∀ i : Fin 25, 0 ≤ gap (seq coeff) i.val := by decide

theorem first_fail : gap (seq coeff) 28 = -1 := by decide

-- Completeness in the Brown-equivalent sense, not a surrogate truncated recurrence.
def BrownComplete (H : Nat → Nat) : Prop := ∀ n, 0 ≤ gap H n

theorem conjecture_false : ¬ (∀ c H, IsPLRS c H →
  (∀ n, n < 2*c.length-1 → 0 ≤ gap H n) → BrownComplete H) := by
  intro h
  have p := h coeff (seq coeff) literal_plrs (by
    intro n hn
    have hl : coeff.length = 13 := by decide
    rw [hl] at hn
    exact prefix_passes ⟨n, by omega⟩) 28
  rw [first_fail] at p
  omega

-- Every finite choice of distinct terms can be written as increasing indices,
-- a sublist of [0,...,k-1] for some k. No bound on k is imposed.
def Complete (H : Nat → Nat) : Prop :=
  ∀ m : Nat, 0 < m → ∃ (k : Nat) (is : List Nat), is.Sublist (List.range k) ∧
    (is.map H).sum = m

theorem seq_mono {i j : Nat} (h : i ≤ j) : seq coeff i ≤ seq coeff j := by
  induction j with
  | zero =>
    have he : i = 0 := by omega
    subst i
    exact Nat.le_refl _
  | succ j ih =>
    by_cases he : i = j+1
    · subst i; exact Nat.le_refl _
    · exact Nat.le_trans (ih (by omega)) (next_lower j)

theorem sum_le_of_sublist {xs ys : List Nat} (h : xs.Sublist ys) : xs.sum ≤ ys.sum := by
  induction h with
  | slnil => simp
  | cons a h ih => simp; omega
  | cons_cons a h ih => simp; omega

theorem mem_le_sum {a : Nat} {xs : List Nat} (h : a ∈ xs) : a ≤ xs.sum := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    simp only [List.mem_cons] at h
    simp only [List.sum_cons]
    rcases h with rfl | h
    · omega
    · have hh := ih h; omega

theorem filter_range (k b : Nat) :
  (List.range k).filter (fun i => decide (i < b)) = List.range (min k b) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [List.range_succ, List.filter_append, ih]
    by_cases h : k < b
    · simp [h, Nat.min_eq_left (show k ≤ b by omega), Nat.min_eq_left (show k+1 ≤ b by omega), List.range_succ]
    · simp [h, Nat.min_eq_right (show b ≤ k by omega), Nat.min_eq_right (show b ≤ k+1 by omega)]

theorem term_29 : seq coeff 28 = 211520426 := by decide

theorem sum_first_28 : ((List.range 28).map (seq coeff)).sum = 211520424 := by decide

theorem missing_integer : ¬ ∃ (k : Nat) (is : List Nat), is.Sublist (List.range k) ∧
    (is.map (seq coeff)).sum = 211520425 := by
  rintro ⟨k,is,hs,hm⟩
  have low : ∀ i, i ∈ is → i < 28 := by
    intro i hi
    by_cases hn : i < 28
    · exact hn
    · have hb := seq_mono (i:=28) (j:=i) (by omega)
      have hc : seq coeff i ≤ (is.map (seq coeff)).sum :=
        mem_le_sum (List.mem_map.mpr ⟨i,hi,rfl⟩)
      rw [term_29] at hb
      omega
  have hf := hs.filter (fun i => decide (i < 28))
  have he : is.filter (fun i => decide (i < 28)) = is :=
    List.filter_eq_self.mpr (by intro i hi; simp [low i hi])
  rw [he, filter_range] at hf
  have hs28 := hf.trans (List.range_sublist.mpr (show min k 28 ≤ 28 by omega))
  have hh := sum_le_of_sublist (hs28.map (seq coeff))
  rw [hm, sum_first_28] at hh
  omega

theorem incomplete : ¬ Complete (seq coeff) := by
  intro h
  exact missing_integer (h 211520425 (by decide))

theorem literal_disproof : ¬ (∀ c H, IsPLRS c H →
  (∀ n, n < 2*c.length-1 → 0 ≤ gap H n) → Complete H) := by
  intro h
  apply incomplete
  apply h coeff (seq coeff) literal_plrs
  intro n hn
  have hl : coeff.length = 13 := by decide
  rw [hl] at hn
  exact prefix_passes ⟨n, by omega⟩

#print axioms literal_plrs
#print axioms prefix_passes
#print axioms first_fail
#print axioms conjecture_false
#print axioms term_29
#print axioms sum_first_28
#print axioms missing_integer
#print axioms literal_disproof
end PLRS42
