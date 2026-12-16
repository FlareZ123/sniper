import Std

namespace NoncanonicalRankFour4

-- Degree-one separator recurrence, past the single marker's b-count.
-- The initial zero interval follows from phase saturation; the tail cannot grow.
theorem separator_tail_zero (m sep : Nat -> Int) (t : Nat)
    (early : forall n, n < t -> m n = 0)
    (ht : 0 < t)
    (hm : forall n, 0 <= m n) (hs : forall n, 0 <= sep n)
    (rec : forall n, t <= n+1 -> m (n+1) = m n - sep (n+1)) :
    forall n, m n = 0 := by
  intro n
  induction n with
  | zero => exact early 0 ht
  | succ n ih =>
    by_cases h : n+1 < t
    · exact early (n+1) h
    · have he := rec n (by omega)
      have hn := hm (n+1)
      have hn' := hs (n+1)
      omega

-- Cumulative rank-two envelope: V_2 has no coefficient at b-degrees 0 or 1.
-- For t>=3 use D=z^2(3-2z)/(1-z); for t=2 use D=2z^2.
def envelope (t n : Nat) : Nat :=
  if n < 2 then 0 else if t = 2 then 2 else n+1

theorem envelope_dominates (t n c : Nat)
    (ht : 2 <= t) (hcap : c <= min t (n+1))
    (hsmall : n < 2 -> c = 0) : c <= envelope t n := by
  unfold envelope
  split
  · rename_i h; rw [hsmall h]; exact Nat.le_refl 0
  · split
    · rename_i h; subst t; omega
    · omega

-- Coefficient of z^shift/(1-3z).
def g (n shift : Nat) : Int :=
  if shift <= n then (3 : Int)^(n-shift) else 0

theorem g_nonneg (n shift : Nat) : 0 <= g n shift := by
  unfold g
  split <;> simp [Int.pow_nonneg]

theorem g_monotone (n a b : Nat) (hab : a <= b) : g n b <= g n a := by
  unfold g
  split <;> split
  · rename_i hb ha
    have he : n-a = (n-b)+(b-a) := by omega
    rw [he, Int.pow_add]
    have hp : (1 : Int) <= 3 ^ (b-a) := by
      induction (b-a) with
      | zero => simp
      | succ k ih => rw [Int.pow_succ]; omega
    have hn : 0 <= (3 : Int) ^ (n-b) := Int.pow_nonneg (by decide)
    simpa using Int.mul_le_mul_of_nonneg_left hp hn
  · omega
  · exact Int.pow_nonneg (by decide)
  · omega

def delta (n : Nat) : Int := if n = 0 then 1 else 0

theorem delta_nonneg (n : Nat) : 0 <= delta n := by
  unfold delta
  split <;> omega

-- (1-z)^3/(1-3z) = 1 + (3z^2-z^3)/(1-3z)
theorem cubic_kernel (n : Nat) :
    0 <= delta n + 3*g n 2 - g n 3 := by
  have h := g_monotone n 2 3 (by decide)
  have h2 := g_nonneg n 2
  have hd := delta_nonneg n
  omega

-- (1-z)^2/(1-3z) = 1 + (z+z^2)/(1-3z)
theorem quadratic_kernel (n : Nat) :
    0 <= delta n + g n 1 + g n 2 := by
  have h1 := g_nonneg n 1
  have h2 := g_nonneg n 2
  have hd := delta_nonneg n
  omega

-- (1-z)^2(1-z-z^t)/(1-3z), for t>=2.
theorem k3_difference (n t : Nat) (ht : 2 <= t) :
    0 <= delta n + 3*g n 2 - g n 3 - g n t +
      2*g n (t+1) - g n (t+2) := by
  have h2 := g_nonneg n 2
  have h3 := g_monotone n 2 3 (by decide)
  have ht' := g_monotone n 2 t ht
  have h4 := g_monotone n (t+1) (t+2) (by omega)
  have h5 := g_nonneg n (t+1)
  have hd := delta_nonneg n
  omega

-- D=2z^2, t=2: (1-z)^2(1-z-z^2-D)/(1-3z).
theorem k2_difference_t2 (n : Nat) :
    0 <= delta n + 5*g n 3 - 3*g n 4 := by
  have h3 := g_nonneg n 3
  have h4 := g_monotone n 3 4 (by decide)
  have hd := delta_nonneg n
  omega

-- D=z^2(3-2z)/(1-z), t>=3. Exact shifted coefficients.
theorem k2_difference_tge3 (n t : Nat) (ht : 3 <= t) :
    0 <= delta n + 4*g n 3 - 2*g n 4 - g n t +
      2*g n (t+1) - g n (t+2) := by
  have h3 := g_nonneg n 3
  have h4 := g_monotone n 3 4 (by decide)
  have ht' := g_monotone n 3 t ht
  have h5 := g_monotone n (t+1) (t+2) (by omega)
  have h6 := g_nonneg n (t+1)
  have hd := delta_nonneg n
  omega

-- Finite coefficient convolution with a nonnegative correction.
def coeffConv (f h : Nat -> Int) (n k : Nat) : Int :=
  match k with
  | 0 => f 0 * h n
  | k+1 => coeffConv f h n k + f (k+1) * h (n-(k+1))

theorem coeffConv_nonneg (f h : Nat -> Int) (n k : Nat)
    (hf : forall i, 0 <= f i) (hh : forall i, 0 <= h i) :
    0 <= coeffConv f h n k := by
  induction k with
  | zero => exact Int.mul_nonneg (hf 0) (hh n)
  | succ k ih =>
    have hm := Int.mul_nonneg (hf (k+1)) (hh (n-(k+1)))
    simp only [coeffConv]
    omega

#print axioms separator_tail_zero
#print axioms envelope_dominates
#print axioms g_monotone
#print axioms cubic_kernel
#print axioms quadratic_kernel
#print axioms k3_difference
#print axioms k2_difference_t2
#print axioms k2_difference_tge3
#print axioms coeffConv_nonneg

end NoncanonicalRankFour4
