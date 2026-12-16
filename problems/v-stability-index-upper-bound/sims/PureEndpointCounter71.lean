import Std

/-! Literal finite direct-capacity certificate for the eight-variable endpoint.
The row-bound and monomial interpretation are given in the manuscript. -/
namespace PureEndpointCounter71
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def d : Nat := 46
def u : List Nat := [2,14,22,0,0,0,1,7]
def v : List Nat := [0,0,0,2,6,32,5,1]
def a : List Nat := [91,615,991,101,275,1407,252,344]
def e (i : Nat) : List Nat := (List.range 8).map (fun j => if i = j then 1 else 0)
def plus (x y : List Nat) : List Nat := List.zipWith Nat.add x y
def minus (x y : List Nat) : List Nat := List.zipWith Nat.sub x y
def pureGen (i : Nat) : List Nat := (e i).map (d * ·)
def mixed (s t : Nat) : List Nat := List.zipWith (fun x y => s*x+t*y) u v

def fits (x y : List Nat) : Bool := (List.zipWith (fun b c => decide (b <= c)) x y).all id

def capAt (x : List Nat) (s t : Nat) : Nat :=
  let z := mixed s t
  if fits z x then s+t+((minus x z).map (· / d)).sum else 0

def boundedCap (x : List Nat) : Nat :=
  (List.range 45).foldl (fun best s =>
    (List.range 45).foldl (fun b t => max b (capAt x s t)) best) 0

def obs : List (List Nat × Nat) :=
  [(pureGen 0,1),(pureGen 1,1),(pureGen 2,1),
   (pureGen 3,5),(pureGen 4,5),(pureGen 5,5),
   (pureGen 6,5),(pureGen 7,1),(u,0),(v,4)]

theorem degrees : u.sum = d ∧ v.sum = d ∧ a.sum - d*87 + 1 = 75 := by native_decide
theorem capacity_a : boundedCap a = 86 := by native_decide
theorem capacity_aug0 : boundedCap (plus a (e 0)) = 87 := by native_decide
theorem capacity_aug1 : boundedCap (plus a (e 1)) = 87 := by native_decide
theorem capacity_aug2 : boundedCap (plus a (e 2)) = 87 := by native_decide
theorem capacity_aug3 : boundedCap (plus a (e 3)) = 87 := by native_decide
theorem capacity_aug4 : boundedCap (plus a (e 4)) = 87 := by native_decide
theorem capacity_aug5 : boundedCap (plus a (e 5)) = 87 := by native_decide
theorem capacity_aug6 : boundedCap (plus a (e 6)) = 87 := by native_decide
theorem capacity_aug7 : boundedCap (plus a (e 7)) = 87 := by native_decide
theorem pure0 : boundedCap (plus (minus a (pureGen 0)) (e 1)) = 85 := by native_decide
theorem pure1 : boundedCap (plus (minus a (pureGen 1)) (e 1)) = 85 := by native_decide
theorem pure2 : boundedCap (plus (minus a (pureGen 2)) (e 1)) = 85 := by native_decide
theorem pure3 : boundedCap (plus (minus a (pureGen 3)) (e 5)) = 85 := by native_decide
theorem pure4 : boundedCap (plus (minus a (pureGen 4)) (e 5)) = 85 := by native_decide
theorem pure5 : boundedCap (plus (minus a (pureGen 5)) (e 5)) = 85 := by native_decide
theorem pure6 : boundedCap (plus (minus a (pureGen 6)) (e 5)) = 85 := by native_decide
theorem pure7 : boundedCap (plus (minus a (pureGen 7)) (e 1)) = 85 := by native_decide
theorem mixedU : boundedCap (plus (minus a u) (e 0)) = 85 := by native_decide
theorem mixedV : boundedCap (plus (minus a v) (e 4)) = 85 := by native_decide
def zeroResidue (s t : Nat) : Bool := ((mixed s t).map (· % d)).all (· == 0)
theorem period_box : (List.range 46).all (fun s => (List.range 46).all (fun t =>
    zeroResidue s t == ((s == 0 && t == 0) || (s == 23 && t == 23)))) = true := by native_decide
#print axioms degrees
#print axioms capacity_a
#print axioms capacity_aug0
#print axioms capacity_aug1
#print axioms capacity_aug2
#print axioms capacity_aug3
#print axioms capacity_aug4
#print axioms capacity_aug5
#print axioms capacity_aug6
#print axioms capacity_aug7
#print axioms pure0
#print axioms pure1
#print axioms pure2
#print axioms pure3
#print axioms pure4
#print axioms pure5
#print axioms pure6
#print axioms pure7
#print axioms mixedU
#print axioms mixedV
#print axioms period_box
end PureEndpointCounter71
