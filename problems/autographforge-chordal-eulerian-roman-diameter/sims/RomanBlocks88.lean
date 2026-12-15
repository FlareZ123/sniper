import Std
namespace RomanBlocks88
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/- A marked five-vertex group has a,b,c consecutive distance layers,
   the unique Roman-2 vertex first in the middle layer.  Its rows are
   binary adjacency masks.  p,q are parity masks of boundary degrees. -/
structure Block where
  a : Nat
  b : Nat
  c : Nat
  rows : List Nat
  p : Nat
  q : Nat
  deriving DecidableEq, BEq, Repr

def indices (n : Nat) : List Nat := List.range n
def mask (xs : List Nat) : Nat := xs.foldl (fun m i => m ||| (1 <<< i)) 0
def bit (m i : Nat) : Bool := m.testBit i
def countBits (m n : Nat) : Nat := ((indices n).filter (bit m)).length
def edges (n : Nat) : List (Nat × Nat) := (indices n).flatMap fun i =>
  ((indices n).filter (fun j => i < j)).map (fun j => (i,j))
def adj (rows : List Nat) (i j : Nat) : Bool := bit (rows.getD i 0) j
def rowMasks (n : Nat) (es : List (Nat × Nat)) : List Nat :=
  (indices n).map fun i => mask ((indices n).filter fun j =>
    es.contains (i,j) || es.contains (j,i))
def clique (rows : List Nat) (vs : List Nat) : Bool :=
  vs.all (fun i => vs.all (fun j => i == j || adj rows i j))
def height (a b i : Nat) : Nat := if i < a then 0 else if i < a+b then 1 else 2
def optional (a b : Nat) : List (Nat × Nat) := (edges 5).filter fun e =>
  e.1 != a && e.2 != a && height a b e.2 - height a b e.1 <= 1
def star (a : Nat) : List (Nat × Nat) := ((indices 5).filter (· != a)).map (fun i => (a,i))
def selectMask {α : Type} (xs : List α) (m : Nat) : List α :=
  (xs.zipIdx.filter (fun x => bit m x.2)).map Prod.fst
def rowsFor (a b m : Nat) : List Nat := rowMasks 5 (star a ++ selectMask (optional a b) m)
def parity (rows : List Nat) (i : Nat) : Bool := countBits (rows.getD i 0) 5 % 2 == 1
def pMask (a : Nat) (rows : List Nat) : Nat := mask ((indices a).filter (parity rows))
def qMask (a b c : Nat) (rows : List Nat) : Nat := mask ((indices c).filter (fun i => parity rows (a+b+i)))
def validBlock (a b c : Nat) (rows : List Nat) : Bool :=
  let first := indices a
  let middle := (indices b).map (a+·)
  let noncenter := (indices 5).filter (· != a)
  -- The center is universal; an induced cycle of length >=4 must be exactly
  -- the four noncenters, all of induced degree 2.
  clique rows first &&
  middle.all (fun i => first.any (adj rows i) && !(parity rows i)) &&
  !(noncenter.all (fun i => (noncenter.filter (adj rows i)).length == 2)) &&
  countBits (pMask a rows) a % 2 == 0 &&
  countBits (qMask a b c rows) c % 2 == 0

def localBlocks : List Block :=
  ([1,2,3] : List Nat).flatMap fun a =>
    ((indices (4-a)).map (·+1)).flatMap fun b =>
      let c := 5-a-b
      ((indices (2^(optional a b).length)).filterMap fun m =>
        let rows := rowsFor a b m
        if validBlock a b c rows then some ⟨a,b,c,rows,pMask a rows,qMask a b c rows⟩ else none)

def expected : List Block := [
  ⟨1,2,2,[6,29,3,2,2],0,3⟩,
  ⟨1,2,2,[6,29,27,6,6],0,0⟩,
  ⟨1,2,2,[6,29,3,18,10],0,0⟩,
  ⟨1,2,2,[6,29,27,22,14],0,3⟩,
  ⟨2,1,2,[6,5,27,4,4],0,3⟩,
  ⟨2,1,2,[6,5,27,20,12],0,0⟩,
  ⟨2,2,1,[14,13,27,23,12],3,0⟩]

theorem exactLocalBlocks : localBlocks = expected := by decide

