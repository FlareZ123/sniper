import Lean

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

namespace NineDirection37

def ell (t x y : Nat) : Nat :=
  if t = 37 then y else (x + t * y) % 37

def prof (t a c x y : Nat) : Nat :=
  (a * (ell t x y)^6 + c) % 37

def w (x y : Nat) : Nat :=
  prof 37 8 18 x y +
  prof 0 34 18 x y +
  prof 1 4 18 x y +
  prof 2 34 18 x y +
  prof 3 33 18 x y +
  prof 4 4 18 x y +
  prof 5 4 18 x y +
  prof 13 5 0 x y +
  prof 23 30 18 x y

def pointIndices : List Nat := List.range (37 * 37)

def sFromFormula : List Nat :=
  pointIndices.filter (fun k => w (k / 37) (k % 37) == 181)

def twoLevel : Bool :=
  pointIndices.all (fun k =>
    let x := k / 37
    let y := k % 37
    w x y == 144 || w x y == 181)

theorem two_level_exact : twoLevel = true := by decide

theorem cardinality_exact : sFromFormula.length = 666 := by decide

#print axioms two_level_exact
#print axioms cardinality_exact

end NineDirection37
