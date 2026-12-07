import Std

set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace GapOneCounter65

-- F_2[X]/(X^9 + X^4 + 1), coefficient encoding, X represented by 2.
def xt (x : Nat) : Nat :=
  let t := x <<< 1
  if t >= 512 then t ^^^ 529 else t

def powers : Nat → Nat → List Nat
  | 0, _ => []
  | n+1, x => x :: powers n (xt x)

def fieldPowers := powers 511 1

theorem fieldCertificate : fieldPowers.foldl (fun z x => z ||| (1 <<< x)) 0 = (1 <<< 512) - 2 := by decide

-- Multiplication by the only needed field constants (all have degree <= 3).
def smallMul (u x : Nat) : Nat :=
  (if u % 2 = 1 then x else 0) ^^^
  (if (u >>> 1) % 2 = 1 then xt x else 0) ^^^
  (if (u >>> 2) % 2 = 1 then xt (xt x) else 0) ^^^
  (if (u >>> 3) % 2 = 1 then xt (xt (xt x)) else 0)

def span : List Nat → List Nat
  | [] => [0]
  | b::bs => let s := span bs; s ++ s.map (fun x => x ^^^ b)

-- Every T of dimension 4 containing {1,X} has unique basis (1,2,a,b)
-- with a,b the two smallest nonzero elements of T intersect {x : x mod 4=0}.
def canonical (a b : Nat) : Bool :=
  0 < a && a < b && b < 512 && a % 4 == 0 && b % 4 == 0 && b < (a ^^^ b)

def blockPairs (k : Nat) : List (Nat × Nat) :=
  (List.range 4).flatMap (fun i =>
    let a := 4*(4*k+i)
    (List.range 128).filterMap (fun j =>
      let b := 4*j
      if canonical a b then some (a,b) else none))

def tBasis (a b : Nat) : List Nat := [1,2,a,b]
def vBasis : List Nat := [1,2,8]

-- For each of six other 2-dimensional subspaces of V, the two nonzero
-- scaled copies of T must intersect, or both columns can be matched exactly.
def planePairs : List (Nat × Nat) := [(1,8),(1,10),(2,8),(2,9),(3,8),(3,9)]
-- Row-major 4x3 masks.  Their nine coordinate functionals span B.
def coordMasks (a b : Nat) : List Nat :=
  let p := ((tBasis a b).flatMap (fun x => vBasis.map (fun v => smallMul v x)))
  (List.range 9).map (fun k =>
    (p.zipIdx).foldl (fun acc (x,i) => acc + (((x >>> k) % 2) <<< i)) 0)

-- Binary echelon reduction.  Entries (pivot, row) are decreasing by pivot.
def insertRow : List (Nat × Nat) → Nat → List (Nat × Nat)
  | [], x => if x = 0 then [] else [(x.log2,x)]
  | (p,b)::bs, x =>
    if x = 0 then (p,b)::bs
    else if x.log2 > p then (x.log2,x)::(p,b)::bs
    else if (x >>> p) % 2 = 1 then (p,b)::insertRow bs (x ^^^ b)
    else (p,b)::insertRow bs x

def echelon (l : List Nat) : List (Nat × Nat) := l.foldl insertRow []
def reduce (basis : List (Nat × Nat)) (x : Nat) : Nat :=
  basis.foldl (fun y (p,b) => if (y >>> p) % 2 = 1 then y ^^^ b else y) x

-- uT and vT are disjoint iff their eight spanning vectors are independent.
def disjointPlane (a b : Nat) (uv : Nat × Nat) : Bool :=
  let (u,v) := uv
  let ts := tBasis a b
  (echelon (ts.map (smallMul u) ++ ts.map (smallMul v))).length == 8

def compatible (a b : Nat) : Bool := !(planePairs.any (disjointPlane a b))

def rankOneMasks : List Nat :=
  0 :: (List.range 15).flatMap (fun u => (List.range 7).map (fun v =>
    (List.range 4).foldl (fun x i => if ((u+1) >>> i) % 2 = 1 then x + ((v+1) <<< (3*i)) else x) 0))

def distinct : List Nat → List Nat
  | [] => []
  | a::as => let ds := distinct as; if ds.contains a then ds else a::ds

-- There are exactly 2^(12-rank B) distinct quotient classes; if rank-one
-- representatives hit that many, every 4x3 matrix is B plus rank <= 1.
def covered (a b : Nat) : Bool :=
  let bs := echelon (coordMasks a b)
  let rs := distinct (rankOneMasks.map (reduce bs))
  rs.length == 2^(12-bs.length)

def checkPair (ab : Nat × Nat) : Bool :=
  let (a,b) := ab
  !compatible a b || covered a b

def checkBlock (k : Nat) : Bool := (blockPairs k).all checkPair
theorem block0 : checkBlock 0 = true := by decide
#check block0
theorem block1 : checkBlock 1 = true := by decide
#check block1
theorem block2 : checkBlock 2 = true := by decide
#check block2
theorem block3 : checkBlock 3 = true := by decide
#check block3
theorem block4 : checkBlock 4 = true := by decide
#check block4
theorem block5 : checkBlock 5 = true := by decide
#check block5
theorem block6 : checkBlock 6 = true := by decide
#check block6
theorem block7 : checkBlock 7 = true := by decide
#check block7
theorem block8 : checkBlock 8 = true := by decide
#check block8
theorem block9 : checkBlock 9 = true := by decide
#check block9
theorem block10 : checkBlock 10 = true := by decide
#check block10
theorem block11 : checkBlock 11 = true := by decide
#check block11
theorem block12 : checkBlock 12 = true := by decide
#check block12
theorem block13 : checkBlock 13 = true := by decide
#check block13
theorem block14 : checkBlock 14 = true := by decide
#check block14
theorem block15 : checkBlock 15 = true := by decide
#check block15
theorem block16 : checkBlock 16 = true := by decide
#check block16
theorem block17 : checkBlock 17 = true := by decide
#check block17
theorem block18 : checkBlock 18 = true := by decide
#check block18
theorem block19 : checkBlock 19 = true := by decide
#check block19
theorem block20 : checkBlock 20 = true := by decide
#check block20
theorem block21 : checkBlock 21 = true := by decide
#check block21
theorem block22 : checkBlock 22 = true := by decide
#check block22
theorem block23 : checkBlock 23 = true := by decide
#check block23
theorem block24 : checkBlock 24 = true := by decide
#check block24
theorem block25 : checkBlock 25 = true := by decide
#check block25
theorem block26 : checkBlock 26 = true := by decide
#check block26
theorem block27 : checkBlock 27 = true := by decide
#check block27
theorem block28 : checkBlock 28 = true := by decide
#check block28
theorem block29 : checkBlock 29 = true := by decide
#check block29
theorem block30 : checkBlock 30 = true := by decide
#check block30
theorem block31 : checkBlock 31 = true := by decide
#check block31
def allPairs : List (Nat × Nat) := (List.range 32).flatMap blockPairs
theorem totalPairs : allPairs.length = 2667 := by decide
theorem allBlocks : (List.range 32).all checkBlock = true := by
  simp only [List.range_succ, List.all_append, List.all_cons, List.all_nil, block0, block1, block2, block3, block4, block5, block6, block7, block8, block9, block10, block11, block12, block13, block14, block15, block16, block17, block18, block19, block20, block21, block22, block23, block24, block25, block26, block27, block28, block29, block30, block31, Bool.and_true, Bool.true_and]
#print axioms fieldCertificate
#print axioms allBlocks
end GapOneCounter65
