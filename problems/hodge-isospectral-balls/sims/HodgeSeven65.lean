import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace HodgeSeven65
abbrev Simplex := List Nat
abbrev Complex := List Simplex

def A : Complex := [[0,1,3,5],[1,2,3,5],[0,3,4,5],[0,2,4,6],
  [1,2,4,6],[0,3,4,6],[1,2,5,6],[2,3,5,6],[1,4,5,6],[3,4,5,6]]
def B : Complex := [[1,2,3,4],[0,1,3,5],[1,3,4,5],[0,2,4,6],
  [2,3,4,6],[0,1,5,6],[0,2,5,6],[2,3,5,6],[1,4,5,6],[3,4,5,6]]
def missingA : Complex := [[0,1,2],[0,1,4],[0,1,6],[0,2,3],[0,2,5],
  [0,5,6],[1,3,4],[1,3,6],[2,3,4],[2,4,5]]
def missingB : Complex := [[0,1,2],[0,1,4],[0,2,3],[0,3,4],[0,3,6],
  [0,4,5],[1,2,5],[1,2,6],[1,3,6],[2,4,5]]
def idxAB : List Nat := [9,8,2,7,4,0,5,1,6,3]
def idxBA : List Nat := [9,8,7,6,1,4,5,2,0,3]
def signAB : List Int := [1,-1,1,-1,1,-1,1,1,-1,-1]
def signBA : List Int := [1,-1,-1,1,1,1,-1,1,1,-1]

def subset (a b : Simplex) : Bool := a.all b.contains
def incident (F : Complex) (s : Simplex) : Nat := (F.filter (subset s)).length
def choose (k : Nat) (l : List Nat) : List Simplex :=
  match k,l with
  | 0,_ => [[]]
  | _+1,[] => []
  | k+1,x::xs => (choose k xs).map (x::·) ++ choose (k+1) xs

def shellOrderA : List Nat := [0,1,2,5,9,7,6,8,4,3]
def shellOrderB : List Nat := [0,2,1,4,9,7,8,5,6,3]
def shellStep (old : Complex) (t : Simplex) : Bool :=
  let shared := (choose 3 t).filter (fun s => incident old s > 0)
  if old.isEmpty then true else
    decide (0 < shared.length ∧ shared.length < 4) &&
    shared.all (fun s => incident old s == 1) &&
    old.all (fun u => let m := t.filter u.contains
      m.isEmpty || shared.any (subset m))
def shellCheck (F : Complex) (order : List Nat) : Bool :=
  (order.foldl (fun (old,ok) i => (F[i]!::old,ok && shellStep old F[i]!)) ([],true)).2

def validPerm (p : List Nat) : Bool := p.length == 10 && (List.range 10).all p.contains

theorem shellA : validPerm shellOrderA = true ∧ shellCheck A shellOrderA = true := by decide
theorem shellB : validPerm shellOrderB = true ∧ shellCheck B shellOrderB = true := by decide

def edgeList := choose 2 (List.range 7)
def triList := choose 3 (List.range 7)
theorem completeEdges : ∀ b : Bool, edgeList.all (fun e => incident (if b then B else A) e > 0) = true := by decide
def actualTriangles (F : Complex) := triList.filter (fun t => incident F t > 0)
theorem compTriangles : triList.filter (fun t => incident A t == 0) = missingA ∧
  triList.filter (fun t => incident B t == 0) = missingB ∧
  (actualTriangles A).length = 25 ∧ (actualTriangles B).length = 25 := by decide

def coeff (t s : Simplex) : Int := (List.range t.length).foldl (fun z i =>
  if t.eraseIdx i == s then z + (if i % 2 == 0 then 1 else -1) else z) 0
def signedGram (t u : Simplex) : Int := (List.range t.length).foldl (fun z i =>
  z + (if i % 2 == 0 then 1 else -1) * coeff u (t.eraseIdx i)) 0

