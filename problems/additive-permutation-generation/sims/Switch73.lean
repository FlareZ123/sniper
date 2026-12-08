import Std.Tactic

-- Arithmetic certificates for connected augmentation counting.
namespace Switch73

-- A traversal starts with two free and one forced old variable; each
-- two-new step adds one of each, each one-new step adds one forced.
theorem traversal_balance (free forced two one : Nat)
    (hf : free = 2 + two) (hp : forced = 1 + two + one) :
    free + one = forced + 1 := by omega

theorem traversal_tree_bound (l free forced : Nat)
    (hl : free + forced = l) (hb : free <= forced + 1) :
    free <= (l + 1) / 2 := by omega

theorem traversal_cycle_bound (l free forced one : Nat)
    (hl : free + forced = l) (hb : free + one = forced + 1)
    (hc : 1 <= one) : free <= l / 2 := by omega

theorem tree_deficit_exponent (a h free : Nat)
    (ha : 1 <= a) (hh : h < a) (hf : free <= (a + h + 1) / 2) :
    free <= a := by omega

theorem cycle_exponent (a h free : Nat)
    (hf : free <= (a + h) / 2) :
    2 * free <= a + h := by omega

theorem exact_integer_loss (a h free : Nat)
    (ha : 1 <= a) (hh : h < 3 * a)
    (hf : if h < a then free <= (a + h + 1) / 2 else free <= (a + h) / 2) :
    free + 1 <= 2 * a := by
  split at hf <;> omega

-- Integer exponent loss in the ratio z^a n^(a+free) at z=u^3/n^3.
theorem doubled_loss (a h free loss : Nat)
    (ha : 1 <= a) (hh : h + loss <= 3 * a) (he : loss <= 2 * a)
    (hf : if h < a then free <= (a + h + 1) / 2 else free <= (a + h) / 2) :
    2 * free + loss <= 4 * a := by
  split at hf <;> omega

-- Removing h matched triples from l old triples leaves a in each part.
theorem remainder_count (l h a x y z : Nat)
    (hl : l = h + a) (hx : x + h = l) (hy : y + h = l) (hz : z + h = l) :
    x = a ∧ y = a ∧ z = a := by omega

-- One-hole sum and uniqueness for integer labels.
theorem one_hole_sum (sOld sNew x y z : Int)
    (ho : sOld = 0) (hn : sNew = 0) (hs : sOld = sNew + x + y + z) :
    x + y + z = 0 := by omega
theorem unique_coordinate (a b c d : Int)
    (hc : a + b + c = 0) (hd : a + b + d = 0) : c = d := by omega

-- Connected incidence graph has at least one cycle once h>=a:
-- 3h incidence edges and (a+h)+h vertices; arithmetic of the criterion.
theorem incidence_cycle_count (a h : Nat) (hh : a <= h) :
    a + h + h <= 3 * h := by omega

-- If the sum of component shortfalls is positive then at least one
-- shortfall is positive; finite induction form used for the component argument.
theorem shortfall_sum (xs : List (Int × Int))
    (h : ∀ p ∈ xs, p.1 >= p.2) :
    (xs.map Prod.fst).sum >= (xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    have hp := h p (by simp)
    have ht : ∀ q ∈ xs, q.1 >= q.2 := by
      intro q hq
      exact h q (by simp [hq])
    have hi := ih ht
    simp only [List.map_cons, List.sum_cons]
    omega

#print axioms traversal_balance
#print axioms traversal_tree_bound
#print axioms traversal_cycle_bound
#print axioms tree_deficit_exponent
#print axioms cycle_exponent
#print axioms exact_integer_loss
#print axioms doubled_loss
#print axioms remainder_count
#print axioms one_hole_sum
#print axioms unique_coordinate
#print axioms incidence_cycle_count
#print axioms shortfall_sum
end Switch73
