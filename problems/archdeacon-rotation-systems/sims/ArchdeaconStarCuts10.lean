import Std

namespace ArchdeaconStarCuts10

-- Six bits, in lexicographic unordered-edge order 01,02,03,12,13,23.
def edge (g i j : Nat) : Int :=
  if i == j then 0 else
    let a := min i j
    let b := max i j
    let k := if a == 0 then b-1 else if a == 1 then b+1 else 5
    if g.testBit k then 1 else 0

def neq (a b : Int) : Int := if a == b then 0 else 1

def sep (f : Nat) (a b c d : Int) : Int :=
  neq (if f.testBit (2*a+b).toNat then 1 else 0)
      (if f.testBit (2*c+d).toNat then 1 else 0)

-- Four times the residual, at one ordered labeling of the motif.
def residual (g a b c d : Nat) : Int :=
  let x := edge g a b
  let y := edge g a c
  let z := edge g a d
  let u := edge g b c
  let v := edge g b d
  let w := edge g c d
  let odd := (x+y+u)%2
  let path := x*y*(1-u)
  let cost2 := 2+2*neq v w-neq z v-neq z w
  let sign := 1-2*w
  52*odd+44*x-190*path*cost2+68*x*neq y z*sign
    -100*(1-x)*sep 2 y u z v*sign
    -4*(1-x)*sep 7 y u z v*sign
    -121*x*sep 1 y u z v*sign
    -15*x*sep 7 y u z v*sign
    -144*x*y*z-400*x*y*u*z*v+480*x*y*u*z+48*x*y-80*x*y*u

def total (g : Nat) : Int :=
  ((List.range 4).flatMap fun a =>
   (List.range 4).flatMap fun b =>
   (List.range 4).flatMap fun c =>
   (List.range 4).filterMap fun d =>
     if a != b && a != c && a != d && b != c && b != d && c != d
     then some (residual g a b c d) else none).sum

-- Triangle plus isolated vertex has exactly 3 edges and degree multiset 0,2,2,2.
def triIso (g : Nat) : Bool :=
  let ds := (List.range 4).map fun i => ((List.range 4).map fun j => edge g i j).sum
  ds.count 0 == 1 && ds.count 2 == 3

-- The exact identity, not merely nonnegative residual, on all 64 labeled motifs.
theorem motifIdentity : (List.range 64).all (fun g =>
    total g == (if triIso g then 768 else 0)) = true := by decide +kernel

theorem motifNonnegative : (List.range 64).all (fun g => 0 <= total g) = true := by decide +kernel

theorem lightWeight : 89*38 < 87*39 := by decide

theorem improvedWeight : 87*14 < 33*38 := by decide

theorem squareIdentity (a b c : Int) :
    (3*(a+b)-10*c)^2 + 9*(a-b)^2 =
      18*a^2 + 18*b^2 + 100*c^2 - 60*a*c - 60*b*c := by
  grind

#print axioms motifIdentity
#print axioms motifNonnegative
#print axioms lightWeight
#print axioms improvedWeight
#print axioms squareIdentity

end ArchdeaconStarCuts10
