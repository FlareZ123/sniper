import Std
set_option maxHeartbeats 0
namespace OreSevenCuts4
def avail (d k : Nat) : Nat := 12 - (d-k)*(7-d)
theorem singleBoundary (d : Fin 5) (hd : 1 <= d.val) : 3 <= avail d.val 1 := by
  have h : ∀ d : Fin 5, 1 <= d.val → 3 <= avail d.val 1 := by decide
  exact h d hd
theorem lowBoundary (d : Fin 4) (hd : 1 <= d.val) : 4 <= avail d.val 1 := by
  have h : ∀ d : Fin 4, 1 <= d.val → 4 <= avail d.val 1 := by decide
  exact h d hd
theorem doubleLowBoundary (d : Fin 4) (hd : 2 <= d.val) : 8 <= avail d.val 2 := by
  have h : ∀ d : Fin 4, 2 <= d.val → 8 <= avail d.val 2 := by decide
  exact h d hd
theorem twoCutHall (n k : Nat) (hn : n <= 6) (hk : k <= 3) : n <= 10-k := by omega
theorem twoCutIntersection (n k : Nat) (hn : n <= 3) (hk : k <= 6) : n <= 10-k := by omega
theorem threeCutHall (n k : Nat) (hn : n <= 6) (hk : k <= 2) : n <= 9-k := by omega
theorem threeCutMulti (n k : Nat) (hn : 2*n <= 6) (hk : k <= 6) : n <= 9-k := by omega
theorem lowChoice (a b : Nat) (ha : 4 <= a) (hb : b <= 2) : 2 <= a-b := by omega
theorem repeatedChoice (a b : Nat) (ha : 8 <= a) (hb : b <= 2) : 6 <= a-b := by omega
theorem doubleTwo (a b : Nat) (ha : 4 <= a) (hb : b <= 1) : 3 <= a-b := by omega
theorem twoDegreeSum (a b : Nat) (h : a+b <= 7) : a <= 3 ∨ b <= 3 := by omega
theorem badPatternBound (a b c : Fin 3)
    (hab : ¬ (a.val = 2 ∧ b.val = 2))
    (hac : ¬ (a.val = 2 ∧ c.val = 2))
    (hbc : ¬ (b.val = 2 ∧ c.val = 2)) : a.val*b.val*c.val <= 2 := by
  have h : ∀ a b c : Fin 3,
    ¬ (a.val = 2 ∧ b.val = 2) → ¬ (a.val = 2 ∧ c.val = 2) →
    ¬ (b.val = 2 ∧ c.val = 2) → a.val*b.val*c.val <= 2 := by decide
  exact h a b c hab hac hbc
theorem compatiblePatternCount (a b : Nat) (ha : a <= 2) (hb : b <= 2) : 0 < 8-(a+b) := by omega
end OreSevenCuts4
#print axioms OreSevenCuts4.singleBoundary
#print axioms OreSevenCuts4.lowBoundary
#print axioms OreSevenCuts4.doubleLowBoundary
#print axioms OreSevenCuts4.twoCutHall
#print axioms OreSevenCuts4.twoCutIntersection
#print axioms OreSevenCuts4.threeCutHall
#print axioms OreSevenCuts4.threeCutMulti
#print axioms OreSevenCuts4.lowChoice
#print axioms OreSevenCuts4.repeatedChoice
#print axioms OreSevenCuts4.doubleTwo
#print axioms OreSevenCuts4.twoDegreeSum
#print axioms OreSevenCuts4.badPatternBound
#print axioms OreSevenCuts4.compatiblePatternCount
