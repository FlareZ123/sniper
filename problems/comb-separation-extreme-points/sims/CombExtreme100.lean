import Std

set_option warningAsError true
set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace CombExtreme100

abbrev Edge := Nat × Nat × Nat
abbrev Domino := Nat × Nat × Nat × Nat -- two halves, union, semicut
abbrev Pack := Nat × Nat × List (Nat × Nat) -- used vertices, seam, halves

def rigid : List Edge := [(0,1,1),(1,2,1),(2,3,1),(1,3,1),(1,4,1),(4,5,1),(5,6,1),(6,7,1),(7,8,1),(8,9,1),(9,10,1),(0,10,1),(2,6,2),(3,10,2),(5,9,2),(0,7,2),(4,8,2)]
def ladder : List Edge := [(0,1,1),(1,2,1),(3,4,1),(4,5,1),(0,6,1),(2,6,1),(3,6,1),(5,6,1),(0,3,2),(1,4,2),(2,5,2)]

def cutBits (es : List Edge) (s : Nat) : Nat :=
  es.zipIdx.foldl (fun m ((u,v,_),i) => if s.testBit u != s.testBit v then m ||| (1 <<< i) else m) 0

def cutWeight (es : List Edge) (s : Nat) : Nat :=
  es.foldl (fun w (u,v,k) => if s.testBit u != s.testBit v then w+k else w) 0

def tight (n : Nat) (es : List Edge) : List Nat :=
  (List.range (2^n)).filter fun s => s != 0 && s != 2^n-1 && cutWeight es s == 4

def dominoes (n : Nat) (es : List Edge) : List Domino :=
  let ts := tight n es
  ts.flatMap fun a => (ts.filter fun b => a < b && a &&& b == 0 && ts.contains (a ||| b)).map fun b =>
    (a,b,a ||| b,cutBits es a &&& cutBits es b)

def packs : List Domino → List Pack
  | [] => [(0,0,[])]
  | (a,b,t,s)::ds =>
      let p := packs ds
      p ++ (p.filterMap fun (u,m,hs) => if u &&& t == 0 then some (u ||| t,m ||| s,(a,b)::hs) else none)

def aligned (h : Nat) (hs : List (Nat × Nat)) : Bool :=
  hs.all fun (a,b) => (a &&& h == a && b &&& h == 0) || (b &&& h == b && a &&& h == 0)

def internalMask (es : List Edge) (root : Nat) : Nat :=
  es.zipIdx.foldl (fun m ((u,v,_),i) => if u != root && v != root then m ||| (1 <<< i) else m) 0

def portCode (ps : List Nat) (h : Nat) : Nat :=
  ps.foldl (fun a p => 2*a + if h.testBit p then 1 else 0) 0

-- Each triple is (already-colored parent, new child, edge-index).
-- For the local graph start at 0; for the full graph first color 0 from root.
def rigidTree : List (Nat × Nat × Nat) := [(0,10,11),(10,9,10),(9,8,9),(8,7,8),(7,6,7),(6,5,6),(5,4,5),(6,2,12),(2,3,2)]
def ladderTree : List (Nat × Nat × Nat) := [(0,1,0),(1,2,1),(0,3,8),(3,4,2),(4,5,3)]

def paint (tr : List (Nat × Nat × Nat)) (seam : Nat) : Nat :=
  tr.foldl (fun h (u,v,i) => if h.testBit u != seam.testBit i then h ||| (1 <<< v) else h) 0

def table (n root : Nat) (ps : List Nat) (es : List Edge) (tr : List (Nat × Nat × Nat)) (rootEdge : Nat) (localOnly : Bool) : List (Nat × Nat) :=
  let ds := dominoes n es
  let pk := packs (if localOnly then ds.filter (fun (_,_,t,_) => ! t.testBit root) else ds)
  let cm := if localOnly then internalMask es root else 2^es.length-1
  let rs := pk.flatMap fun (_,m,hs) =>
    let h := paint (if localOnly then tr else (root,0,rootEdge)::tr) m
    let candidates := if localOnly then [h,(2^n-1-(1 <<< root)) ^^^ h] else [h]
    candidates.filterMap fun h => if (cutBits es h &&& cm) == m && aligned h hs then some (portCode ps h,hs.length) else none
  rs

def samePairs (xs ys : List (Nat × Nat)) : Bool :=
  xs.all (fun x => ys.contains x) && ys.all (fun y => xs.contains y)

def degree4 (n : Nat) (es : List Edge) : Bool :=
  (List.range n).all fun v => (es.foldl (fun w (a,b,k) => if v==a || v==b then w+k else w) 0) == 4

def cutsFeasible (n : Nat) (es : List Edge) : Bool :=
  (List.range (2^n)).all fun s => s==0 || s==2^n-1 || cutWeight es s >= 4

def combFree (n root : Nat) (es : List Edge) (tr : List (Nat × Nat × Nat)) (rootEdge : Nat) : Bool :=
  (table n root [] es tr rootEdge false).all fun (_,k) => k < 3 || k%2==0

theorem rigid_degrees : degree4 11 rigid = true := by decide

theorem ladder_degrees : degree4 7 ladder = true := by decide

theorem rigid_cuts : cutsFeasible 11 rigid = true := by decide +kernel

theorem ladder_cuts : cutsFeasible 7 ladder = true := by decide +kernel

theorem rigid_local : samePairs (table 11 1 [0,2,3,4] rigid rigidTree 0 true) [(0,0),(6,2),(9,2),(15,0)] = true := by decide +kernel

theorem ladder_local : samePairs (table 7 6 [0,5,2,3] ladder ladderTree 4 true) [(0,0),(5,3),(6,1),(9,1),(10,3),(15,0)] = true := by decide +kernel

theorem rigid_rooted_comb_free : combFree 11 1 rigid rigidTree 0 = true := by decide +kernel

theorem ladder_rooted_comb_free : combFree 7 6 ladder ladderTree 4 = true := by decide +kernel

#print axioms rigid_degrees
#print axioms ladder_degrees
#print axioms rigid_cuts
#print axioms ladder_cuts
#print axioms rigid_local
#print axioms ladder_local
#print axioms rigid_rooted_comb_free
#print axioms ladder_rooted_comb_free
end CombExtreme100
