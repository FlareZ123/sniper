import Lean

namespace SpiderLogMixed

def mixedCost (u v a b c : Int) : Int := u + v + min u v + a + b - 2*c
def pureCost (u a c : Int) : Int := u + a - c

/-- Integer inequality underlying the noncontiguous two-arm exchange.
The mixed arm A has maxima u,v and counts a,b. The later mixed arm B
has maxima X,Y and counts p,q, with X the major side. Move q right events
from B to A and r left events from A to B. The returned costs bound the
actual new maxima, even when there are intervening arms. -/
theorem consolidate
    (u v a b X Y p q c : Int)
    (ha : 1 ≤ a) (hb : 1 ≤ b) (_hu : a ≤ u) (hv : b ≤ v)
    (_hX : u < X) (hY : v < Y) (_hp : 1 ≤ p) (hq : 1 ≤ q)
    (_hpc : p ≤ X-u) (hqc : q ≤ Y-v) (hmajor : Y ≤ X)
    (hc0 : 0 ≤ c) (hc1 : c ≤ 1) (hdouble : Y ≤ 2*min u v) :
    let r := min a (2*(Y-v)+q)
    0 ≤ r ∧ r ≤ a ∧
      (if r < a then mixedCost u Y (a-r) (b+q) c
       else pureCost Y (b+q) c) ≤ mixedCost u v a b c ∧
      pureCost X (p+r) c ≤ mixedCost X Y p q c := by
  dsimp
  have hwU : min u v ≤ u := Int.min_le_left _ _
  have hwV : min u v ≤ v := Int.min_le_right _ _
  have hminor : min X Y = Y := Int.min_eq_right hmajor
  have hmin : min u Y ≤ min u v + (Y-v) := by
    by_cases h : u ≤ v
    · rw [Int.min_eq_left h]
      have h' : u ≤ Y := by omega
      rw [Int.min_eq_left h']
      omega
    · rw [Int.min_eq_right (by omega : v ≤ u)]
      have h' : min u Y ≤ Y := Int.min_le_right _ _
      omega
  by_cases h : a ≤ 2*(Y-v)+q
  · rw [Int.min_eq_left h]
    simp [pureCost, mixedCost, hminor]
    omega
  · have h' : 2*(Y-v)+q ≤ a := by omega
    have hl : 2*(Y-v)+q < a := by omega
    rw [Int.min_eq_right h']
    simp [hl, pureCost, mixedCost, hminor]
    omega

/-- If two ordinary mixed arms cannot be consolidated, their smaller covered
counts must grow strictly faster than doubling. This recurrence yields
2^r-1 as a lower bound after r mixed arms. -/
theorem double_step (w z p : Nat) (hw : p-1 ≤ w) (hz : 2*w < z) (hp : 1 ≤ p) :
    2*p-1 ≤ z := by omega

/-- Lowering a side output by d compensates for any input loss at most d. -/
theorem shift_pure (x X x' d c : Int) (hd : 0 ≤ d)
    (hx : x-d ≤ x') : 2*(X-d)-x'-c ≤ 2*X-x-c := by omega

theorem shift_mixed (x y X Y x' d c : Int) (hd : 0 ≤ d)
    (hx : x-d ≤ x') :
    2*(X-d)+2*Y+min (X-d) Y-x'-y-2*c ≤
    2*X+2*Y+min X Y-x-y-2*c := by
  have hm : min (X-d) Y ≤ min X Y := by
    by_cases h : X ≤ Y
    · rw [Int.min_eq_left h]
      have hh := Int.min_le_left (X-d) Y
      omega
    · rw [Int.min_eq_right (by omega : Y ≤ X)]
      exact Int.min_le_right _ _
  omega

end SpiderLogMixed

#print axioms SpiderLogMixed.consolidate
#print axioms SpiderLogMixed.double_step
#print axioms SpiderLogMixed.shift_pure
#print axioms SpiderLogMixed.shift_mixed
