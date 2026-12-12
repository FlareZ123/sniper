import Std

set_option maxRecDepth 20000
set_option maxHeartbeats 0
set_option Elab.async false

namespace GalePinch40

def indices (n z : Nat) : List Nat := (List.range n).filter (fun i => z.testBit i)
def bits (n z : Nat) : Nat := (indices n z).length
def dropAt {a : Type} (xs : List a) (i : Nat) : List a := xs.take i ++ xs.drop (i+1)
def det3 (a b c d e f g h i : Int) : Int := a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)
def det : Nat → List (List Int) → Int
  | 0, _ => 1
  | 1, [[a]] => a
  | 2, [[a,b],[c,d]] => a*d-b*c
  | 3, [[a,b,c],[d,e,f],[g,h,i]] => det3 a b c d e f g h i
  | 4, [[a,b,c,d],[e,f,g,h],[i,j,k,l],[m,n,o,p]] =>
    a*det3 f g h j k l n o p - b*det3 e g h i k l m o p + c*det3 e f h i j l m n p - d*det3 e f g i j k m n o
  | _, _ => 0

def G : List (List Int) :=
  [[0,9,-3,7,0,-5,0,-6,0], [0,0,0,11,-6,-6,3,3,0],
   [3,0,-1,-4,0,4,0,0,-6], [-5,-3,4,0,0,0,2,0,6]]

def mat (rows cols : List Nat) : List (List Int) := rows.map fun i => cols.map fun j => (G[i]?.getD [])[j]?.getD 0

def circ (z : Nat) : Bool := Id.run do
  let cols := indices 9 z
  let s := cols.length
  if s == 0 || s > 5 then return false
  let full := (List.range 16).filter fun a => bits 4 a == s
  if full.any (fun a => det s (mat (indices 4 a) cols) != 0) then return false
  let low := (List.range 16).filter fun a => bits 4 a == s-1
  return low.any fun a =>
    let v := (List.range s).map fun i => (if i % 2 == 0 then 1 else -1) * det (s-1) (mat (indices 4 a) (dropAt cols i))
    v.all (· > 0) || v.all (· < 0)

def cs : List Nat := (List.range 512).filter circ
def deficient : List Nat := cs.filter (fun z => bits 9 z < 5)
def avoid (z : Nat) : List Nat := cs.filter (fun s => s &&& z == 0)
def union (xs : List Nat) : Nat := xs.foldl (· ||| ·) 0
def common (xs : List Nat) : Nat := xs.foldl (· &&& ·) 511
def stats (z : Nat) : Nat × Nat × Nat :=
  let a := avoid z
  (union a, bits 9 (common a), (a.filter fun s => deficient.contains s).length)
def triangleMasks : List Nat := (List.range 512).filter fun z =>
  bits 9 z == 2 && (avoid z).length == 3 && bits 9 (union (avoid z)) == 7

def block (i : Nat) : List Nat := (List.range' (32*i) 32).filter circ

theorem block0 : block 0 = [31] := by decide +kernel
theorem block1 : block 1 = [61] := by decide +kernel
theorem block2 : block 2 = [93] := by decide +kernel
theorem block3 : block 3 = [] := by decide +kernel
theorem block4 : block 4 = [151] := by decide +kernel
theorem block5 : block 5 = [182, 184] := by decide +kernel
theorem block6 : block 6 = [210, 217] := by decide +kernel
theorem block7 : block 7 = [] := by decide +kernel
theorem block8 : block 8 = [263] := by decide +kernel
theorem block9 : block 9 = [299, 313] := by decide +kernel
theorem block10 : block 10 = [337] := by decide +kernel
theorem block11 : block 11 = [355] := by decide +kernel
theorem block12 : block 12 = [] := by decide +kernel
theorem block13 : block 13 = [422, 426] := by decide +kernel
theorem block14 : block 14 = [] := by decide +kernel
theorem block15 : block 15 = [482] := by decide +kernel

theorem exactCircuits : cs = [31,61,93,151,182,184,210,217,263,299,313,337,355,422,426,482] := by
  have h : List.range 512 = (List.range 16).flatMap (fun i => List.range' (32*i) 32) := by decide +kernel
  unfold cs
  rw [h, List.filter_flatMap]
  change block 0 ++ block 1 ++ block 2 ++ block 3 ++ block 4 ++ block 5 ++ block 6 ++ block 7 ++ block 8 ++ block 9 ++ block 10 ++ block 11 ++ block 12 ++ block 13 ++ block 14 ++ block 15 ++ [] = _
  rw [block0, block1, block2, block3, block4, block5, block6, block7, block8, block9, block10, block11, block12, block13, block14, block15]
  rfl


theorem exactlyDeficient : deficient = [184,210,263,337] := by
  unfold deficient; rw [exactCircuits]; decide +kernel

theorem axisNormals : [(3,184),(2,210),(1,263),(0,337)].all (fun (i,s) => (mat [i] (indices 9 s)).all (fun r => r.all (· == 0))) = true := by decide +kernel

theorem fullRank : det 4 (mat [0,1,2,3] [0,1,2,3]) != 0 := by decide +kernel

theorem facetStats : (List.range 9).map (fun i => stats (2^i)) =
  [(510,1,2),(509,1,2),(507,0,3),(503,0,3),(495,2,1),
   (479,0,3),(447,0,2),(383,1,2),(255,1,2)] := by
  unfold stats avoid; rw [exactCircuits, exactlyDeficient]; decide +kernel

theorem exactTriangles : triangleMasks = [17,34,36,66,96,136,144,257,260,264,384] := by
  unfold triangleMasks avoid; rw [exactCircuits]; decide +kernel

theorem pinchTriangle : avoid 17 = [422,426,482] := by
  unfold avoid; rw [exactCircuits]; decide +kernel

theorem otherTrianglesDisjoint : (triangleMasks.filter (· != 17)).all (fun z => (avoid z).all (fun s => !(avoid 17).contains s)) = true := by
  rw [exactTriangles, pinchTriangle]; unfold avoid; rw [exactCircuits]; decide +kernel

theorem nineFacetCount (f1 f2 f3 f4 t n : Int)
    (h1 : f1 = 36-t) (h2 : 9-f1+f2-f3+f4=2)
    (h3 : 2*f3=5*f4) (h4 : 2*f1-3*f2+4*f3-5*f4=0)
    (h5 : n=f4-(6-t)) (ht : 0 ≤ t ∧ t ≤ 3) : n=24-t ∧ 21 ≤ n ∧ n ≤ 24 := by omega

#print axioms exactCircuits
#print axioms exactlyDeficient
#print axioms axisNormals
#print axioms fullRank
#print axioms facetStats
#print axioms exactTriangles
#print axioms pinchTriangle
#print axioms otherTrianglesDisjoint
#print axioms nineFacetCount
end GalePinch40
