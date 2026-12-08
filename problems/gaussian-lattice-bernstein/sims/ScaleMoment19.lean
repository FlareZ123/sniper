import Std

/-! Supporting exact discrete lemmas for the scale-cluster moment argument.
These are not a formalization of distributions, Gaussian kernels or Hardy norms. -/
namespace ScaleMoment19

def geomSum (r : Rat) : Nat → Rat
  | 0 => 0
  | k+1 => 1 + r * geomSum r k

theorem geomSum_mul (r : Rat) (k : Nat) :
    (1-r) * geomSum r k = 1-r^k := by
  induction k with
  | zero => simp [geomSum, Rat.sub_self]
  | succ k ih =>
    rw [geomSum, Rat.pow_succ]
    grind

theorem geomSum_nonneg (r : Rat) (hr : 0 ≤ r) (k : Nat) :
    0 ≤ geomSum r k := by
  induction k with
  | zero => simp [geomSum]
  | succ k ih =>
    simp only [geomSum]
    exact Rat.add_nonneg (by decide) (Rat.mul_nonneg hr ih)

theorem geomSum_le (r : Rat) (hr : 0 ≤ r) (_h1 : r < 1) (k : Nat) :
    (1-r) * geomSum r k ≤ 1 := by
  rw [geomSum_mul]
  have hp : 0 ≤ r^k := Rat.pow_nonneg hr
  grind

-- A nonincreasing positive component count has at most n-1 strict changes.
def drops (c : Nat → Nat) : Nat → Nat
  | 0 => 0
  | k+1 => drops c k + if c (k+1) < c k then 1 else 0

theorem drops_budget (c : Nat → Nat) (h : ∀ i, c (i+1) ≤ c i)
    (k : Nat) : drops c k + c k ≤ c 0 := by
  induction k with
  | zero => simp [drops]
  | succ k ih =>
    simp only [drops]
    have hk := h k
    split <;> omega

theorem drops_le (c : Nat → Nat) (h : ∀ i, c (i+1) ≤ c i)
    (hp : ∀ i, 0 < c i) (k : Nat) : drops c k ≤ c 0 - 1 := by
  have hb := drops_budget c h k
  have hk := hp k
  omega

-- Counting the number of constant-component-count intervals rather than
-- the (possibly huge) number of dyadic scales.
theorem intervals_le (c : Nat → Nat) (h : ∀ i, c (i+1) ≤ c i)
    (hp : ∀ i, 0 < c i) (k : Nat) : drops c k + 1 ≤ c 0 := by
  have hb := drops_budget c h k
  have hk := hp k
  omega

-- Earlier geometric volumes satisfy a bound that is uniform in the number
-- of earlier scales; this is the algebra behind disjoint measure allocation.
def previous (b : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => previous b k + b^k

theorem previous_mul (b : Nat) (hb : 1 ≤ b) (k : Nat) :
    (b-1) * previous b k + 1 = b^k := by
  induction k with
  | zero => simp [previous]
  | succ k ih =>
    rw [previous, Nat.mul_add, Nat.pow_succ]
    have hsplit : b = (b-1)+1 := by omega
    calc
      (b-1)*previous b k + (b-1)*b^k + 1 =
          ((b-1)*previous b k + 1) + (b-1)*b^k := by omega
      _ = b^k + (b-1)*b^k := by rw [ih]
      _ = b^k * b := by
        calc
          b^k + (b-1)*b^k = ((b-1)+1) * b^k := by simp [Nat.add_mul, Nat.add_comm]
          _ = b * b^k := by rw [← hsplit]
          _ = b^k * b := Nat.mul_comm _ _

theorem previous_small (b : Nat) (hb : 3 ≤ b) (k : Nat) :
    2 * previous b k + 1 ≤ b^k := by
  have h := previous_mul b (by omega) k
  have hmono : 2 * previous b k ≤ (b-1) * previous b k :=
    Nat.mul_le_mul_right _ (by omega)
  omega

-- Abstract support-cardinality check: each actual strict component merge
-- consumes at least one unit of the initial component budget.
theorem strict_merge_budget (c : Nat → Nat) (h : ∀ i, c (i+1) ≤ c i)
    (hp : ∀ i, 0 < c i) (n k : Nat) (hn : c 0 ≤ n) :
    drops c k + 1 ≤ n := by
  exact Nat.le_trans (intervals_le c h hp k) hn

#print axioms geomSum_mul
#print axioms geomSum_le
#print axioms drops_budget
#print axioms drops_le
#print axioms intervals_le
#print axioms previous_mul
#print axioms previous_small
#print axioms strict_merge_budget
end ScaleMoment19
