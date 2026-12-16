import Std
set_option warningAsError true

namespace MultiAlternating96

theorem adjacent_trace_ne {a b c : Int} (h : a ≠ c) : a+b ≠ b+c := by omega

theorem monotone_two_step (l h : Nat) (hpar : l % 2 = h % 2)
    (hlower : l <= h + 1) (hupper : h <= l + 2) : h = l ∨ h = l + 2 := by omega

theorem same_parity_one_step (a b : Nat) (hp : a % 2 = b % 2)
    (h1 : a <= b+1) (h2 : b <= a+1) : a = b := by omega

theorem no_scalar_neighbor (i j s : Nat) (hgap : i+2 <= j)
    (hi : i <= s+1 ∧ s <= i+1 ∧ i+1 <= s+1 ∧ s <= i+2)
    (hj : j <= s+1 ∧ s <= j+1 ∧ j+1 <= s+1 ∧ s <= j+2) : False := by omega

inductive Chain : Nat → Nat → List Nat → Prop where
  | single (a : Nat) : Chain a a [a]
  | extend {a b c : Nat} {xs : List Nat} (h : Chain a b xs)
      (step : c = b ∨ c = b+2) : Chain a c (xs ++ [c])

theorem chain_parity {a b : Nat} {xs : List Nat} (h : Chain a b xs) : a % 2 = b % 2 := by
  induction h with
  | single => rfl
  | @extend b c xs h step ih => omega

theorem chain_attains {a b k : Nat} {xs : List Nat} (h : Chain a b xs)
    (h1 : a <= k) (h2 : k <= b) (hp : a % 2 = k % 2) : k ∈ xs := by
  induction h with
  | single =>
    have heq : k = a := by omega
    simp [heq]
  | @extend b c xs h step ih =>
    by_cases hkb : k <= b
    · exact List.mem_append_left _ (ih hkb)
    · have hpar := chain_parity h
      have heq : k = c := by omega
      simp [heq]

theorem missed_cut (t L : Nat) (h : t-1 <= L) (ht : 1 <= t)
    (hp : L % 2 ≠ (t-1) % 2) : t <= L := by omega

theorem flip_bounds (t a a' L L' : Nat) (ht : 5 <= t) (ha : a <= 2)
    (hL : t <= L) (ha' : a' <= a+1) (hL' : L <= L'+1) :
    a'+1 < t ∧ t-1 <= L' := by omega

theorem four_equal_prefix (a b c d : Int) (h : a+b = c+d)
    (h1 : a=b) (h2 : a=c) : d=a := by omega

theorem four_alternating_prefix (a b c d : Int) (h : a+b = c+d)
    (h1 : a=c) : d=b := by omega

#print axioms adjacent_trace_ne
#print axioms monotone_two_step
#print axioms same_parity_one_step
#print axioms no_scalar_neighbor
#print axioms chain_attains
#print axioms missed_cut
#print axioms flip_bounds
#print axioms four_equal_prefix
#print axioms four_alternating_prefix
end MultiAlternating96
