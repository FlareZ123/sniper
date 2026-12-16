import Lean

namespace Tri77

def col (i : Nat) : Nat := if i % 2 = 1 then 0 else if i % 4 = 0 then 1 else 2

def dist (i j : Nat) : Nat := max i j - min i j

theorem alternatingColors (i : Nat) (h : i < 29) (hu : col i = 0) :
    0 < i ∧ i + 1 < 29 ∧
      ((col (i - 1) = 1 ∧ col (i + 1) = 2) ∨
       (col (i - 1) = 2 ∧ col (i + 1) = 1)) := by
  have hodd : i % 2 = 1 := by
    by_cases hp : i % 2 = 1
    · exact hp
    · unfold col at hu
      simp only [hp, if_false] at hu
      split at hu <;> omega
  unfold col
  have hl : (i - 1) % 2 ≠ 1 := by omega
  have hr : (i + 1) % 2 ≠ 1 := by omega
  simp only [hl, hr, if_false]
  split <;> split <;> omega

def weight : Nat := ((List.range 29).filter (fun i => col i != 0)).length

theorem pathWeight : weight = 15 := by decide +kernel

theorem pathTriples (i j k : Nat) (hi : i < 29) (hj : j < 29) (hk : k < 29) :
    dist i j + dist j k + dist i k ≤ 56 := by
  unfold dist
  omega

theorem pathWitness : dist 0 1 + dist 1 28 + dist 0 28 = 56 := by decide +kernel

theorem sourceFails : 6 * (dist 0 1 + dist 1 28 + dist 0 28) > 23 * weight - 10 := by decide +kernel

theorem familyFails (w : Nat) (hw : 15 ≤ w) : 6 * (4*w-4) > 23*w-10 := by omega

-- Scalar bookkeeping for the proof's multi-component construction.
theorem portalsCount (w t c a z n : Nat)
    (hc : 1 ≤ c) (hw : 2*c ≤ w) (ha : a ≤ 2*(c-1)+t)
    (hz : z ≤ w-2*c) (hn : n ≤ w+a+z) : n ≤ 2*w+t-2 := by omega

theorem oneSaved (w t n : Nat) (ht : t ≤ 2) (h : n+1 ≤ 2*w+t-2) :
    n ≤ 2*w-1 := by omega

theorem twoSaved (w n : Nat) (h : n+2 ≤ 2*w+1) : n ≤ 2*w-1 := by omega

theorem treePerimeter (w n perimeter : Nat) (hw : 1 ≤ w)
    (hn : n ≤ 2*w-1) (hp : perimeter ≤ 2*(n-1)) : perimeter ≤ 4*w-4 := by omega

#print axioms alternatingColors
#print axioms pathWeight
#print axioms pathTriples
#print axioms pathWitness
#print axioms sourceFails
#print axioms familyFails
#print axioms portalsCount
#print axioms oneSaved
#print axioms twoSaved
#print axioms treePerimeter

end Tri77
