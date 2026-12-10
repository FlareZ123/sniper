import Std
namespace CosetRankExample30
set_option maxHeartbeats 0
set_option maxRecDepth 10000
abbrev W := BitVec 32

def pairs : List (Nat × Nat) :=
  ((List.range 8).drop 2).flatMap (fun i =>
    ((List.range 8).filter (i < ·)).map fun j => (i,j)) ++
  (List.range 2).flatMap (fun i => ((List.range 8).drop 2).map fun j => (i,j)) ++ [(0,1)]

def idx (i j : Nat) : Nat := pairs.idxOf (min i j,max i j)
def entry (w : W) (i j : Nat) : Bool := i != j && w.getLsbD (idx i j)
def rows (w : W) : List W := (List.range 8).map fun i =>
  (List.range 8).foldl (fun z j => if entry w i j then z ^^^ (1 <<< j) else z) 0

def elimRank : List Nat → List W → Nat
  | [], _ => 0
  | i::is, rs => match rs.find? (fun r => r.getLsbD i) with
    | none => elimRank is rs
    | some p => 1 + elimRank is ((rs.erase p).map (fun r => if r.getLsbD i then r ^^^ p else r))
def rank (w : W) : Nat := elimRank (List.range 8) (rows w)
def span (bs : List W) : List W := bs.foldl (fun xs b => xs ++ xs.map (· ^^^ b)) [0]
def A : W := 0x8000001
def B : W := 0x0004200
def D : W := 0x0a51890
def E : W := 0x1271b19
def F : W := 0x459adeb
def dirs : List W := [A ^^^ B,A ^^^ D,A ^^^ E,A ^^^ F]
def coset : List W := (span dirs).map (· ^^^ A)
theorem pencil : (span dirs).map rank = 0 :: List.replicate 15 8 := by decide
theorem cosetProfile : let rs := coset.map rank
  [rs.count 0,rs.count 2,rs.count 4,rs.count 6,rs.count 8] = [0,0,9,4,3] := by decide
def dirs7 : List W := [A ^^^ B,A ^^^ 0x0a51a91,A ^^^ 0x12b5903,A ^^^ 0x43d594f]
def coset7 : List W := (span dirs7).map (· ^^^ A)
theorem pencil7 : (span dirs7).map rank = 0 :: List.replicate 15 8 := by decide
theorem cosetProfile7 : let rs := coset7.map rank
  [rs.count 0,rs.count 2,rs.count 4,rs.count 6,rs.count 8] = [0,0,9,0,7] := by decide
end CosetRankExample30
#print axioms CosetRankExample30.pencil
#print axioms CosetRankExample30.cosetProfile
#print axioms CosetRankExample30.pencil7
#print axioms CosetRankExample30.cosetProfile7
