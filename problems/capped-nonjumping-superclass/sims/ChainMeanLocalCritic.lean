import Std

/-! Scaled integral arithmetic underlying the mean-row/maximum-column
fractional triangle proof. The analytic interval and square-root estimates
are not formalized here. -/
namespace ChainMeanLocalCritic

-- A row has signed deficit D=2q-u, with q the common unit scale.
-- q-off-diagonal loss at the terminal bounds the earlier row mass.
theorem signed_anchor (q d b e f s : Int)
    (hloss : e <= b - d) (hprefix : f <= s + e) :
    q - f >= d + q - (b+s) := by omega

theorem positive_ramp (q d b s : Int)
    (hbase : b >= d) (hanchor : b >= d + q - s) :
    b - d >= max 0 (q-s) := by omega

-- The deficit and overage identity, including negative row deficits.
def pos (x : Int) : Int := max x 0

theorem pos_sub_neg (x : Int) : pos x - pos (-x) = x := by
  unfold pos
  omega

def total : List Int -> Int
  | [] => 0
  | x :: xs => x + total xs

theorem total_deficit_identity (xs : List Int) :
    total (xs.map pos) - total (xs.map (fun x => pos (-x))) = total xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, total]
    have hx := pos_sub_neg x
    omega

theorem total_overage_bound (xs : List Int) (v deficit : Int)
    (hbudget : total xs >= deficit)
    (hterminal : total (xs.map pos) <= v) :
    total (xs.map (fun x => pos (-x))) <= v - deficit := by
  have h := total_deficit_identity xs
  omega

-- Greedy allocation matches the available cumulative capacity up to the
-- off-diagonal row mass q-c. This is the exact coverage inequality.
theorem greedy_coverage (q c s : Int) :
    max c (q-s) + min (q-c) s = q := by omega

-- Equivalent expression for the excess in a column.
theorem column_ramp (q c s : Int) :
    max c (q-s) = c + max 0 (q-(c+s)) := by omega

-- Extending an earlier column's prefix by increasing anchors cannot
-- increase its ramp; increasing tail anchors cannot decrease its capacity.
theorem monotone_ramp (q s s' : Int) (h : s <= s') :
    max 0 (q-s') <= max 0 (q-s) := by omega

theorem ramp_tail_preserved (r r' t t' : Int)
    (h : r <= t) (hr : r' <= r) (ht : t <= t') : r' <= t' := by omega

-- Convert the squared capacity bound to the displayed finite root bound.
-- Write x for sqrt(m), w for W, z for sqrt(n), after exact scaling.
theorem square_capacity (w x z : Nat)
    (h : z*z <= w*w + 4*w*x + 2*x*x) : z <= w+2*x := by
  by_cases hn : z <= w+2*x
  · exact hn
  have hgt : w+2*x < z := by omega
  have hsq := Nat.mul_self_lt_mul_self hgt
  have hid : (w+2*x)*(w+2*x) = w*w+4*w*x+4*x*x := by grind
  have hle : 2*x*x <= 4*x*x := by
    have := Nat.mul_le_mul_right x (Nat.mul_le_mul_right x (show 2 <= 4 by decide))
    exact this
  omega

#print axioms signed_anchor
#print axioms positive_ramp
#print axioms total_deficit_identity
#print axioms total_overage_bound
#print axioms greedy_coverage
#print axioms column_ramp
#print axioms monotone_ramp
#print axioms ramp_tail_preserved
#print axioms square_capacity
end ChainMeanLocalCritic
