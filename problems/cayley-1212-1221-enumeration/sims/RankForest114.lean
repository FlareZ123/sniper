import Std

namespace RankForest114

/-- Earlier neighbor count (including own type) for a path of types. -/
def neighbors (t : Nat) (w : List Nat) : Nat :=
  (w.filter (fun u => decide (u ≤ t+1 ∧ t ≤ u+1))).length

/-- Rank word in reverse order. A new vertex chooses one of two virtual
    roots or an earlier neighbor vertex. -/
def weight : List Nat → Nat
  | [] => 1
  | t::w => (neighbors t w + 2) * weight w

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

theorem neighbor_bound (t : Nat) (w : List Nat) : neighbors t w ≤ w.length := by
  exact List.length_filter_le _ _

theorem positive_weight (w : List Nat) : 0 < weight w := by
  induction w with
  | nil => decide
  | cons t w ih =>
    unfold weight
    exact Nat.mul_pos (by omega) ih

theorem factorial_bound (w : List Nat) : weight w ≤ fact (w.length+1) := by
  induction w with
  | nil => decide
  | cons t w ih =>
    have hb : neighbors t w + 2 ≤ w.length + 2 := by
      have := neighbor_bound t w
      omega
    calc
      weight (t::w) = (neighbors t w + 2) * weight w := rfl
      _ ≤ (w.length+2) * fact (w.length+1) := Nat.mul_le_mul hb ih
      _ = fact ((t::w).length+1) := rfl

/-- The factor list is marked by whether the entry is the last factor of
    its type. Splitting into retained and omitted factors is exact. -/
def retained : List (Bool × Nat) → Nat
  | [] => 1
  | (b,x)::xs => if b then retained xs else x * retained xs

def omitted : List (Bool × Nat) → Nat
  | [] => 1
  | (b,x)::xs => if b then x * omitted xs else omitted xs

def numberOmitted : List (Bool × Nat) → Nat
  | [] => 0
  | (b,_)::xs => if b then numberOmitted xs+1 else numberOmitted xs

def full : List (Bool × Nat) → Nat
  | [] => 1
  | (_,x)::xs => x * full xs

theorem split_factors (xs : List (Bool × Nat)) : full xs = retained xs * omitted xs := by
  induction xs with
  | nil => decide
  | cons p xs ih =>
    obtain ⟨b,x⟩ := p
    cases b <;> simp [full,retained,omitted,ih,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm]

theorem omission_bound (xs : List (Bool × Nat)) (M : Nat)
    (h : ∀ p ∈ xs, p.2 ≤ M) : omitted xs ≤ M^(numberOmitted xs) := by
  induction xs with
  | nil => simp [omitted,numberOmitted]
  | cons p xs ih =>
    obtain ⟨b,x⟩ := p
    have hx : x ≤ M := h (b,x) (by simp)
    have hxs : ∀ p ∈ xs, p.2 ≤ M := by
      intro p hp
      exact h p (by simp [hp])
    have hi := ih hxs
    cases b with
    | false => simpa [omitted,numberOmitted] using hi
    | true =>
      simpa [omitted,numberOmitted,Nat.pow_succ,Nat.mul_comm] using Nat.mul_le_mul hx hi

theorem polynomial_loss (xs : List (Bool × Nat)) (M : Nat)
    (h : ∀ p ∈ xs, p.2 ≤ M) : full xs ≤ retained xs * M^(numberOmitted xs) := by
  rw [split_factors]
  exact Nat.mul_le_mul_left _ (omission_bound xs M h)

#print axioms neighbor_bound
#print axioms positive_weight
#print axioms factorial_bound
#print axioms split_factors
#print axioms omission_bound
#print axioms polynomial_loss
end RankForest114
