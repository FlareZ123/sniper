import Std

namespace BurningBridge95

variable {V : Type} (A : V → V → Prop)

inductive Walk : Nat → V → V → Prop where
  | nil (v : V) : Walk 0 v v
  | cons {l : Nat} {x y z : V} : A x y → Walk l y z → Walk (l+1) x z

def Ball (r : Nat) (x y : V) : Prop := ∃ l, l ≤ r ∧ Walk A l x y

theorem walk_append {l m : Nat} {x y z : V} (h : Walk A l x y) (g : Walk A m y z) :
    Walk A (l+m) x z := by
  induction h with
  | nil v => simpa using g
  | @cons l x y w hxy hrest ih =>
    have ht := Walk.cons hxy (ih g)
    simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using ht

theorem ball_trans {r s : Nat} {x y z : V} (h : Ball A r x y) (g : Ball A s y z) : Ball A (r+s) x z := by
  obtain ⟨l, hl, hw⟩ := h
  obtain ⟨m, hm, hv⟩ := g
  exact ⟨l+m, by omega, walk_append A hw hv⟩

theorem ball_mono {r s : Nat} {x y : V} (h : r ≤ s) (g : Ball A r x y) : Ball A s x y := by
  obtain ⟨l, hl, hw⟩ := g
  exact ⟨l, by omega, hw⟩

-- Index 0 is the first ignition; radius at terminal time k-1 is k-1-i.
def Cover (k : Nat) (c : Nat → V) : Prop :=
  ∀ v : V, ∃ i : Nat, i < k ∧ Ball A (k-1-i) (c i) v

-- A scheduled ignition at j is fresh if no earlier ignition can burn it
-- strictly before its own round. This is the standard distance >= j-i rule.
def FreshPrefix (n : Nat) (c : Nat → V) : Prop :=
  ∀ i j : Nat, i < j → j < n → ¬ Ball A (j-1-i) (c i) (c j)

def replace (c : Nat → V) (n : Nat) (v : V) : Nat → V :=
  fun i => if i = n then v else c i

theorem replace_at (c : Nat → V) (n : Nat) (v : V) : replace c n v n = v := by simp [replace]
theorem replace_other (c : Nat → V) (n i : Nat) (v : V) (h : i ≠ n) : replace c n v i = c i := by simp [replace,h]

-- A minimal length-k ball cover never has all vertices already covered
-- by the first n ignitions at round n-1 for n<k.
theorem fresh_vertex (k n : Nat) (c : Nat → V) (hn : n < k)
    (minimal : ∀ l < k, ¬ ∃ d : Nat → V, Cover A l d) :
    ∃ v : V, ∀ i < n, ¬ Ball A (n-1-i) (c i) v := by
  classical
  apply Classical.byContradiction
  intro h
  apply minimal n hn
  refine ⟨c, ?_⟩
  intro v
  apply Classical.byContradiction
  intro hv
  apply h
  refine ⟨v, ?_⟩
  intro i hi hb
  exact hv ⟨i,hi,hb⟩

-- If the n-th center is already burned, its final ball is redundant.
-- Replacing it by a fresh vertex preserves the whole final cover.
theorem repair_cover (k n : Nat) (c : Nat → V) (v : V) (hn : n < k)
    (hc : Cover A k c) (redundant : ∃ i < n, Ball A (n-1-i) (c i) (c n)) :
    Cover A k (replace c n v) := by
  obtain ⟨i, hi, hreach⟩ := redundant
  intro x
  obtain ⟨j, hj, hjx⟩ := hc x
  by_cases h : j = n
  · subst j
    refine ⟨i, by omega, ?_⟩
    rw [replace_other c n i v (by omega)]
    exact ball_mono A (show (n-1-i)+(k-1-n) ≤ k-1-i by omega) (ball_trans A hreach hjx)
  · refine ⟨j, hj, ?_⟩
    rwa [replace_other c n j v h]

theorem repair_prefix (n : Nat) (c : Nat → V) (v : V)
    (hf : FreshPrefix A n c) (hv : ∀ i < n, ¬ Ball A (n-1-i) (c i) v) :
    FreshPrefix A (n+1) (replace c n v) := by
  intro i j hij hj
  have hin : i ≠ n := by omega
  rw [replace_other c n i v hin]
  by_cases h : j=n
  · subst j
    rw [replace_at]
    exact hv i hij
  · rw [replace_other c n j v h]
    exact hf i j hij (by omega)

-- Prefix repair induction proves the separation condition, not just an
-- arithmetic bound or a finite instance. No graph finiteness is needed.
theorem extend_fresh (k n : Nat) (hn : n ≤ k)
    (hc : ∃ c : Nat → V, Cover A k c)
    (minimal : ∀ l < k, ¬ ∃ d : Nat → V, Cover A l d) :
    ∃ c : Nat → V, Cover A k c ∧ FreshPrefix A n c := by
  classical
  induction n with
  | zero =>
      obtain ⟨c,hc⟩ := hc
      exact ⟨c,hc,by intro i j hij hj; omega⟩
  | succ n ih =>
      obtain ⟨c,hc,hf⟩ := ih (by omega)
      by_cases good : ∀ i < n, ¬ Ball A (n-1-i) (c i) (c n)
      · refine ⟨c,hc,?_⟩
        intro i j hij hj
        by_cases h : j = n
        · subst j; exact good i hij
        · exact hf i j hij (by omega)
      · have bad : ∃ i < n, Ball A (n-1-i) (c i) (c n) := by
          apply Classical.byContradiction
          intro h
          apply good
          intro i hi hb
          exact h ⟨i,hi,hb⟩
        obtain ⟨v,hv⟩ := fresh_vertex A k n c (by omega) minimal
        exact ⟨replace c n v, repair_cover A k n c v (by omega) hc bad,
          repair_prefix A n c v hf hv⟩

theorem minimum_cover_has_burning_sequence (k : Nat)
    (hc : ∃ c : Nat → V, Cover A k c)
    (minimal : ∀ l < k, ¬ ∃ d : Nat → V, Cover A l d) :
    ∃ c : Nat → V, Cover A k c ∧ FreshPrefix A k c :=
  extend_fresh A k k (Nat.le_refl k) hc minimal

-- Actual minimal lengths coincide; this is the bridge used by the A16
-- cover inequalities. It explicitly rules out every shorter valid sequence.
theorem minimum_cover_equals_minimum_burning (k : Nat)
    (hc : ∃ c : Nat → V, Cover A k c)
    (minimal : ∀ l < k, ¬ ∃ d : Nat → V, Cover A l d) :
    (∃ c : Nat → V, Cover A k c ∧ FreshPrefix A k c) ∧
    (∀ l < k, ¬ ∃ d : Nat → V, Cover A l d ∧ FreshPrefix A l d) := by
  refine ⟨minimum_cover_has_burning_sequence A k hc minimal, ?_⟩
  intro l hl h
  obtain ⟨d,hd,_⟩ := h
  exact minimal l hl ⟨d,hd⟩

#print axioms walk_append
#print axioms repair_cover
#print axioms repair_prefix
#print axioms minimum_cover_has_burning_sequence
#print axioms minimum_cover_equals_minimum_burning

end BurningBridge95
