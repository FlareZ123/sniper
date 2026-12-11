import Std
namespace SeriesParallel17
set_option maxHeartbeats 0
set_option maxRecDepth 100000
-- Vertex labels themselves are 0,...,n-1.  Strict relations are pairs.
abbrev Rel := List (Nat × Nat)
abbrev Word := List Nat

def insertEvery (a : Nat) (w : Word) : List Word :=
  (List.range (w.length+1)).map fun i => w.take i ++ [a] ++ w.drop i

def perms : Nat → List Word
  | 0 => [[]]
  | n+1 => (perms n).flatMap (insertEvery n)

def precedes (w : Word) (e : Nat × Nat) : Bool := w.idxOf e.1 < w.idxOf e.2

def exts (n : Nat) (r : Rel) : List Word := (perms n).filter fun w => r.all (precedes w)

def desMask : Word → Nat
  | a::b::t => (if a>b then 1 else 0)+2*desMask (b::t)
  | _ => 0

def signature (n : Nat) (r : Rel) : List Nat :=
  (List.range (2^(n-1))).map fun k => (exts n r).countP fun w => desMask w == k

def P : Rel := [5,2,3,0].flatMap fun a => [1,4].map fun b => (a,b)
def Q : Rel := [(1,0),(2,0),(4,3),(2,3),(4,5),(1,5)]

def has (r : Rel) (a b : Nat) : Bool := r.contains (a,b)
def transitive (n : Nat) (r : Rel) : Bool :=
  (List.range n).all fun a => (List.range n).all fun b => (List.range n).all fun c =>
    !(has r a b && has r b c) || has r a c

def irrefl (n : Nat) (r : Rel) : Bool := (List.range n).all fun a => !has r a a

def inducedN (r : Rel) (a b c d : Nat) : Bool :=
  let v := [a,b,c,d]
  v.eraseDups.length == 4 && has r a b && has r c b && has r c d &&
  (v.flatMap fun i => v.filter fun j => has r i j).length == 3

theorem literal_posets : irrefl 6 P && transitive 6 P && irrefl 6 Q && transitive 6 Q := by decide +kernel
-- The first graph really is an ordinal sum of two antichains; its exact edge list is P.
theorem literal_SP : P = [5,2,3,0].flatMap (fun a => [1,4].map (fun b => (a,b))) := rfl
-- Q's induced N uses label vertices 4 < 3 > 2 < 0.
theorem literal_nonSP : inducedN Q 4 3 2 0 := by decide +kernel

def expected : List Nat := [0,0,0,0,1,2,2,1,1,3,5,3,2,3,1,0,0,1,3,2,3,5,3,1,1,2,2,1,0,0,0,0]

theorem literal_ext_count : (exts 6 P).length=48 ∧ (exts 6 Q).length=48 := by decide +kernel
theorem literal_signature : signature 6 P=expected ∧ signature 6 Q=expected := by decide +kernel
theorem literal_equal : signature 6 P=signature 6 Q := literal_signature.1.trans literal_signature.2.symm

-- A direct monomial coefficient is the sum of fundamental coefficients whose
-- descent sets are contained in the composition's set of strict cut positions.
def subsetMask (n a b : Nat) : Bool := (List.range n).all fun j => !a.testBit j || b.testBit j

def coeff (n : Nat) (s : List Nat) (cut : Nat) : Nat :=
  (List.range (2^(n-1))).foldl (fun c k => c + if subsetMask (n-1) k cut then s[k]! else 0) 0

theorem literal_monomial_coeff (cut : Nat) : coeff 6 (signature 6 P) cut=coeff 6 (signature 6 Q) cut := by rw [literal_equal]

-- Four-element N itself.  The 20 valid one-point extensions are represented by
-- lower ideal L and upper filter U, with all pairs in L × U comparable.
def N : Rel := [(0,1),(2,1),(2,3)]
def V := List.range 4

def ideal (l : Nat) : Bool := N.all fun (a,b) => !l.testBit b || l.testBit a
def filter (u : Nat) : Bool := N.all fun (a,b) => !u.testBit a || u.testBit b
def admissible (l u : Nat) : Bool :=
  ideal l && filter u && V.all (fun a => !l.testBit a || !u.testBit a) &&
  V.all (fun a => V.all (fun b => !(l.testBit a && u.testBit b) || has N a b))

def nExt (l u : Nat) : List Word :=
  ((exts 4 N).flatMap (insertEvery 4)).filter fun w =>
    V.all (fun a => !l.testBit a || precedes w (a,4)) && V.all (fun a => !u.testBit a || precedes w (4,a))

