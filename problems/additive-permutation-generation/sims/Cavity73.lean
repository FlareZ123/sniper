import Std

namespace Cavity73

theorem two_cycle_factor (a b s : Rat)
    (ha : a + s*a*b*b = 1) (hb : b + s*b*a*a = 1) :
    (a-b)*(1-s*a*b) = 0 := by
  grind

theorem two_cycle_sum (a b s : Rat)
    (ha : a + s*a*b*b = 1) (hs : s*a*b = 1) :
    a+b=1 := by
  grind

theorem prefix_counts (d : Nat) : 2 * (List.range d).sum = d*(d-1) := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [List.range_succ, List.sum_append]
    simp only [List.sum_cons, List.sum_nil, Nat.add_zero]
    cases d with
    | zero => simp
    | succ d =>
      simp only [Nat.succ_sub_one] at *
      grind

theorem overcount (j : Nat) (hj : 0 < j) : 1 + (j-1)=j := by omega

theorem extensive_cancel (k n t p : Rat) (h : p=1-t) :
    (k-1)*n*t*p - k*n*t + (1+(k-1)*t)*n*t = 0 := by
  grind

#print axioms two_cycle_factor
#print axioms two_cycle_sum
#print axioms prefix_counts
#print axioms overcount
#print axioms extensive_cancel

end Cavity73
