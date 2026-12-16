import Std

namespace InflatedSeeds50

-- Finite beta-set display. The permanent occupied tail is x < -M.
structure Path where
  beads : List Int
  degree : Int
  deriving DecidableEq, BEq, Repr

def bound (p : Nat) : Nat := 4*p

def packed (M : Nat) : List Int := (List.range M).map (fun j : Nat => (j:Int)-(M:Int))

def occupied (M : Nat) (s : Path) (x : Int) : Bool := x < -(M:Int) || s.beads.contains x

def addable (M : Nat) (s : Path) : List Int :=
  (s.beads.map (·+1)).filter (fun x => !(occupied M s x))

def removable (M : Nat) (s : Path) : List Int :=
  s.beads.filter (fun x => !(occupied M s (x-1)))

def step (p r : Nat) (s : Path) : List Path :=
  let M := bound p
  let a := (addable M s).filter (fun x => x%(p:Int)==(r:Int))
  let b := (removable M s).filter (fun x => x%(p:Int)==(r:Int))
  a.map fun x =>
    {beads := s.beads.map (fun y => if y == x-1 then x else y),
     degree := s.degree + ((a.filter (· < x)).length : Int) - ((b.filter (· < x)).length : Int)}

def inflate (p : Nat) (w : List Nat) : List Nat :=
  w.flatMap (fun r => if r==4 then (List.range (p-4)).map (fun j => p-1-j) else [r])

def run (p : Nat) (w : List Nat) (xs : List Path) : List Path :=
  w.foldl (fun ss r => ss.flatMap (step p r)) xs

def start (p : Nat) : List Path := [{beads:=packed (bound p),degree:=0}]

def holes (p : Nat) (s : Path) : List Int :=
  (packed (bound p)).filter (fun x => !(s.beads.contains x))

def positives (s : Path) : List Int := s.beads.filter (· ≥ 0)

-- Every high expansion in the first 2p letters has a single gap on
-- the top runner, a packed runner 4, and no positive bead on either.
def corridorReady (p : Nat) (s : Path) : Bool :=
  let top (x : Int) := x%(p:Int)==(p-1:Int)
  let r4 (x : Int) := x%(p:Int)==4
  !(positives s |>.any (fun x => top x || r4 x)) &&
  ((holes p s).filter (fun x => top x || r4 x)) == [-1]

def runChecked (p : Nat) : List Nat → List Path → Bool × List Path
  | [],xs => (true,xs)
  | r::w,xs =>
      let ok := if r==4 then xs.all (corridorReady p) else true
      let ys := run p (inflate p [r]) xs
      let z := runChecked p w ys
      (ok && z.1,z.2)

def mkPath (p : Nat) (pos holes : List Int) (d : Int) : Path :=
  {beads := ((packed (bound p)).filter (fun x => !holes.contains x) ++ pos), degree := d}

def target (p : Nat) : List Path :=
  [[0,3],[1,3],[0,4],[1,4]].map (fun s =>
    mkPath p s (s.map (·-(p:Int))) (if s==[0,3] then 0 else if s==[1,4] then 2 else 1))

def shifted (xs : List Path) : List Path :=
  xs.flatMap (fun s => [{s with degree := s.degree-1},{s with degree := s.degree+1}])

def sameHist (xs ys : List Path) : Bool :=
  xs.length == ys.length && xs.all (fun s => xs.count s == ys.count s)

def templates : List (List Nat × Bool) := [
  ([0,1,4,0,3,2,3,2,1,4],false),
  ([0,1,4,0,3,2,2,1,3,4],true),
  ([0,1,2,4,0,3,3,2,1,4],true),
  ([0,1,2,4,0,3,2,1,3,4],false),
  ([0,4,3,2,1,0,2,1,3,4],false),
  ([0,1,4,0,3,2,1,2,3,4],false),
  ([0,1,2,4,0,3,4,3,2,1],false),
  ([0,1,2,3,4,0,3,2,1,4],false)]

def prefixOK (p : Nat) (row : List Nat × Bool) : Bool :=
  let res := runChecked p row.1 (start p)
  (if p==6 then res.1 else true) && sameHist res.2 (if row.2 then shifted (target p) else target p)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_prefixes_six : templates.all (prefixOK 6) = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_prefixes_five : templates.all (prefixOK 5) = true := by decide +kernel

-- Exact uniform local propagation lemma for the inserted runners.
def filled (z : Int) : Prop := z < 0
def oneGap (z : Int) : Prop := z < 0 ∧ z ≠ -1

theorem single_transfer (z : Int) : (filled z ∧ ¬oneGap z) ↔ z = -1 := by
  unfold filled oneGap; omega

theorem no_reverse (z : Int) : ¬(oneGap z ∧ ¬filled z) := by
  unfold filled oneGap; omega

theorem source_after (z : Int) : (filled z ∧ z ≠ -1) ↔ oneGap z := Iff.rfl

theorem target_after (z : Int) : (oneGap z ∨ z = -1) ↔ filled z := by
  unfold filled oneGap; omega

-- Final p=5 base case, including the wrap-specific last shape.
def finalFive : List Path := [
  mkPath 5 [0,3] [-9,-3] 0,
  mkPath 5 [0,3] [-8,-4] 1,
  mkPath 5 [0,3,4] [-4,-3,-1] 0,
  mkPath 5 [3,5] [-4,-3] 1]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem base_final_five : sameHist (run 5 [0,4,3,2,3] (target 5)) finalFive = true := by decide +kernel

end InflatedSeeds50

#print axioms InflatedSeeds50.all_prefixes_six
#print axioms InflatedSeeds50.all_prefixes_five
#print axioms InflatedSeeds50.single_transfer
#print axioms InflatedSeeds50.no_reverse
#print axioms InflatedSeeds50.source_after
#print axioms InflatedSeeds50.target_after
#print axioms InflatedSeeds50.base_final_five
