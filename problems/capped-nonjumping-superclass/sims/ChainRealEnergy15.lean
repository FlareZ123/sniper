import Std

namespace ChainRealEnergy15

-- Exact active-mass accounting after common integer scaling.
theorem active_budget (r old new excess tail : Nat)
    (h : old = new + excess + tail) (hpos : r <= new) :
    r + excess + tail <= old := by omega

theorem active_tail (r M extra tail : Nat) (h : extra+tail+r <= M) :
    r <= M-extra-tail := by omega

-- Removing mass from a finite density lowers its truncated height by
-- no more than the removed mass, coordinate by coordinate.
theorem min_remove (a b z : Nat) (h : b <= a) :
    min a z <= min b z + (a-b) := by omega

theorem min_remove_sum (xs : List (Nat × Nat)) (z : Nat)
    (h : ∀ x ∈ xs, x.2 <= x.1) :
    (xs.map (fun x => min x.1 z)).sum <=
      (xs.map (fun x => min x.2 z)).sum + (xs.map (fun x => x.1-x.2)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := min_remove x.1 x.2 z (h x (by simp))
    have hi := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons,List.sum_cons]
    omega

-- Scalar height cap commutes with the truncated height coordinate.
theorem min_cap (a c z : Nat) : min (min a c) z = min a (min c z) := by omega

-- A concentrated tier with no active regular mass forces the next
-- active demand to be bounded by the residual demand everywhere.
theorem missing_height (r beta b m H r' : Nat)
    (hr : r+b = m+r') (hb : r <= beta) (hh : H+beta <= m) :
    H+r' <= b := by omega

theorem trim_demand (r m b H Hg r' : Nat)
    (hr : r+b=m+r') (ht : H+r <= m+Hg) :
    r'-Hg <= b-H := by omega

-- Row budget truncation loses only positive under-budget deficit.
theorem clipped_deficit (k U : Int) :
    k+1-U <= max 0 (min 1 (k+1-U)) + max 0 (k-U) := by omega

theorem clipped_deficit_sum (xs : List Int) (k : Int) :
    (xs.map (fun u => k+1-u)).sum <=
      (xs.map (fun u => max 0 (min 1 (k+1-u)))).sum +
      (xs.map (fun u => max 0 (k-u))).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := clipped_deficit k x
    simp only [List.map_cons,List.sum_cons]
    omega

#print axioms active_budget
#print axioms active_tail
#print axioms min_remove
#print axioms min_remove_sum
#print axioms min_cap
#print axioms missing_height
#print axioms trim_demand
#print axioms clipped_deficit
#print axioms clipped_deficit_sum

end ChainRealEnergy15
