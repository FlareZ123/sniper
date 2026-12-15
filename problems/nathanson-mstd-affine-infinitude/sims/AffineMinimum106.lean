import Std

namespace AffineMinimum106
def sums (a b : List Int) : List Int :=
  (a.flatMap (fun x => b.map (fun y => x+y))).eraseDups
def diffs (a b : List Int) : List Int :=
  (a.flatMap (fun x => b.map (fun y => x-y))).eraseDups
def planar (l b r : List Int) : List (Int × Int) :=
  l.map (fun x => (x,0)) ++ b.map (fun x => (x,1)) ++ r.map (fun x => (x,2))
def pc (a : List (Int × Int)) (sign : Int) : Nat :=
  ((a.flatMap (fun x => a.map (fun y => (x.1+sign*y.1,x.2+sign*y.2)))).eraseDups).length

theorem witness11 : let a := planar [0,2,4] [0,1,2,6,7] [3,5,7]
    a.length = 11 ∧ pc a 1 = 48 ∧ pc a (-1) = 47 := by decide
theorem witness12 : let a := planar [0,3,6] [0,1,4,5,9,10] [4,7,10]
    a.length = 12 ∧ pc a 1 = 58 ∧ pc a (-1) = 57 := by decide
theorem witness13 : let a := planar [0,2,3,5] [0,1,2,7,8] [3,5,6,8]
    a.length = 13 ∧ pc a 1 = 62 ∧ pc a (-1) = 61 := by decide

def H : List Int := [0,2,3,4,7,11,12,14]
def fringe (l r : List Int) : Int :=
  (sums l l).length + (sums l H).length + (sums H r).length + (sums r r).length
    - 2 * Int.ofNat (((diffs H l) ++ (diffs r H)).eraseDups.length)
    - 2 * Int.ofNat (diffs r l).length

theorem baseCounts : (sums H H).length = 26 ∧ (diffs H H).length = 25 := by decide
theorem fringeCounts :
    fringe [0,2,3] [11,12,14] = 0 ∧
    fringe [11,12,14] [0,2,3,4] = 0 ∧
    fringe [0,2,3,7] [7,11,12,14] = 0 ∧
    fringe [7,11,12,14] [0,2,3,4,7] = 1 ∧
    fringe [0,2,3,7,11] [3,7,11,12,14] = 0 ∧
    fringe [3,7,11,12,14] [0,2,3,4,7,11] = 1 ∧
    fringe [0,2,3,7,11,12] [2,3,7,11,12,14] = 0 ∧
    fringe [2,3,7,11,12,14] [0,2,3,4,7,11,12] = 1 := by decide

theorem nice9 (d e s : Int) (h1 : e ≥ 74 - 3*d) (h2 : e ≥ 114 - 6*d)
    (h3 : s ≥ 2*d + 2) (h4 : e ≤ 2*(45-s)) : False := by omega
theorem nice10 (d e s : Int) (h1 : e ≥ 92 - 3*d) (h2 : e ≥ 141 - 6*d)
    (h3 : s ≥ 2*d + 2) (h4 : e ≤ 2*(55-s)) : False := by omega
end AffineMinimum106
#print axioms AffineMinimum106.witness11
#print axioms AffineMinimum106.witness12
#print axioms AffineMinimum106.witness13
#print axioms AffineMinimum106.baseCounts
#print axioms AffineMinimum106.fringeCounts
#print axioms AffineMinimum106.nice9
#print axioms AffineMinimum106.nice10
