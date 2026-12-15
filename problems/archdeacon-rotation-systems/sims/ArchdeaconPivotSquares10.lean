import Std

namespace ArchdeaconPivotSquares10

def edge (g i j : Nat) : Int :=
  if i == j then 0 else
    let a := min i j
    let b := max i j
    let k := if a == 0 then b-1 else if a == 1 then b+1 else 5
    if g.testBit k then 1 else 0

def neq (a b : Int) : Int := if a == b then 0 else 1

-- The integer local residual for the exchangeable four-slot identity.
def residual (g a b c d : Nat) : Int :=
  let x := edge g a b
  let y := edge g a c
  let z := edge g a d
  let u := edge g b c
  let v := edge g b d
  let w := edge g c d
  let cost2 := 2+2*neq v w-neq z v-neq z w
  let sy := 1-2*y
  let sz := 1-2*z
  let su := 1-2*u
  let sv := 1-2*v
  2*x-4*x*y*(1-u)*cost2
    -(1-x)*sy*(1-su)*sz*(1-sv)
    -x*(sy*su*sz*sv+su*sv)

def total (g : Nat) : Int :=
  ((List.range 4).flatMap fun a =>
   (List.range 4).flatMap fun b =>
   (List.range 4).flatMap fun c =>
   (List.range 4).filterMap fun d =>
     if a != b && a != c && a != d && b != c && b != d && c != d
     then some (residual g a b c d) else none).sum

theorem motifIdentity : (List.range 64).all (fun g => total g == 0) = true := by decide +kernel

theorem starCoefficient : (3:Nat)*2+3=9 := by decide

theorem lightWeight : 183*4 < 9*83 := by decide

theorem sparseThreshold : (100:Nat)-2-15=83 := by decide

theorem improvedWeight : 9*38 < 87*4 := by decide

theorem finiteEdgeSquare (g N : Int) :
    2*g^2+8*N+8*g+8=2*(g+2)^2+8*N := by grind

#print axioms finiteEdgeSquare
#print axioms motifIdentity
#print axioms starCoefficient
#print axioms lightWeight
#print axioms sparseThreshold
#print axioms improvedWeight

end ArchdeaconPivotSquares10
