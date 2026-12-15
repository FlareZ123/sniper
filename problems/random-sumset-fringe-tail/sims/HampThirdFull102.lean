import Std
set_option warningAsError true

/-- The non-full two-or-more rank-drop bound is below the third maximum. -/
theorem lowerRank (r L b : Nat) (_hr : 5 ≤ r)
    (hL : L ≤ r*r-r) (hb : b ≤ 2*r+2) : L+b < r*r+r+3 := by
  have hs : r ≤ r*r := Nat.le_mul_self r
  omega

/-- For q=r+1, the high increment cases start at b=2*r. -/
theorem smallIncrement (r L b : Nat)
    (hL : L ≤ r*r-r+3) (hb : b < 2*r) : L+b < r*r+r+3 := by
  have hs : r ≤ r*r := Nat.le_mul_self r
  omega

/-- The equality at increment 2*r requires a third-maximal suffix. -/
theorem thirdEquality (r L : Nat) (hL : L ≤ r*r-r+3)
    (h : r*r+r+3 ≤ L+2*r) : L = r*r-r+3 := by
  have hs : r ≤ r*r := Nat.le_mul_self r
  omega

/-- The exceptional overlap estimate is strictly below the third maximum. -/
theorem overlapDeficit (q L : Nat) (hq : 7 ≤ q)
    (h : L+3*q ≤ q*q+16) : L+q < q*q+3 := by omega

/-- If the chosen-output groups are nontrivial, the AP case also falls short. -/
theorem apDeficit (q L : Nat) (h : L+q ≤ q*q+1) : L+q < q*q+3 := by omega

/-- The lower bound on differences for larger-cardinality sets exceeds the two bins. -/
theorem largerBin (q : Nat) (hq : 5 ≤ q) : 5*q < q*q+7 := by
  obtain ⟨t, rfl⟩ : ∃ t : Nat, q = t+5 := ⟨q-5, by omega⟩
  simp [Nat.add_mul, Nat.mul_add]
  omega

def positiveDifferences (a : List Nat) : List Nat :=
  ((a.flatMap fun x => a.filterMap fun y => if y < x then some (x-y) else none)).eraseDups

def literalLoss (a : List Nat) : Nat :=
  a.length * (a.length-1) / 2 - (positiveDifferences a).length

theorem rankSixWitness : literalLoss [0,90000,99000,99900,99990,99999,100001,100010,100100,101000,110000,200000,1100000,1100011] = 33 := by decide

#print axioms lowerRank
#print axioms smallIncrement
#print axioms thirdEquality
#print axioms overlapDeficit
#print axioms apDeficit
#print axioms largerBin
#print axioms rankSixWitness
