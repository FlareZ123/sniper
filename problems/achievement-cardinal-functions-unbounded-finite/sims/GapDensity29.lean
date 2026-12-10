import Std

namespace GapDensity29

-- Exact normalized gap endpoints, after clearing denominators 1024.
theorem gap_arithmetic :
    12224 < 16 * (1024 - 3) ∧
    16 * (3 * 1024 + 3) < 64 * 1024 := by decide

theorem block_total : 2 * ((List.range 64).map (fun i => 64+i)).sum = 12224 := by decide

-- The quotient-remainder witness for every consecutive 32-subset digit.
def idx (h i : Nat) : Nat := i + h/32 + if 32-h%32 ≤ i then 1 else 0

theorem idx_bound (h i : Nat) (hh : h ≤ 1024) (hi : i < 32) : idx h i < 64 := by
  have hd := Nat.div_add_mod h 32
  have hm := Nat.mod_lt h (by decide : 0 < 32)
  unfold idx
  split <;> omega

theorem idx_strict (h i j : Nat) (hij : i < j) : idx h i < idx h j := by
  unfold idx
  split <;> split <;> omega

theorem sum_map_shift (xs : List Nat) (a : Nat) :
    (xs.map (fun x => a+x)).sum = xs.length*a + xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_mul, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]

theorem sum_map_add (xs : List Nat) (f g : Nat → Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_assoc, Nat.add_left_comm]

theorem sum_threshold (n k : Nat) :
    ((List.range n).map (fun i => if k ≤ i then 1 else 0)).sum = n-k := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ, List.map_append, List.sum_append, ih]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.add_zero]
    split <;> omega

theorem digit_witness (h : Nat) (hh : h ≤ 1024) :
    (∀ i < 32, idx h i < 64) ∧
    (∀ i j, i < j → idx h i < idx h j) ∧
    ((List.range 32).map (fun i => 64+idx h i)).sum = 2544+h := by
  refine ⟨fun i hi => idx_bound h i hh hi, idx_strict h, ?_⟩
  have hd := Nat.div_add_mod h 32
  have hm := Nat.mod_lt h (by decide : 0 < 32)
  have hs : (List.range 32).sum = 496 := by decide
  have heq : (fun i => 64+idx h i) = (fun i => (64+h/32+i)+(if 32-h%32 ≤ i then 1 else 0)) := by
    funext i
    unfold idx
    omega
  rw [heq, sum_map_add, sum_map_shift, sum_threshold, List.length_range, hs]
  omega

-- Literal countable-core condition: a binary pair sum can only be binary
-- for all distinct indices when there is at most one primary one.
theorem at_most_one {I : Type} (t : I → Nat) (s : I → I → Nat)
    (ht : ∀ i, t i ≤ 1) (hs : ∀ i j, s i j ≤ 1)
    (he : ∀ i j, i ≠ j → s i j = t i + t j) :
    ∀ i j, t i = 1 → t j = 1 → i = j := by
  intro i j hi hj
  classical
  by_cases hn : i = j
  · exact hn
  · have he' := he i j hn
    have hs' := hs i j
    omega

#print axioms gap_arithmetic
#print axioms block_total
#print axioms idx_bound
#print axioms idx_strict
#print axioms digit_witness
#print axioms at_most_one
end GapDensity29
