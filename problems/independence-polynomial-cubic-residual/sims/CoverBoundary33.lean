import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev Edge := Nat × Nat

def edges (k : Nat) : List Edge := (List.range k).flatMap fun i =>
  ((List.range k).filter fun j => i < j).map fun j => (i,j)

def pick {α : Type} : List α → Nat → List (List α)
  | _, 0 => [[]]
  | [], _+1 => []
  | x::xs, k+1 => (pick xs k).map (x::·) ++ pick xs (k+1)

def deg (E : List Edge) (i : Nat) : Nat := (E.filter fun (a,b) => a=i || b=i).length

def triangles (E : List Edge) (k : Nat) : Nat :=
  ((List.range k).flatMap fun i => (List.range k).flatMap fun j =>
    (List.range k).filter fun l => i<j && j<l && E.contains (i,j) && E.contains (i,l) && E.contains (j,l)).length

def valid (ds : List Nat) (E : List Edge) (tr : Nat) : Bool :=
  ((List.range ds.length).all fun i => 0 < deg E i && deg E i ≤ ds[i]!) && triangles E ds.length = tr

def leafCounts (ds : List Nat) (E : List Edge) : List Nat :=
  (List.range ds.length).map fun i => ds[i]! - deg E i

def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1,k+1 => binom n k + binom n (k+1)

def shiftedCoeff (ls : List Nat) (E : List Edge) (j : Nat) : Int :=
  (List.range (2^ls.length)).foldl (fun c m =>
    if E.any (fun (i,k) => m.testBit i && m.testBit k) then c else
      let a := ((List.range ls.length).filter fun i => !m.testBit i).foldl (fun s i => s+ls[i]!) 0
      let s := ((List.range ls.length).filter fun i => m.testBit i).length
      if a≤j && j≤a+s then
        let b : Int := Int.ofNat (binom s (j-a))
        c + if (s-(j-a))%2=0 then b else -b
      else c) 0

def passes (ds : List Nat) (E : List Edge) (tr : Nat) : Bool :=
  if !valid ds E tr then true else
    let ls := leafCounts ds E
    (List.range 4).any fun j => shiftedCoeff ls E j != 0

def caseCheck (ds : List Nat) (e tr : Nat) : Bool :=
  (pick (edges ds.length) e).all fun E => passes ds E tr

def caseCount (ds : List Nat) (e tr : Nat) : Nat :=
  ((pick (edges ds.length) e).filter fun E => valid ds E tr).length

theorem tree11 : caseCheck [6,3,2,2] 3 0 = true := by decide
-- Triangle-free connected unicyclic skeleton, five vertices of degree <=2:
-- the unique high-degree vertex is on the cycle. The four possible forms
-- are C6, C5 plus one edge, C4 plus a path of length 2, C4 plus two edges.
def cycle10ATemplates : List (List Edge) := [
  [(0,1),(1,2),(2,3),(3,4),(4,5),(0,5)],
  [(0,1),(1,2),(2,3),(3,4),(0,4),(0,5)],
  [(0,1),(1,2),(2,3),(0,3),(0,4),(4,5)],
  [(0,1),(1,2),(2,3),(0,3),(0,4),(0,5)]]
theorem cycle10_a : cycle10ATemplates.all (fun E => valid [6,2,2,2,2,2] E 0 && passes [6,2,2,2,2,2] E 0) = true := by decide
theorem cycle10_b : caseCheck [5,4,3,2] 4 0 = true := by decide
theorem cycle10_c : caseCheck [6,3,2,2,2] 5 1 = true := by decide
theorem counts : (caseCount [6,3,2,2] 3 0,caseCount [5,4,3,2] 4 0,caseCount [6,3,2,2,2] 5 1) = (14,3,36) := by decide

-- All partitions of the degree excess over one, in nonincreasing order.
def partitionsAux : Nat → Nat → Nat → List (List Nat)
  | 0, n, _ => if n=0 then [[]] else []
  | fuel+1, n, bound => if n=0 then [[]] else
      ((List.range (min n bound)).map (·+1)).flatMap fun a =>
        (partitionsAux fuel (n-a) a).map (a::·)

def partitions (n bound : Nat) : List (List Nat) := partitionsAux n n bound

def wedges (p : List Nat) : Nat := p.foldl (fun w a => w+a*(a+1)/2) 0

theorem degreeTree : (partitions 9 9).filter (fun p => wedges p=20) = [[5,2,1,1]] := by decide

theorem degreeCycle0 : (partitions 10 10).filter (fun p => wedges p=20) = [[4,3,2,1],[5,1,1,1,1,1]] := by decide

theorem degreeCycle1 : (partitions 10 10).filter (fun p => wedges p=21) = [[5,2,1,1,1]] := by decide

#print axioms tree11
#print axioms cycle10_a
#print axioms cycle10_b
#print axioms cycle10_c
#print axioms counts
#print axioms degreeTree
#print axioms degreeCycle0
#print axioms degreeCycle1
