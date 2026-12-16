import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace MixedOddStar92

-- All quantities in this arithmetic subsection are integer lower bounds for 2 eta.
theorem star_center_adverse (a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    -1-a+b+2*a ≥ -1 := by omega
theorem star_center_favorable (h a b : Int) (hh : h ≤ 4) (ha : 0 ≤ a)
    (hb : 0 ≤ b) (hs : a+b ≤ h) : 1-a+b+2*b ≥ -3 := by omega
theorem star_center_outside (a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    -a+b+max 0 (a+b-2) ≥ -2 := by omega
theorem parity_rounding (eta : Int) (h : 2*eta ≥ -3) (even : eta % 2 = 0) :
    eta ≥ 0 := by omega

-- Independent finite calculation for a cubic center, all three edges to odd pins.
-- Column vectors list exterior incidences at the three leaves (center has none).
abbrev Profile := List (List Nat)

def vectors : List Nat → List (List Nat)
  | [] => [[]]
  | x :: xs => (List.range (x+1)).flatMap fun t => (vectors xs).map (t :: ·)

def fits (a b : List Nat) : Bool := (a.zip b).all fun (x,y) => x ≤ y
def subtract (a b : List Nat) : List Nat := (a.zip b).map fun (x,y) => x-y

def profilesAux (types : List (List Nat)) (rem : List Nat) : Nat → List Profile
  | 0 => if rem.all (· == 0) then [[]] else []
  | fuel+1 =>
      if rem.all (· == 0) then [[]] else
      (types.zipIdx).flatMap fun (v,i) =>
        if fits v rem then (profilesAux (types.drop i) (subtract rem v) fuel).map (v :: ·)
        else []

def profiles (sums : List Nat) : List Profile :=
  profilesAux ((vectors sums).filter fun c => c.sum ≥ 2) sums (sums.sum/2)

def edges (cols : Profile) : List (Nat × Nat) :=
  [(0,1),(0,2),(0,3)] ++ (cols.zipIdx).flatMap fun (c,j) =>
    (c.zipIdx).flatMap fun (n,i) => List.replicate n (i+1,j+4)

def bridgeFree (cols : Profile) : Bool :=
  let es := edges cols
  let n := 4 + cols.length
  (List.range (2^(n-1))).all fun k =>
    if k == 0 then true else
      let mask := 2*k
      (es.filter fun (u,v) => mask.testBit u != mask.testBit v).length ≥ 2

def parity (n m : Nat) : Nat := ((List.range n).filter (m.testBit ·)).length % 2

-- Literal slot subsets: unlike the Python row-count convolution, a mask
-- chooses individual slots, and the column response is their XOR.
def slots (cols : Profile) (row : Nat) : List Nat :=
  (cols.zipIdx).flatMap fun (c,j) => List.replicate c[row]! j

def rowMasks (cols : Profile) (row r : Nat) : List Nat := Id.run do
  let ss := slots cols row
  let mut out : List Nat := []
  for mask in List.range (2^ss.length) do
    let chosen := (ss.zipIdx).filter fun (_,i) => mask.testBit i
    if chosen.length == r then
      let response := chosen.foldl (fun x (j,_) => x ^^^ (2^j)) 0
      if !out.contains response then out := response :: out
  return out

-- Two exact sectors, derived algebraically in the manuscript:
-- center red degree 1, cubic leaf all red, both quintics exterior red degree 2;
-- center red degree 3, cubic exterior all blue, both quintics exterior red degree 3.
def reachTwo (cols : Profile) : List Nat :=
  let u := (rowMasks cols 0 2).head!
  let a2 := rowMasks cols 1 2
  let b2 := rowMasks cols 2 2
  let a3 := rowMasks cols 1 3
  let b3 := rowMasks cols 2 3
  ((a2.flatMap fun a => b2.map fun b => u ^^^ a ^^^ b) ++
   (a3.flatMap fun a => b3.map fun b => a ^^^ b)).eraseDups

def missingTwo (cols : Profile) : List Nat :=
  let got := reachTwo cols
  (List.range (2^cols.length)).filter fun m =>
    parity cols.length m == 0 && !got.contains m

-- The three possible patterns of a separate branch, for each quintic.
def branch (cols : Profile) (row : Nat) : Bool :=
  let other := 3-row
  let xs := cols.filter fun c => c[row]! > 0
  let isolated := xs.all fun c => c[other]! == 0
  let shares := (xs.map fun c => c[0]!).sum == 1
  let pattern := xs.length == 1 ||
    (xs.length == 2 && xs.any fun c => c[0]! == 1 && (c[row]! == 1 || c[row]! == 2))
  isolated && shares && pattern

def branchBad (cols : Profile) (m : Nat) : Bool :=
  branch cols 1 && branch cols 2 &&
  (((cols.zipIdx).filter fun (c,j) => c[1]! > 0 && m.testBit j).length % 2 == 0) &&
  (((cols.zipIdx).filter fun (c,j) => c[2]! > 0 && m.testBit j).length % 2 == 0)

def validTwo := (profiles [2,4,4]).filter bridgeFree

def twoStats : Nat × Nat × Nat × Nat :=
  let bad := validTwo.map missingTwo
  (validTwo.length, (validTwo.map fun c => 2^(c.length-1)).sum,
    (bad.filter fun l => !l.isEmpty).length, (bad.map List.length).sum)

def twoExact : Bool := validTwo.all fun c =>
  let bad := missingTwo c
  (List.range (2^c.length)).all fun m => bad.contains m == branchBad c m

theorem two_stats : twoStats = (188,955,9,25) := by native_decide
theorem two_exact : twoExact = true := by native_decide

-- All-quintic sector: one red star edge and total red degree two per quintic.
def reachThree (cols : Profile) : List Nat :=
  ((List.range 3).flatMap fun k =>
     let a := rowMasks cols 0 (if k == 0 then 1 else 2)
     let b := rowMasks cols 1 (if k == 1 then 1 else 2)
     let c := rowMasks cols 2 (if k == 2 then 1 else 2)
     a.flatMap fun x => b.flatMap fun y => c.map fun z => x ^^^ y ^^^ z).eraseDups

def validThree := (profiles [4,4,4]).filter bridgeFree

def threeStats : Nat × Nat :=
  (validThree.length, (validThree.map fun c => 2^(c.length-1)).sum)

def threeExact : Bool := validThree.all fun c =>
  let got := reachThree c
  (List.range (2^c.length)).all fun m => parity c.length m == 0 || got.contains m

theorem three_stats : threeStats = (1008,7777) := by native_decide
theorem three_exact : threeExact = true := by native_decide

#print axioms star_center_adverse
#print axioms star_center_favorable
#print axioms star_center_outside
#print axioms parity_rounding
#print axioms two_stats
#print axioms two_exact
#print axioms three_stats
#print axioms three_exact
end MixedOddStar92
