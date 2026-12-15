import Std

namespace MarkDefect7

/-- The projective-dimension budget absorbs one additional group unless
both component resolutions attain their largest possible lengths. -/
theorem firstExcessTop (m t d p b : Nat)
    (hm : 1 ≤ m) (hmt : m + t = d + 2)
    (hp : p ≤ m - 1) (hb : b ≤ t) (h : d < p + b) :
    p = m - 1 ∧ b = t ∧ p + b = d + 1 := by
  omega

theorem strictOldSuffices (m t d p b : Nat)
    (hm : 1 ≤ m) (hmt : m + t = d + 2)
    (hp : p < m - 1) (hb : b ≤ t) : p + b ≤ d := by
  omega

theorem strictNewSuffices (m t d p b : Nat)
    (hm : 1 ≤ m) (hmt : m + t = d + 2)
    (hp : p ≤ m - 1) (hb : b < t) : p + b ≤ d := by
  omega

theorem originalBudget (m t d p b : Nat)
    (hm : 1 ≤ m) (hmt : m + t ≤ d + 1)
    (hp : p ≤ m - 1) (hb : b ≤ t) : p + b ≤ d := by
  omega

/-- The dual top shift is N-d-D = mk+u-n-1 in the graph degree. -/
theorem correctionShift (old u n j : Nat) (hj : j ≤ n) :
    (Int.ofNat (old + u) - Int.ofNat (j + 1) - Int.ofNat (n-j)) =
      Int.ofNat old + Int.ofNat u - Int.ofNat n - 1 := by
  simp only [Int.ofNat_eq_coe, Int.natCast_add, Int.natCast_sub hj]
  omega

theorem correctionVanishes (old u n : Nat) (hu : u ≤ n)
    (h : old ≤ n-u) :
    Int.ofNat old + Int.ofNat u - Int.ofNat n - 1 < 0 := by
  simp only [Int.ofNat_eq_coe]
  omega

/-- Ordered subsets of a finite path are represented by their bit masks. -/
def vertices (n mask : Nat) : List Nat :=
  (List.range n).filter (fun v => mask.testBit v)

def bad (vs : List Nat) : Bool :=
  (vs.zip vs.tail).any (fun uv => uv.2 > uv.1 + 1)

def pathBad (n j : Nat) : Nat :=
  ((List.range (2^n)).filter (fun s =>
    let vs := vertices n s
    vs.length == j && bad vs)).length

def markedBad (n j : Nat) (marks : List Nat) : Nat :=
  ((List.range (2^n)).filter (fun s =>
    let vs := vertices n s
    vs.length == j && marks.all (fun v => s.testBit v) && bad vs)).length

theorem p6Obstruction :
    pathBad 6 4 = 12 ∧ pathBad 5 4 = 3 ∧ pathBad 4 4 = 0 ∧
    markedBad 6 4 [0,1,3,4] = 1 ∧
    (Int.ofNat (pathBad 6 4) - 4 * Int.ofNat (pathBad 5 4)) = 0 := by
  decide

theorem p6CorrectionDegree : (3 : Int) + 4 - 6 - 1 = 0 := by decide

#print axioms firstExcessTop
#print axioms strictOldSuffices
#print axioms strictNewSuffices
#print axioms originalBudget
#print axioms correctionShift
#print axioms correctionVanishes
#print axioms p6Obstruction
#print axioms p6CorrectionDegree

end MarkDefect7
