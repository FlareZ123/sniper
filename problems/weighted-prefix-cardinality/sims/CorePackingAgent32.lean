import Std

namespace CorePackingAgent32

/-- The two relevant boundary gaps can be padded to prescribed sizes. -/
theorem overlap_threshold (B p q x y ix jy : Nat)
    (hx : x + jy ≤ B) (hy : y + ix ≤ B)
    (hp : B + p ≤ x + y) (hq : B + q ≤ x + y) :
    q + ix ≤ x ∧ jy + p ≤ y := by omega

/-- Two sets of long-gap values fit in the remaining row capacity. -/
theorem long_count_bound (B t Mx My nx ny : Nat)
    (htx : t ≤ Mx) (hty : t ≤ My)
    (hs : Mx + My < B + t)
    (hx : nx ≤ Mx + 1 - t) (hy : ny ≤ My + 1 - t) :
    nx + ny ≤ B + 1 - t := by omega

/-- One-sided mixed case: capacities in the two allowed gap intervals. -/
theorem mixed_count_bound (i j nx ny : Nat)
    (hx : nx ≤ i) (hy : ny ≤ j) : nx + ny ≤ i + j := by omega

def b : Nat → List Bool
  | 0 => []
  | n+1 => false :: b n
def a : List Bool := [true]
def core2 (x : Nat) : List Bool := a ++ b x ++ a
def core3 (x y : Nat) : List Bool := a ++ b x ++ a ++ b y ++ a
def core4 (x s y : Nat) : List Bool := a ++ b x ++ a ++ b s ++ a ++ b y ++ a

theorem b_add (x y : Nat) : b (x+y) = b x ++ b y := by
  induction x with
  | zero => simp [b]
  | succ x ih => simp [Nat.succ_add, b, ih]

/-- Exact literal concatenation identity used for the opposite-order collision.
Exterior runs are left equal on both sides by the caller's additional b markers. -/
theorem padded_core_collision (p q x s y i j : Nat)
    (hx : q + i ≤ x) (hy : j + p ≤ y) :
    core3 x s ++ b j ++ b (y - (j+p)) ++ b p ++ a = core4 x s y ∧
    a ++ b q ++ b (x - (q+i)) ++ b i ++ core3 s y = core4 x s y := by
  have hy' : j + (y - (j+p)) + p = y := by omega
  have hx' : q + (x - (q+i)) + i = x := by omega
  constructor
  · simp only [core3, core4, List.append_assoc]
    rw [← List.append_assoc (b (y - (j+p))) (b p) a, ← b_add]
    rw [← List.append_assoc (b j) (b (y - (j+p) + p)) a, ← b_add]
    have he : j + (y - (j+p) + p) = y := by omega
    rw [he]
  · simp only [core3, core4, List.append_assoc]
    rw [← List.append_assoc (b (x - (q+i))) (b i) _, ← b_add]
    rw [← List.append_assoc (b q) (b (x - (q+i) + i)) _, ← b_add]
    have he : q + (x - (q+i) + i) = x := by omega
    rw [he]

#print axioms overlap_threshold
#print axioms long_count_bound
#print axioms mixed_count_bound
#print axioms padded_core_collision
end CorePackingAgent32
