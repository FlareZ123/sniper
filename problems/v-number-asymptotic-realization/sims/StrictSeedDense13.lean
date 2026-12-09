import Lean

/-! Arithmetic kernel for the near-complete color-class obstruction.
The graph deletion, degree counting, and final structural contradictions
are proved in the accompanying manuscript, not asserted here. -/
namespace StrictSeedDense13

-- The degree-excess budget forces equality in the even case.
theorem evenBoundary (r k s w : Nat) (hr : 0 < r) (hs : 0 < s)
    (hk : 4*r+1 <= k) (hbudget : (k-1)*s+w <= (4*r)*s) :
    k = 4*r+1 /\ w = 0 := by
  have hbase : 4*r <= k-1 := by omega
  have hmul := Nat.mul_le_mul_right s hbase
  have hw : w = 0 := by omega
  have heq : (k-1)*s = (4*r)*s := by omega
  have hcancel := Nat.eq_of_mul_eq_mul_right hs heq
  omega

-- A smaller-than-half odd weight cannot fit the budget.
theorem oddSmallImpossible (r k s : Nat) (hr : 0 < r) (_hs : 0 < s)
    (hk : 4*r+1 <= k) :
    (4*r)*s+2*r < (k-1)*(s+1) := by
  have h : 4*r <= k-1 := by omega
  have hm := Nat.mul_le_mul_right (s+1) h
  rw [Nat.mul_add, Nat.mul_one] at hm
  omega

-- Derive the number of equality-weight groups in the odd case.
theorem oddLowCount (r k s l : Nat) (_hr : 0 < r) (_hs : 0 < s)
    (hk : 4*r+1 <= k) (hbudget : k*(s+1) <= (4*r)*s+2*r+l) :
    2*r+s+1 <= l := by
  have hm := Nat.mul_le_mul_right (s+1) hk
  rw [Nat.add_mul, Nat.one_mul, Nat.mul_add, Nat.mul_one] at hm
  omega

-- Exhaustive arithmetic classification of the exceptional odd parameters.
theorem oddExceptions (r s l : Nat) (hr : 0 < r) (hs : 0 < s)
    (hlo : 2*r+s+1 <= l) (hhi : l*s <= 4*s+2) :
    (r=1 /\ s=1 /\ 4<=l /\ l<=6) \/
    (r=1 /\ s=2 /\ l=5) \/
    (r=2 /\ s=1 /\ l=6) := by
  by_cases h1 : s=1
  · subst s
    simp at hhi
    omega
  by_cases h2 : s=2
  · subst s
    omega
  have h3 : 3 <= s := by omega
  have h5 : 5 <= l := by omega
  have hm := Nat.mul_le_mul_right s h5
  omega

-- The boundary-neighbor incidence contradiction (R=1 or the even exception).
theorem neighborBudget (r k d : Nat) (hr : 0 < r) (hd : 3 <= d)
    (hk : 4*r <= k) : r*d < k*(d-2) := by
  have hde : d = (d-2)+2 := by omega
  have h1 : 1 <= d-2 := by omega
  have h2 := Nat.mul_le_mul_right r h1
  have h3 : r <= r*(d-2) := by
    simpa [Nat.mul_comm] using h2
  have h4 := Nat.mul_le_mul_right (d-2) hk
  rw [Nat.mul_assoc] at h4
  have h5 : r*d = r*(d-2)+2*r := by
    calc
      r*d = r*((d-2)+2) := congrArg (fun x => r*x) hde
      _ = r*(d-2)+2*r := by rw [Nat.mul_add, Nat.mul_comm r 2]
  omega

#print axioms evenBoundary
#print axioms oddSmallImpossible
#print axioms oddLowCount
#print axioms oddExceptions
#print axioms neighborBudget
end StrictSeedDense13
