import Std.Tactic

namespace RotationGate101

def edgeCode (a b : Nat) : Nat := 10 * min a b + max a b

def edges (xs : List Nat) : List Nat :=
  (xs.zip (xs.drop 1 ++ xs.take 1)).map fun (a,b) => edgeCode a b

def common : List Nat := [1,34,67]
def red : List Nat := [0,1,2,3,4,5,6,7]
def blue : List Nat := [0,1,6,7,5,3,4,2]

def rotateBeforeLast (xs : List Nat) : List Nat := (xs.take 7).reverse ++ xs.drop 7

def sameSet (xs ys : List Nat) : Bool :=
  xs.all (fun a => ys.contains a) && ys.all (fun a => xs.contains a)

def doubledClosing (xs : List Nat) : Bool :=
  (edges blue).contains (edgeCode (xs.headD 8) (xs.getLastD 8))

-- If the original artificial group is 07, orient the real core from either
-- endpoint. Rotation through its last site changes the artificial group to a
-- doubled group. The ordinary red site group set is unchanged.
theorem oppositeF07 :
    rotateBeforeLast red = [6,5,4,3,2,1,0,7] ∧
    rotateBeforeLast red.reverse = [1,2,3,4,5,6,7,0] ∧
    doubledClosing (rotateBeforeLast red) = true ∧
    doubledClosing (rotateBeforeLast red.reverse) = true ∧
    sameSet (edges (rotateBeforeLast red)) (edges red) = true ∧
    sameSet (edges (rotateBeforeLast red.reverse)) (edges red) = true := by decide

-- Graph input: when the opposite-site target is absent, the reachable
-- endpoint set has neighbors in its tail and at most two sites.
theorem twoSiteGap (alpha delta k gap : Nat)
    (hcut : delta+k+1 <= alpha+4) (hpath : alpha <= gap+1) :
    delta+k <= gap+4 := by omega

theorem uniformGap (delta k gap alpha : Nat)
    (hpath : alpha <= gap+1)
    (hrot : delta+k <= gap+4 ∨ delta+k+1 <= alpha+4) :
    delta+k <= gap+4 := by omega

-- Work with signed weights, since the artificial group need not be positive.
theorem oppositeRotationWeight (alpha beta gap w : Int)
    (hweight : alpha+beta = w+gap) (hrot : w = alpha+1) :
    beta = gap+1 := by omega

theorem lowGapTwoSites (alpha delta k gap : Nat)
    (hpath : alpha <= gap+1) (hlow : gap+3 <= delta+k)
    (hcut : delta+k+1 <= alpha+2) : False := by omega

theorem lowGapDoubledWeight (alpha beta gap w : Int)
    (ha : w=alpha+1) (hb : w=beta+1)
    (hweight : alpha+beta=w+gap) :
    alpha=gap+1 ∧ beta=gap+1 ∧ w=gap+2 := by omega

-- Non-Hamilton equality-cycle gate: if shared interiors do not create an
-- excluded adjacent-common-group pattern, an equality intersection is >=9.
theorem nonHamiltonGate (sites overlap : Nat)
    (hs : sites < 8) (hmin : 8 <= sites+overlap)
    (hpattern : sites+overlap=8 → overlap=0) :
    9 <= sites+overlap := by omega

#print axioms oppositeF07
#print axioms twoSiteGap
#print axioms uniformGap
#print axioms oppositeRotationWeight
#print axioms lowGapTwoSites
#print axioms lowGapDoubledWeight
#print axioms nonHamiltonGate

end RotationGate101
