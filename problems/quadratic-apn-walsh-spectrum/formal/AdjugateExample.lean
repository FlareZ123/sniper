import Std

/- A concrete 4D all-bent pencil whose adjugate-moment space has two
   rank-two elements. The finite computations are checked by the kernel
   (decide, not native_decide). This does not formalize the exhaustive
   five-type classification or its C++ enumeration. -/
namespace AdjugateExample30
abbrev W := BitVec 32

def pairs : List (Nat × Nat) := (List.range 8).flatMap fun i =>
  ((List.range 8).filter (i < ·)).map fun j => (i,j)

def idx (i j : Nat) : Nat :=
  (pairs.idxOf (min i j,max i j))

def entry (w : W) (i j : Nat) : Bool := i != j && w.getLsbD (idx i j)

def rows (w : W) : List W := (List.range 8).map fun i =>
  (List.range 8).foldl (fun z j => if entry w i j then z ^^^ (1 <<< j) else z) 0

def elimRank : List Nat → List W → Nat
  | [], _ => 0
  | i::is, rs => match rs.find? (fun r => r.getLsbD i) with
    | none => elimRank is rs
    | some p => 1 + elimRank is ((rs.erase p).map (fun r => if r.getLsbD i then r ^^^ p else r))

def rank (w : W) : Nat := elimRank (List.range 8) (rows w)

def pf : Nat → W → List Nat → Bool
  | 0, _, vs => vs.isEmpty
  | _+1, _, [] => true
  | n+1, w, i::is => is.foldl (fun b j =>
       b ^^ (entry w i j && pf n w (is.erase j))) false

def adj (w : W) : W := (pairs.zipIdx).foldl (fun z ((i,j),k) =>
  if pf 3 w (((List.range 8).erase i).erase j) then z ^^^ (1 <<< k) else z) 0

def span (bs : List W) : List W := bs.foldl (fun xs b => xs ++ xs.map (· ^^^ b)) [0]

def pencil : List W := [0x210408,0x109240,0x708d4,0x9470a10]

def moments (bs : List W) : List W := (List.range 4).map fun j =>
  ((span bs).zipIdx).foldl (fun z (w,k) => if k.testBit j then z ^^^ adj w else z) 0

theorem pencilRanks : ((span pencil).map rank) = 0 :: List.replicate 15 8 := by decide

theorem momentRanks : ((span (moments pencil)).map rank).count 2 = 2 := by decide

theorem momentProfile : let rs := ((span (moments pencil)).map rank)
    [rs.count 0,rs.count 2,rs.count 4,rs.count 6,rs.count 8] = [1,2,1,10,2] := by decide

end AdjugateExample30
#print axioms AdjugateExample30.pencilRanks
#print axioms AdjugateExample30.momentRanks
#print axioms AdjugateExample30.momentProfile