theorem permAB : validPerm idxAB = true ∧ signAB.length = 10 ∧ signAB.all (fun x => x == 1 || x == -1) = true := by decide
theorem permBA : validPerm idxBA = true ∧ signBA.length = 10 ∧ signBA.all (fun x => x == 1 || x == -1) = true := by decide

theorem swapAB : ∀ i j : Fin 10,
  (if i == j then 7 else 0) - signedGram missingA[i.val]! missingA[j.val]! =
  signAB[i.val]! * signAB[j.val]! * signedGram B[idxAB[i.val]!]! B[idxAB[j.val]!]! := by decide
theorem swapBA : ∀ i j : Fin 10,
  (if i == j then 7 else 0) - signedGram missingB[i.val]! missingB[j.val]! =
  signBA[i.val]! * signBA[j.val]! * signedGram A[idxBA[i.val]!]! A[idxBA[j.val]!]! := by decide

-- Exact complete-2-skeleton identity on all 21 oriented edges.
def edgeDown (e f : Simplex) : Int := signedGram e f
def edgeUp (e f : Simplex) : Int := triList.foldl (fun z t => z + coeff t e * coeff t f) 0
theorem completeIdentity : ∀ i j : Fin 21,
  edgeDown edgeList[i.val]! edgeList[j.val]! + edgeUp edgeList[i.val]! edgeList[j.val]! =
  if i == j then 7 else 0 := by decide

-- Trace of unsigned facet adjacency cubed counts ordered 3-cycles.
def complement7 (t : Simplex) : Simplex := (List.range 7).filter (fun v => !t.contains v)
def swap56 (v : Nat) : Nat := if v == 5 then 6 else if v == 6 then 5 else v
def alexImage (t : Simplex) : Simplex := (complement7 t).map swap56

theorem alexDualA : ∀ t ∈ missingA, ∃ u ∈ B, (alexImage t).Perm u := by decide
theorem alexDualB : ∀ t ∈ missingB, ∃ u ∈ A, (alexImage t).Perm u := by decide

def simplexOfMask (m : Nat) : Simplex := (List.range 7).filter (fun v => (m / (2^v)) % 2 == 1)
def allSubsets7 : List Simplex := (List.range 128).map simplexOfMask
def isFaceOf (F : Complex) (s : Simplex) : Bool := F.any (fun t => subset s t)
def isDualFaceOf (F : Complex) (s : Simplex) : Bool := !(isFaceOf F (complement7 s))
def isMaximalDualFaceOf (F : Complex) (s : Simplex) : Bool :=
  isDualFaceOf F s && (List.range 7).all (fun v => s.contains v || !(isDualFaceOf F (s ++ [v])))
def dualFacetsOf (F : Complex) : List Simplex := allSubsets7.filter (isMaximalDualFaceOf F)
def sortSimplex (s : Simplex) : Simplex := (List.range 7).filter s.contains
def dualFacetsImage (F : Complex) : List Simplex := (dualFacetsOf F).map (fun t => sortSimplex (t.map swap56))

theorem fullAlexDualA : (dualFacetsImage A).Perm B := by decide
theorem fullAlexDualB : (dualFacetsImage B).Perm A := by decide

def dualAdj (F : Complex) (i j : Nat) : Nat :=
  if i != j && (F[i]!.filter F[j]!.contains).length == 3 then 1 else 0
def triTrace (F : Complex) : Nat := (List.range 10).foldl (fun s i =>
  (List.range 10).foldl (fun s j =>
    (List.range 10).foldl (fun s k => s + dualAdj F i j * dualAdj F j k * dualAdj F k i) s) s) 0
theorem noniso : triTrace A = 18 ∧ triTrace B = 12 := by decide

#print axioms shellA
#print axioms shellB
#print axioms completeEdges
#print axioms compTriangles
#print axioms permAB
#print axioms permBA
#print axioms swapAB
#print axioms swapBA
#print axioms completeIdentity
#print axioms noniso
#print axioms alexDualA
#print axioms alexDualB
#print axioms fullAlexDualA
#print axioms fullAlexDualB
end HodgeSeven65
