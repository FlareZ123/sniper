import Std

namespace CantorMultiplier1

/-- Prefix-value with the least significant digit first. -/
def balancedValue : List Int → Int
  | [] => 0
  | d :: ds => d + 3 * balancedValue ds

def balanced (ds : List Int) : Prop := ∀ d ∈ ds, -1 ≤ d ∧ d ≤ 1

/-- Finite balanced ternary expansions of the same length are unique. -/
theorem balanced_unique (xs ys : List Int) (hlen : xs.length = ys.length)
    (hx : balanced xs) (hy : balanced ys)
    (hval : balancedValue xs = balancedValue ys) : xs = ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys <;> simp_all
  | cons x xs ih =>
    cases ys with
    | nil => simp at hlen
    | cons y ys =>
      have hx0 := hx x (by simp)
      have hy0 := hy y (by simp)
      have hxt : balanced xs := by
        intro d hd
        exact hx d (by simp [hd])
      have hyt : balanced ys := by
        intro d hd
        exact hy d (by simp [hd])
      simp only [balancedValue] at hval
      have hxy : x = y := by omega
      have hv : balancedValue xs = balancedValue ys := by omega
      have hl : xs.length = ys.length := by simpa using hlen
      rw [hxy, ih ys hl hxt hyt hv]

/-- Count actual pairs of binary digits realizing the signed difference. -/
def digitPairs (e : Int) : List (Int × Int) :=
  [(0,0), (0,1), (1,0), (1,1)].filter fun p => p.1 - p.2 == e

def pairWays : List Int → Nat
  | [] => 1
  | e :: es => (digitPairs e).length * pairWays es

def zeros : List Int → Nat
  | [] => 0
  | e :: es => (if e = 0 then 1 else 0) + zeros es

theorem digit_pair_count (e : Int) (h : -1 ≤ e ∧ e ≤ 1) :
    (digitPairs e).length = 2 ^ (if e = 0 then 1 else 0) := by
  have he : e = -1 ∨ e = 0 ∨ e = 1 := by omega
  rcases he with he | he | he <;> subst e <;> decide

theorem prefix_pair_count (ds : List Int) (h : balanced ds) :
    pairWays ds = 2 ^ zeros ds := by
  induction ds with
  | nil => rfl
  | cons d ds ih =>
    have hd := h d (by simp)
    have ht : balanced ds := by
      intro e he
      exact h e (by simp [he])
    simp only [pairWays, zeros, digit_pair_count d hd, ih ht, Nat.pow_add]

/-- Exact one-step carry equation in the closed interval automaton. -/
theorem carry_step (q j0 j d b k A B p : Int)
    (hk : k = 3*j + d - q*b) (h : j = p*j0 + A - q*B) :
    k = (3*p)*j0 + (3*A+d) - q*(3*B+b) := by
  rw [hk, h]
  simp only [Int.mul_sub, Int.mul_add, Int.mul_assoc]
  rw [show q * (3 * B) = 3 * (q * B) by
    rw [← Int.mul_assoc, Int.mul_comm q 3, Int.mul_assoc]]
  omega

/-- A zero block of length h multiplies the nonzero residual by 3^h.
    The bounded residual implies 3^h < q. -/
theorem zero_block_bound (q h a : Nat) (ha : 1 ≤ a)
    (hb : 3^h*a < q) : 3^h < q := by
  have hm := Nat.mul_le_mul_left (3^h) ha
  simp at hm
  exact Nat.lt_of_le_of_lt hm hb

/-- Consecutive nonempty child intervals never give a negative boundary gap. -/
theorem boundary_gap_nonneg (d e l u : Int)
    (h : d+1 ≤ e) (hl : 0 ≤ l) (hu : u ≤ 1) :
    0 ≤ e-d+l-u := by omega

#print axioms balanced_unique
#print axioms digit_pair_count
#print axioms prefix_pair_count
#print axioms carry_step
#print axioms zero_block_bound
#print axioms boundary_gap_nonneg

end CantorMultiplier1
