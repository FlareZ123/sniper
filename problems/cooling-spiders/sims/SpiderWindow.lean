import Lean

namespace SpiderWindow

def mixedCost (u v a b c : Int) : Int := u+v+min u v+a+b-2*c
def pureCost (u a c : Int) : Int := u+a-c

def transitionCost (x y X Y c : Int) : Int := 2*X+2*Y+min X Y-x-y-2*c

/-- The noncontiguous exchange needs no doubling hypothesis when the earlier
leg is long enough to carry the later smaller side purely. -/
theorem consolidate_length
    (u v a b X Y p q c A B : Int)
    (ha : 1 ≤ a) (hb : 1 ≤ b) (hv : b ≤ v)
    (hY : v < Y) (hq : 1 ≤ q) (hqc : q ≤ Y-v) (hmajor : Y ≤ X)
    (hc0 : 0 ≤ c) (hc1 : c ≤ 1)
    (hA : mixedCost u v a b c ≤ A) (hB : mixedCost X Y p q c ≤ B)
    (hsize : 2*Y-c ≤ A) :
    let r := min a (2*(Y-v)+q)
    0 ≤ r ∧ r ≤ a ∧
      (if r < a then mixedCost u Y (a-r) (b+q) c
       else pureCost Y (b+q) c) ≤ A ∧ pureCost X (p+r) c ≤ B := by
  dsimp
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
  simp [mixedCost, hminor] at hA hB
  by_cases h : a ≤ 2*(Y-v)+q
  · rw [Int.min_eq_left h]
    simp [pureCost]
    omega
  · have h' : 2*(Y-v)+q ≤ a := by omega
    have hl : 2*(Y-v)+q < a := by omega
    rw [Int.min_eq_right h']
    simp [hl, pureCost, mixedCost]
    omega

/-- Move a pure arm of length A past an immediately following mixed arm of
length B<=A, preserving both final capacities. In the first branch both
arms can become pure; otherwise the mixed arm precedes the pure one. -/
theorem long_pure_swap
    (A B x y u X Y c : Int)
    (hAB : B ≤ A) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hu : x < u) (hX : u < X) (hY : y < Y)
    (hc0 : 0 ≤ c) (hc1 : c ≤ 1)
    (hA : 2*u-x-c ≤ A) (hB : transitionCost u y X Y c ≤ B) :
    if 2*X-x-c ≤ A then 2*Y-y-c ≤ B
    else let Z := 2*X-(A+c)
         x < Z ∧ Z < X ∧ transitionCost x y Z Y c ≤ B ∧ 2*X-Z-c ≤ A := by
  have hm : 1 ≤ min X Y := by
    apply Int.le_min.mpr
    omega
  unfold transitionCost at hB
  by_cases h : 2*X-x-c ≤ A
  · simp [h]
    omega
  · simp [h, transitionCost]
    have hz : 2*X-(A+c) < X := by omega
    have hm' : min (2*X-(A+c)) Y ≤ min X Y := by
      by_cases hxy : X ≤ Y
      · rw [Int.min_eq_left hxy]
        have hle := Int.min_le_left (2*X-(A+c)) Y
        omega
      · rw [Int.min_eq_right (by omega : Y ≤ X)]
        exact Int.min_le_right _ _
    omega

/-- An active pure arm of length P cannot follow three future mixed markers
of lengths >P: the geometric inequalities force its input beyond reach. -/
theorem width_two (P L w2 w3 x X c : Int)
    (hPL : P < L) (h12 : L < 2*w2-c) (h23 : 2*w2 < w3)
    (hcap : w3 ≤ x) (hactive : x < X) : ¬ (2*X-x-c ≤ P) := by omega

end SpiderWindow

#print axioms SpiderWindow.consolidate_length
#print axioms SpiderWindow.long_pure_swap
#print axioms SpiderWindow.width_two