/- An interface mask encodes all edges from the last layer of A to the
   first of B, row-major.  Rows and columns have the required parity;
   each new first-layer vertex has an incoming edge; active endpoints
   form cliques and row supports are linearly ordered by inclusion. -/
def interfaceRows (A B : Block) (m : Nat) : List Nat :=
  (indices A.c).map fun i => (m >>> (i*B.a)) &&& ((1 <<< B.a)-1)
def interfaceCols (A B : Block) (m : Nat) : List Nat :=
  (indices B.a).map fun j => mask ((indices A.c).filter (fun i => bit m (i*B.a+j)))
def oddMask (rs : List Nat) (width : Nat) : Nat :=
  mask ((indices rs.length).filter (fun i => countBits (rs.getD i 0) width % 2 == 1))
def nested (rs : List Nat) : Bool := rs.all fun r => rs.all fun s =>
  (r &&& s) == r || (r &&& s) == s
def validJoin (A B : Block) (m : Nat) : Bool :=
  let rs := interfaceRows A B m
  let cs := interfaceCols A B m
  m != 0 && countBits m (A.c*B.a) % 2 == 0 &&
  oddMask rs B.a == A.q && oddMask cs A.c == B.p &&
  cs.all (· != 0) &&
  clique A.rows (((indices A.c).filter (fun i => rs.getD i 0 != 0)).map (fun i => A.rows.length-A.c+i)) &&
  clique B.rows (indices B.a) && nested rs

def joins (A B : Block) : List Nat := (indices (2^(A.c*B.a))).filter (validJoin A B)
def transitionTable : List (List (List Nat)) := localBlocks.map fun A => localBlocks.map (joins A)
def expectedTransitions : List (List (List Nat)) := [
  [[],[],[],[],[],[],[]],
  [[],[],[],[],[],[],[3,12]],
  [[],[],[],[],[15],[15],[3,12]],
  [[3],[3],[3],[3],[],[],[]],
  [[],[],[],[],[],[],[]],
  [[],[],[],[],[15],[15],[3,12]],
  [[],[],[],[],[],[],[3]]]

theorem exactTransitions : transitionTable = expectedTransitions := by decide

def singleton : Block := ⟨1,0,1,[0],0,0⟩
theorem exactSingletonIn : localBlocks.map (fun A => joins A singleton) = [[],[],[],[3],[],[],[]] := by decide
theorem exactSingletonOut : localBlocks.map (joins singleton) = [[],[],[],[],[],[],[3]] := by decide
theorem exactStart : localBlocks.map (fun A => A.a == 1 && A.p == 0) = [true,true,true,true,false,false,false] := by decide
theorem exactEnd : localBlocks.map (fun A => A.q == 0) = [false,true,true,false,false,true,true] := by decide

/- Transfer counts include the dead-end types 0 and 4; they have no
   outgoing transitions and cannot occur at a final vertex.  Length is k+1. -/
def startCounts : List Nat := [1,1,1,1,0,0,0]
def stepCounts (v : List Nat) : List Nat := (indices 7).map fun j =>
  ((indices 7).map fun i => v.getD i 0 * ((expectedTransitions.getD i []).getD j []).length).sum
def counts : Nat → List Nat
  | 0 => startCounts
  | k+1 => stepCounts (counts k)

theorem stepFormula (u z : Nat) :
  stepCounts [1,1,1,1,u,u,z] = [1,1,1,1,u+1,u+1,z+2*u+4] := by
  simp [stepCounts, indices, expectedTransitions, List.range, List.range.loop,
    List.getD, List.sum, Nat.mul_succ]
  all_goals omega

theorem countsFormula (k : Nat) : counts k = [1,1,1,1,k,k,k*(k+3)] := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [counts, ih, stepFormula]
    simp [Nat.succ_mul, Nat.mul_succ]
    omega

def terminalCount (v : List Nat) : Nat := v.getD 1 0 + v.getD 2 0 + v.getD 5 0 + v.getD 6 0

theorem exactEvenCount (k : Nat) : terminalCount (counts k) = k*k + 4*k + 2 := by
  rw [countsFormula]
  simp [terminalCount, List.getD, Nat.mul_add]
  omega

#print axioms exactLocalBlocks
#print axioms exactTransitions
#print axioms exactSingletonIn
#print axioms exactSingletonOut
#print axioms exactStart
#print axioms exactEnd
#print axioms exactEvenCount
end RomanBlocks88
