import Std

namespace ParallelCactusFibers3

/-- Along a signature path, each repeated-child choice multiplies its orbit
    size by at least two. The path multiplicity is the product of its factors. -/
def repeated : List Nat → Nat
  | [] => 0
  | m :: ms => (if 2 ≤ m then 1 else 0) + repeated ms

def multiplicity : List Nat → Nat
  | [] => 1
  | m :: ms => m * multiplicity ms

theorem product_lower (ms : List Nat) (h : ∀ m ∈ ms, 1 ≤ m) :
    2 ^ repeated ms ≤ multiplicity ms := by
  induction ms with
  | nil => decide
  | cons m ms ih =>
    have hm : 1 ≤ m := h m (by simp)
    have hs : ∀ x ∈ ms, 1 ≤ x := fun x hx => h x (by simp [hx])
    have hp := ih hs
    simp only [repeated, multiplicity]
    split
    · rename_i h₂
      rw [Nat.add_comm, Nat.pow_succ]
      calc
        2 ^ repeated ms * 2 ≤ multiplicity ms * 2 := Nat.mul_le_mul_right 2 hp
        _ ≤ multiplicity ms * m := Nat.mul_le_mul_left _ h₂
        _ = m * multiplicity ms := Nat.mul_comm _ _
    · simp only [Nat.zero_add]
      calc
        2 ^ repeated ms ≤ multiplicity ms := hp
        _ = 1 * multiplicity ms := (Nat.one_mul _).symm
        _ ≤ m * multiplicity ms := Nat.mul_le_mul_right _ hm

/-- A signature path can have at most logarithmically many repeated choices:
    if n < 2^(d+1), the count is at most d. -/
theorem repeat_bound (ms : List Nat) (n d : Nat)
    (h : ∀ m ∈ ms, 1 ≤ m) (hm : multiplicity ms ≤ n)
    (hn : n < 2 ^ (d+1)) : repeated ms ≤ d := by
  by_cases hgood : repeated ms ≤ d
  · exact hgood
  · have hd : d+1 ≤ repeated ms := by omega
    have hpow : 2 ^ (d+1) ≤ 2 ^ repeated ms := Nat.pow_le_pow_right (by decide) hd
    have hcontra := Nat.le_trans hpow (Nat.le_trans (product_lower ms h) hm)
    omega

/-- Additional trie-divergence positions are bounded by the other signatures. -/
theorem ordinal_bound (repeatCount divergenceCount d k : Nat)
    (hr : repeatCount ≤ d) (hd : divergenceCount < k) :
    repeatCount + divergenceCount ≤ d + k - 1 := by omega

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

/-- Twice the unordered-pair count is the ordered-pair count. Define the
    ranked histories via the exact triangular-number recurrence. -/
def pairs : Nat → Nat
  | 0 => 0
  | n+1 => pairs n+n

theorem twice_pairs (n : Nat) : 2 * pairs n = n * (n-1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    cases n with
    | zero => decide
    | succ n =>
      change 2 * (pairs (n+1) + (n+1)) = (n+2)*(n+1)
      rw [Nat.mul_add, ih]
      simp only [Nat.add_sub_cancel, Nat.add_mul, Nat.mul_add]
      omega

def histories : Nat → Nat
  | 0 => 1
  | 1 => 1
  | n+2 => pairs (n+2) * histories (n+1)

/-- R_k 2^(k-1)=k!(k-1)! is the exact combinatorial coefficient identity. -/
theorem history_factorial (n : Nat) : histories (n+1) * 2^n = fact (n+1) * fact n := by
  induction n with
  | zero => decide
  | succ n ih =>
    change (pairs (n+2) * histories (n+1)) * 2^(n+1) =
      ((n+2)*fact (n+1)) * ((n+1)*fact n)
    rw [Nat.pow_succ]
    calc
      _ = (2 * pairs (n+2)) * (histories (n+1) * 2^n) := by ac_rfl
      _ = ((n+2)*(n+1)) * (fact (n+1)*fact n) := by rw [twice_pairs, ih]; simp
      _ = _ := by ac_rfl

#eval histories 5
#print axioms product_lower
#print axioms repeat_bound
#print axioms ordinal_bound
#print axioms twice_pairs
#print axioms history_factorial

end ParallelCactusFibers3