def nRows : List (Nat × Nat × Nat) := (List.range 16).flatMap fun l =>
  ((List.range 16).filter (admissible l)).map fun u => (l,u,(nExt l u).length)

theorem nTable : nRows = [
 (0,0,25),(0,2,18),(0,3,9),(0,8,16),(0,10,14),(0,11,8),(0,14,7),(0,15,5),
 (1,0,16),(1,2,9), (4,0,18),(4,2,11),(4,8,9),(4,10,7), (5,0,14),(5,2,7),
 (7,0,7),(12,0,9),(13,0,8),(15,0,5)] := by decide +kernel

theorem nFiveCases : (nRows.filter fun x => x.2.2==5) = [(0,15,5),(15,0,5)] := by decide +kernel
theorem nEightCases : (nRows.filter fun x => x.2.2==8) = [(0,11,8),(13,0,8)] := by decide +kernel

def labDesc (lab : Word) (w : Word) (j : Nat) : Bool := lab[w[j]!]! > lab[w[j+1]!]!
def marg (e : List Word) (lab : Word) (j : Nat) : Nat := e.countP (fun w => labDesc lab w j)

def n5Endpoint : Bool := (perms 5).all fun lab =>
  let x := marg (nExt 0 15) lab 0
  let y := marg (nExt 15 0) lab 3
  ([0,2,3,5].contains x) && ([0,2,3,5].contains y)

def n8Endpoint : Bool := (perms 5).all fun lab =>
  [nExt 0 11,nExt 13 0].all fun e => marg e lab 0 % 2 == 1 && marg e lab 3 % 2 == 1

def chain4 : Rel := [(0,1),(1,2),(2,3)]
def sp5Endpoint : Bool := (perms 5).all fun lab =>
  [0,3].all fun j => [1,4].contains (marg (exts 5 chain4) lab j)
-- singleton ordinal sum above or below (isolated vertex disjoint V or dual V).
def sp8Rels : List Rel := [
 [(0,1),(0,2),(0,3),(0,4),(1,2),(1,3)],
 [(0,1),(0,2),(0,3),(0,4),(1,3),(2,3)],
 [(0,4),(1,4),(2,4),(3,4),(0,1),(0,2)],
 [(0,4),(1,4),(2,4),(3,4),(0,2),(1,2)]]
def sp8Endpoint : Bool := (perms 5).all fun lab => sp8Rels.all fun r =>
  let e := exts 5 r
  e.length==8 && (marg e lab 0 % 2 == 0 || marg e lab 3 % 2 == 0)

theorem n5_endpoint : n5Endpoint := by decide +kernel
theorem n8_endpoint : n8Endpoint := by decide +kernel
theorem sp5_endpoint : sp5Endpoint := by decide +kernel
theorem sp8_endpoint : sp8Endpoint := by decide +kernel
-- Recursive disjoint-union / ordinal-sum extension counts, through size 5.
def mix (bin : Nat) (xs ys : List Nat) : List Nat :=
  xs.flatMap fun x => ys.flatMap fun y => [x*y, bin*x*y]
def c1 : List Nat := [1]
def c2 := mix 2 c1 c1
def c3 := mix 3 c1 c2
def c4 := mix 4 c1 c3 ++ mix 6 c2 c2
def c5 := mix 5 c1 c4 ++ mix 10 c2 c3
def sameSet (xs ys : List Nat) : Bool := xs.all ys.contains && ys.all xs.contains
theorem spCounts4 : sameSet c4 [1,2,3,4,6,8,12,24] := by decide +kernel
theorem spCounts5 : sameSet c5 [1,2,3,4,5,6,8,10,12,15,20,24,30,40,60,120] := by decide +kernel
theorem commonCounts5 : sameSet (c5.filter fun x => nRows.any (fun row => row.2.2 == x)) [5,8] := by decide +kernel
#print axioms spCounts4
#print axioms spCounts5
#print axioms commonCounts5
#print axioms literal_SP
#print axioms literal_posets
#print axioms literal_nonSP
#print axioms literal_ext_count
#print axioms literal_signature
#print axioms literal_monomial_coeff
#print axioms nTable
#print axioms nFiveCases
#print axioms nEightCases
#print axioms n5_endpoint
#print axioms n8_endpoint
#print axioms sp5_endpoint
#print axioms sp8_endpoint
end SeriesParallel17
