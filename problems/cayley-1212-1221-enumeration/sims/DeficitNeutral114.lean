import Std

namespace DeficitNeutral114

/-- Root/component potential: a zero-free leaf merges at least two components. -/
theorem zero_free_budget (r c r' c' swallowed : Nat)
    (hr : r' + swallowed = r+1)
    (hc : c' <= c)
    (hz : swallowed = 0 -> c'+1 <= c) : r'+c' <= r+c := by
  by_cases h : swallowed = 0
  · have hh := hz h
    omega
  · omega

/-- One constrained endpoint guarantees no component birth. -/
theorem one_free_budget (r c r' c' swallowed : Nat)
    (hr : r'+swallowed = r+1) (hc : c' <= c) :
    r'+c' <= r+c+1 := by omega

theorem two_free_budget (r c r' c' swallowed : Nat)
    (hr : r'+swallowed = r+1) (hc : c' <= c+1) :
    r'+c' <= r+c+2 := by omega

/-- Total leaves plus surviving components are charged to free endpoints. -/
theorem leaf_charge (births one zleaf components D : Nat)
    (hmerge : zleaf+components <= births)
    (hfree : 2*births+one <= D) :
    births+one+zleaf+components <= D := by omega

/-- At most three times the budget exceptional insertions. -/
theorem exceptional_charge (D free drops merges leaves births : Nat)
    (hf : free<=D) (hd : drops<=leaves) (hm : merges<=births)
    (hl : leaves<=D) (hb : 2*births<=D) :
    free+drops+merges<=3*D := by omega

/-- Rising factorial before division by the degree factorial. -/
def rising (p : Nat) : Nat -> Nat
  | 0 => 1
  | m+1 => p * rising (p+1) m

/-- The up operator is the exact raising operator on rising factorials. -/
theorem up_raise (p m : Nat) : p * rising (p+1) m = rising p (m+1) := rfl

/-- Discrete difference underlying the sum/drop operator. -/
theorem rising_diff (p m : Nat) :
    rising (p+1) (m+1) = rising p (m+1) + (m+1)*rising (p+1) m := by
  induction m generalizing p with
  | zero => simp [rising]
  | succ m ih =>
    change (p+1)*rising (p+2) (m+1) =
      p*rising (p+1) (m+1) + (m+2)*rising (p+1) (m+1)
    rw [ih (p+1), Nat.mul_add]
    have he : (p+1)*((m+1)*rising (p+2) m) = (m+1)*rising (p+1) (m+1) := by
      change (p+1)*((m+1)*rising (p+2) m) = (m+1)*((p+1)*rising (p+2) m)
      rw [Nat.mul_left_comm]
    rw [he]
    have hh : m+2 = (m+1)+1 := by omega
    rw [hh]
    simp only [Nat.add_mul, Nat.one_mul]
    omega

/-- Sum of rising factorials at 1,...,p. -/
def dropSum (p m : Nat) : Nat :=
  match p with
  | 0 => 0
  | p+1 => dropSum p m + rising (p+1) m

/-- The drop operator is also degree-raising, with the factorial denominator. -/
theorem drop_raise (p m : Nat) : (m+1)*dropSum p m = rising p (m+1) := by
  induction p with
  | zero => simp [dropSum, rising]
  | succ p ih =>
    rw [dropSum, Nat.mul_add, ih, rising_diff]

#print axioms zero_free_budget
#print axioms one_free_budget
#print axioms two_free_budget
#print axioms leaf_charge
#print axioms exceptional_charge
#print axioms up_raise
#print axioms rising_diff
#print axioms drop_raise
end DeficitNeutral114
