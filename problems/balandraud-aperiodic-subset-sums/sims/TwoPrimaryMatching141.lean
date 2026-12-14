import Std.Tactic

/- Arithmetic/recursive matching core.  The leaves are the distinct residues
   in a binary low-bit trie; the analytic argument assigns actual labels to
   leaves and matches the unmatched representatives across each split. -/
inductive Trie141 where
  | empty
  | point
  | split (left right : Trie141)
  deriving Repr

namespace Trie141

def count : Trie141 → Nat
  | .empty => 0
  | .point => 1
  | .split l r => count l + count r

def carry (a b : Nat) : Nat := if a % 2 = 1 ∧ b % 2 = 1 then 1 else 0

def pairs : Trie141 → Nat
  | .empty => 0
  | .point => 0
  | .split l r => pairs l + pairs r + carry (count l) (count r)

def weight : Trie141 → Nat
  | .empty => 0
  | .point => 0
  | .split l r => 2 * (weight l + weight r) + carry (count l) (count r)

theorem pairs_eq (t : Trie141) : pairs t = count t / 2 := by
  induction t with
  | empty => rfl
  | point => rfl
  | split l r hl hr =>
    simp only [pairs, count, hl, hr, carry]
    split <;> omega

theorem weighted_excess (t : Trie141) : count t ≤ weight t + 1 := by
  induction t with
  | empty => simp [count, weight]
  | point => simp [count, weight]
  | split l r hl hr =>
    simp only [count, weight, carry]
    split <;> omega

end Trie141

/- A minimal overweight prefix of positive weights uses at most cap+1
   matched pairs. Its actual-label cost is therefore at most 2(cap+1). -/
theorem positive_sum_length (xs : List Nat) (h : ∀ x ∈ xs, 1 ≤ x) :
    xs.length ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a as ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ as, 1 ≤ x := fun x hx => h x (by simp [hx])
    simp only [List.length_cons, List.sum_cons]
    have := ih ht
    omega

theorem prefix_budget (xs : List Nat) (cap : Nat)
    (h : ∀ x ∈ xs, 1 ≤ x) (hcap : xs.sum ≤ cap) :
    2 * (xs.length + 1) ≤ 2 * (cap + 1) := by
  have := positive_sum_length xs h
  omega

/- Ordinary (unweighted) matching gives the rank-free factor-two excess. -/
theorem nonorigin_excess (n : Nat) : n ≤ 1 + 2 * (n / 2) := by omega

theorem dummy_origin_excess (n : Nat) : n ≤ 2 * ((n + 1) / 2) := by omega

#print axioms Trie141.pairs_eq
#print axioms Trie141.weighted_excess
#print axioms positive_sum_length
#print axioms prefix_budget
#print axioms nonorigin_excess
#print axioms dummy_origin_excess
