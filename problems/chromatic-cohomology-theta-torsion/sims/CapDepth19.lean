import Std

namespace CapDepth19

def depth (m k : Nat) : Nat := min k (m-k)

def budget (d : Nat) : Nat := 2^d-1

theorem depth_bounds {m k : Nat} (h : k <= m) :
    depth m k <= k ∧ depth m k <= m-k := by
  unfold depth; omega

theorem depth_reflect {m k : Nat} (h : k <= m) :
    depth m (m-k) = depth m k := by
  unfold depth; omega

theorem depth_descent {m k : Nat} (h1 : 1 <= k) (h2 : k < m) :
    depth (m-2) (k-1) = depth m k - 1 := by
  unfold depth; omega

theorem central_triple {m k D : Nat} (hD : 1 <= D) (h : D < depth m k) :
    1 <= k-1 ∧ k+1 < m ∧ D <= k-1 ∧ k+1 <= m-D := by
  unfold depth at h; omega

theorem cap_low_high {m a D : Nat} (h : depth m a <= D) :
    a <= D ∨ m-D <= a := by
  unfold depth at h; omega

theorem clip_low {k a D : Nat} (hk : D <= k-1) (ha : a <= D) (hD : 1 <= D) :
    min (k-1) a = a ∧ min k a = a ∧ min (k+1) a = a := by omega

theorem clip_high {m k a D : Nat} (hk : k+1 <= m-D) (ha : m-D <= a) :
    min (k-1) a = k-1 ∧ min k a = k ∧ min (k+1) a = k+1 := by omega

theorem no_kink_min {k a : Nat} (h : a ≠ k) (hk : 1 <= k) :
    2 * min k a = min (k-1) a + min (k+1) a := by omega

theorem depth_recursive {D D' d : Nat} (hD : 1 <= D) (h : D < d)
    (hp : D' <= D-1) (hr : d-1 <= D'+1) :
    D' = D-1 ∧ d = D+1 := by omega

theorem high_cap_depth {m a : Nat} (h : m < 2*a) (ha : a <= m) :
    depth m a = m-a ∧ 2*a-m = m-2*depth m a := by
  unfold depth; omega

theorem budget_zero : budget 0 = 0 := rfl

theorem budget_step (d : Nat) : budget (d+1) = 2*budget d+1 := by
  have h : 0 < 2^d := Nat.pow_pos (by decide : 0 < 2)
  unfold budget
  rw [Nat.pow_succ]
  omega

theorem budget_mono {d e : Nat} (h : d <= e) : budget d <= budget e := by
  induction h with
  | refl => exact Nat.le_refl _
  | @step e h ih =>
    rw [budget_step]
    omega

theorem budget_two_child {d u v w : Nat} (hu : budget d <= u)
    (hv : budget d <= v) (hw : u+v+1 <= w) : budget (d+1) <= w := by
  rw [budget_step]; omega

theorem centroid_budget {j O w : Nat} (hj : 1 <= j)
    (hO : O < 3*budget j+1) (hw : 2*w <= O) : w < budget (j+1) := by
  rw [budget_step]; omega

theorem central_three {j a u v w O : Nat} (ha : j <= a)
    (hu : budget a <= u) (hv : budget a <= v) (hw : budget a <= w)
    (hO : u+v+w+1 <= O) : 3*budget j+1 <= O := by
  have hb := budget_mono ha
  omega

theorem threshold_formula (j : Nat) : 3*budget j+1 = 3*2^j-2 := by
  have h : 0 < 2^j := Nat.pow_pos (by decide : 0 < 2)
  unfold budget; omega

theorem order_formula (j : Nat) : 2*(3*budget j+1)+1 = 6*2^j-3 := by
  rw [threshold_formula]
  have h : 0 < 2^j := Nat.pow_pos (by decide : 0 < 2)
  omega

#print axioms depth_bounds
#print axioms depth_reflect
#print axioms depth_descent
#print axioms central_triple
#print axioms cap_low_high
#print axioms clip_low
#print axioms clip_high
#print axioms no_kink_min
#print axioms depth_recursive
#print axioms high_cap_depth
#print axioms budget_zero
#print axioms budget_step
#print axioms budget_mono
#print axioms budget_two_child
#print axioms centroid_budget
#print axioms central_three
#print axioms threshold_formula
#print axioms order_formula

end CapDepth19
