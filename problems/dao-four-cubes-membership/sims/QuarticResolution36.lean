import Lean

namespace QuarticResolution36

-- All numbers are cover-scale losses (27 times the base square loss).
def cost (m e : Nat) : Int := 3 * (6 - 3 * (e : Int) - 2 * (m : Int))^2

def rootCost (m : Nat) : Nat := if m = 3 then 0 else 12

def deltaCost (m : Nat) : Nat := m * (m - 1) / 2

theorem root_exact (m : Nat) (hm : 2 ≤ m) (hM : m ≤ 4) :
    cost m 0 = (rootCost m : Int) := by
  have h : m = 2 ∨ m = 3 ∨ m = 4 := by omega
  rcases h with h | h | h <;> subst m <;> decide

theorem later_multiple (m e : Nat) (hm : 2 ≤ m) (hM : m ≤ 4)
    (he : 1 ≤ e) (hE : e ≤ 2) :
    cost m e ≤ (48 * deltaCost m : Nat) := by
  have h : m = 2 ∨ m = 3 ∨ m = 4 := by omega
  have k : e = 1 ∨ e = 2 := by omega
  rcases h with h | h | h <;> subst m <;>
    rcases k with k | k <;> subst e <;> decide

theorem smooth_costs : cost 1 1 = 3 ∧ cost 1 2 = 12 := by decide

theorem root_saving (m r : Nat) (hm : 2 ≤ m) (hM : m ≤ 4)
    (hr : 1 ≤ r) (hR : r ≤ m) :
    rootCost m + 15 * (m - r) + 21 ≤ 48 * deltaCost m := by
  have h : m = 2 ∨ m = 3 ∨ m = 4 := by omega
  rcases h with h | h | h <;> subst m <;> simp [rootCost, deltaCost] <;> omega

theorem smooth_budget (u v m r : Nat) (hu : u ≤ v) (hv : v + r ≤ m) :
    3*u + 12*v ≤ 15*(m-r) := by omega

theorem individual_bound (m r D Q u v T : Nat)
    (hm : 2 ≤ m) (hM : m ≤ 4) (hr : 1 ≤ r) (hR : r ≤ m)
    (hD : deltaCost m ≤ D) (hu : u ≤ v) (hv : v+r ≤ m)
    (hT : T ≤ 48 * (D - deltaCost m))
    (hQ : Q = rootCost m + T + 3*u + 12*v) :
    Q+21 ≤ 48*D := by
  have a := root_saving m r hm hM hr hR
  have b := smooth_budget u v m r hu hv
  omega

theorem individual_penalty (D r Q : Nat) (_hD : 1 ≤ D) (hr : 1 ≤ r)
    (hR : r ≤ D+1) (hQ : Q+21 ≤ 48*D) :
    Q+54 ≤ 54*(2*D+1-r)+27 := by omega

theorem quartic_budget (D Q n : Nat) (hD : D ≤ 6)
    (hQ : Q+21*n ≤ 48*D) (hzero : n=0 → Q=0) : Q ≤ 267 := by
  by_cases hn : n=0
  · have := hzero hn; omega
  · omega

theorem global_positive (q1 q2 q3 q4 t : Nat)
    (h1 : q1 ≤ 267) (h2 : q2 ≤ 267) (h3 : q3 ≤ 267)
    (h4 : q4 ≤ 267) (ht : t ≤ 504) : q1+q2+q3+q4+t < 1587 := by omega

theorem terminal_scalar : 27*102*8 + 4*351 + 54*8 > 2976*8 := by decide

#print axioms root_exact
#print axioms later_multiple
#print axioms smooth_costs
#print axioms root_saving
#print axioms smooth_budget
#print axioms individual_bound
#print axioms individual_penalty
#print axioms quartic_budget
#print axioms global_positive
#print axioms terminal_scalar

end QuarticResolution36
