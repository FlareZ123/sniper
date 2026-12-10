import Std

/-! Core arithmetic and path-kernel uniqueness lemmas used in the
finite nonassociative retract construction. These lemmas do not formalize
finite-field linear algebra, the probability space, or the whole theorem. -/
namespace FiniteRetract

/-- Independent-rank case: count k projective points and one dependent
    line, then impose k independent N-dimensional constraints. -/
theorem independent_exponent (N k : Int) :
    k * (N - 1) + k - 1 - N * k = -1 := by
  rw [Int.mul_sub, Int.mul_one, Int.mul_comm k N]
  omega

/-- Starting in an n-dimensional core, the first dependence modulo the
    core has the same exponent regardless of the path length. -/
theorem attachment_exponent (N n i : Int) :
    n - 1 + (i - 1) * (N - 1) + (n + i - 2) - N * i = 2*n - 2 - N := by
  rw [Int.sub_mul, Int.mul_sub i N 1, Int.one_mul, Int.mul_one,
      Int.mul_comm i N]
  omega

/-- Rank-deficient case after dividing out independent representative
    scalings and imposing the k-1 remaining vector constraints. -/
theorem dependent_exponent (N n k m r : Int) :
    (k + m + 1 + N*k - r*(N-n)) - (k+1) - N*(k-1)
      = N+m-r*(N-n) := by
  rw [Int.mul_sub N k 1, Int.mul_one]
  omega

/-- The extra rank constraint absorbs the lost random equation. -/
theorem dependent_negative (N n m r : Int)
    (hn : 0 ≤ n) (hN : 2*n+3 ≤ N) (hr : 2 ≤ r) (hm : m ≤ r) :
    N + m - r*(N-n) ≤ -1 := by
  have hnon : 0 ≤ N-n-1 := by omega
  have hmul := Int.mul_le_mul_of_nonneg_right hr hnon
  rw [Int.mul_sub r (N-n) 1, Int.mul_one] at hmul
  omega

/-- In a tridiagonal path, the first coordinate and the boundary value
    determine the entire homogeneous solution. This is the recurrence
    component of the path matrix rank bound (one kernel coordinate).
    Each step can be an arbitrary function: for a weighted path with
    nonzero weights it is multiplication by a fixed scalar. -/
theorem recurrence_unique {α : Type} (f g : Nat → α)
    (step : Nat → α → α) (h0 : f 0 = g 0) (h1 : f 1 = g 1)
    (hf : ∀ i, f (i+2) = step i (f i))
    (hg : ∀ i, g (i+2) = step i (g i)) : ∀ i, f i = g i := by
  intro i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    match i with
    | 0 => exact h0
    | 1 => exact h1
    | k+2 => rw [hf, hg, ih k (by omega)]

/-- Bounded version, sufficient for a path of arbitrary finite length. -/
theorem recurrence_unique_bounded {α : Type} (f g : Nat → α)
    (step : Nat → α → α) (d : Nat) (h0 : f 0 = g 0) (h1 : f 1 = g 1)
    (hf : ∀ i, i+2 < d → f (i+2) = step i (f i))
    (hg : ∀ i, i+2 < d → g (i+2) = step i (g i)) :
    ∀ i, i < d → f i = g i := by
  intro i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    intro hi
    match i with
    | 0 => exact h0
    | 1 => exact h1
    | k+2 => rw [hf k hi, hg k hi, ih k (by omega) (by omega)]

#print axioms independent_exponent
#print axioms attachment_exponent
#print axioms dependent_exponent
#print axioms dependent_negative
#print axioms recurrence_unique
#print axioms recurrence_unique_bounded
end FiniteRetract
