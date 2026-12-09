import Std

namespace PointedCatalan

-- All ranks are zero based.  Inserting rank j lifts the old ranks >= j.
def liftRank (j x : Nat) : Nat := if x < j then x else x + 1
def dropRank (j y : Nat) : Nat := if y < j then y else y - 1

theorem lift_lt_iff (j x y : Nat) : liftRank j x < liftRank j y ↔ x < y := by
  unfold liftRank
  split <;> split <;> omega

theorem lift_ne (j x : Nat) : liftRank j x ≠ j := by
  unfold liftRank
  split <;> omega

theorem drop_lift (j x : Nat) : dropRank j (liftRank j x) = x := by
  unfold liftRank dropRank
  split <;> (try split) <;> omega

theorem lift_drop (j y : Nat) (h : y ≠ j) : liftRank j (dropRank j y) = y := by
  unfold liftRank dropRank
  split <;> (try split) <;> omega

theorem lift_bound (m j x : Nat) (hx : x < m) : liftRank j x < m+1 := by
  unfold liftRank
  split <;> omega

theorem drop_bound (m j y : Nat) (hj : j ≤ m) (hy : y < m+1) (hne : y ≠ j) :
    dropRank j y < m := by
  unfold dropRank
  split <;> omega

-- A cut of a permutation into a direct sum: every earlier value is smaller.
def Sep (p : Nat → Nat) (m k : Nat) : Prop :=
  ∀ i l, i < k → k ≤ l → l < m → p i < p l

def insertLast (p : Nat → Nat) (m j i : Nat) : Nat :=
  if i < m then liftRank j (p i) else j

theorem internal_cut_restricts (p : Nat → Nat) (m j k : Nat) (hk : k < m)
    (h : Sep (insertLast p m j) (m+1) k) : Sep p m k := by
  intro i l hi hl hm
  have him : i < m := by omega
  have hh := h i l hi hl (by omega)
  simp [insertLast, him, hm] at hh
  exact (lift_lt_iff j (p i) (p l)).mp hh

theorem append_indecomposable (p : Nat → Nat) (m j : Nat)
    (hj : j < m) (hmax : ∃ i, i < m ∧ p i = m-1)
    (hp : ∀ k, 0 < k → k < m → ¬ Sep p m k) :
    ∀ k, 0 < k → k < m+1 → ¬ Sep (insertLast p m j) (m+1) k := by
  intro k hk hkm h
  by_cases hlt : k < m
  · exact hp k hk hlt (internal_cut_restricts p m j k hlt h)
  · have hke : k = m := by omega
    obtain ⟨i, hi, he⟩ := hmax
    have hh := h i m (by omega) (by omega) (by omega)
    simp [insertLast, hi, he, liftRank] at hh
    split at hh <;> omega

-- The 231 predicate is preserved exactly by the insertion rank lift.
def Is231 (a b c : Nat) : Prop := c < a ∧ a < b

theorem lift_231_iff (j a b c : Nat) :
    Is231 (liftRank j a) (liftRank j b) (liftRank j c) ↔ Is231 a b c := by
  simp [Is231, lift_lt_iff]

-- The combinatorial length conditions for an arbitrary half-integer ladder.
-- d encodes TWICE the desired rate, so j=K-d is its number of slots.
theorem ladder_slots (K d T t : Nat) (ht : t ≤ T) (hK : d + 2*T + 1 ≤ K) :
    2*t+1 ≤ K-d ∧ K-d = 2*t+(K-d-2*t) ∧ K-(K-d)=d := by omega

theorem ladder_decreasing (K d e : Nat) (h : d < e) (he : e ≤ K) :
    K-e < K-d := by omega

-- Formalizes the finite recursive witness count for K deletions of 4-patterns.
def witnessBound : Nat → Nat
  | 0 => 4
  | k+1 => 4 + 4*witnessBound k

theorem witness_bound_closed (k : Nat) : 3*witnessBound k + 4 = 4*4^(k+1) := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [witnessBound, Nat.pow_succ]
    omega

#print axioms lift_lt_iff
#print axioms lift_ne
#print axioms drop_lift
#print axioms lift_drop
#print axioms lift_bound
#print axioms drop_bound
#print axioms internal_cut_restricts
#print axioms append_indecomposable
#print axioms lift_231_iff
#print axioms ladder_slots
#print axioms ladder_decreasing
#print axioms witness_bound_closed

end PointedCatalan
