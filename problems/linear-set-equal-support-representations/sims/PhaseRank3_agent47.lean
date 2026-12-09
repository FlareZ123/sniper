import Std

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

namespace PhaseRank3

-- Matrix coordinates i*3+j, row-major; R = <I,M>, M companion of x^3+x^2+1.
def rel0 : Nat := 273
def rel1 : Nat := 396

def project (x : Nat) : Nat :=
  let y := if x.testBit 0 then x ^^^ rel0 else x
  if y.testBit 2 then y ^^^ rel1 else y

def outer (a b : Nat) : Nat :=
  (List.range 9).foldl (fun s i => if a.testBit (i/3) && b.testBit (i%3) then s ||| (1 <<< i) else s) 0

def points : List Nat :=
  (List.range 7).flatMap (fun a => (List.range 7).map (fun b => project (outer (a+1) (b+1))))

def cone : Nat := points.foldl (fun s a => s ||| (1 <<< a)) 0

def planePoints (a b c : Nat) : List Nat := [a,b,a^^^b,c,c^^^a,c^^^b,c^^^a^^^b]

def isCanon (a b c : Nat) : Bool :=
  a < b && b < c && b < (a^^^b) && c < (c^^^a) && c < (c^^^b) && c < (c^^^a^^^b)

def planeMask (a b c : Nat) : Nat :=
  (planePoints a b c).foldl (fun s x => s ||| (1 <<< x)) 0

def planes : List Nat :=
  points.flatMap fun a => points.flatMap fun b =>
    if a < b && b < (a^^^b) && cone.testBit (a^^^b) then
      points.filterMap fun c =>
        if isCanon a b c && (planePoints a b c).all cone.testBit then some (planeMask a b c) else none
    else []

def coverCount : Nat → Nat → Nat
  | 0, m => if m == cone then 1 else 0
  | k+1, m =>
    match points.find? (fun p => !(m.testBit p)) with
    | none => 0
    | some p => (planes.filter (fun v => v.testBit p && (v &&& m) == 0)).foldl
        (fun s v => s + coverCount k (v ||| m)) 0

def row (a : Nat) : Nat :=
  (List.range 7).foldl (fun s b => s ||| (1 <<< project (outer a (b+1)))) 0

def col (b : Nat) : Nat :=
  (List.range 7).foldl (fun s a => s ||| (1 <<< project (outer (a+1) b))) 0

def isCover (ls : List Nat) : Bool :=
  let state := ls.foldl (fun (ok,m) v => (ok && planes.contains v && (m &&& v)==0,m|||v)) (true,0)
  state.1 && state.2 == cone

-- Closed decidable computations, not native_decide.
theorem coneUnique : points.Nodup ∧ ¬ points.contains 0 := by decide

theorem planeCount : planes.length = 35 := by decide

theorem originalCovers : isCover ((List.range 7).map (fun a => row (a+1))) = true ∧
    isCover ((List.range 7).map (fun a => col (a+1))) = true := by decide

theorem exactCoverCount : coverCount 7 0 = 2 := by decide

#print axioms coneUnique
#print axioms planeCount
#print axioms originalCovers
#print axioms exactCoverCount

end PhaseRank3
