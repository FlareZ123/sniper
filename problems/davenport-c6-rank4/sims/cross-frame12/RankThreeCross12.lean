import Std
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace RankThreeCross12

def digits (n : Nat) : List Nat := [n/125%5,n/25%5,n/5%5,n%5]
def encode (xs : List Nat) : Nat := xs.foldl (fun s x => 5*s+x) 0
def inv (x : Nat) : Nat := ([0,1,3,2,4] : List Nat)[x]!
def norm (xs : List Nat) : List Nat :=
  let c := (xs.find? (fun x => x != 0)).getD 0
  xs.map (fun x => x*inv c%5)
def perms : List (List Nat) := ((List.range 4).flatMap fun a =>
  (List.range 4).flatMap fun b => (List.range 4).flatMap fun c =>
  (List.range 4).map fun d => [a,b,c,d]).filter fun xs => xs.eraseDups.length == 4
def canonical (xs : List Nat) : Nat :=
  perms.foldl (fun k p => min k (encode (norm (p.map fun i => xs[i]!)))) 625
def allowed (n : Nat) : Bool :=
  let xs := digits n
  let w := (xs.filter (fun x => x != 0)).length
  w >= 2 && norm xs == xs && (w != 2 || xs.sum % 5 == 0)
def rels := (List.range 625).filter allowed
def canRels := rels.filter fun n => canonical (digits n) == n

theorem affine_index_permutations : perms.length = 24 := by decide
theorem admissible_relations : rels.length = 134 := by decide
theorem canonical_relations : canRels = [9,31,32,33,34,38,156,157,158,159,162,163,164,169,174,194] := by decide
def relationTripleCount : Nat :=
  canRels.foldl (fun s n =>
    let k := (rels.filter (fun j => canonical (digits j) >= n)).length
    s + k*(k+1)/2) 0
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem relation_triple_count : relationTripleCount = 50970 := by decide

/-- The seven physical cross-tensor representatives are reconstructed from
    their two-coordinate row frames, not supplied as 64 unrelated entries. -/
abbrev Row := List Nat
abbrev Shape := Row × Row × Row × List Nat
def shapes : List Shape := [
 ([1,5,5,1],[1,5,5,1],[1,5,5,1],[1,0,0,1,0,1,1,0]),
 ([1,5,8,1],[1,5,5,1],[1,5,5,1],[1,0,0,1,1,1,1,1]),
 ([1,5,6,1],[1,5,5,1],[1,5,5,1],[1,0,0,1,2,1,1,2]),
 ([1,1,5,20],[1,5,1,5],[1,5,1,5],[1,1,1,1,1,4,4,1]),
 ([1,1,5,20],[1,5,22,14],[1,5,22,14],[1,1,1,1,2,3,3,2]),
 ([1,5,19,7],[1,1,5,5],[1,1,5,5],[1,1,1,1,1,4,4,1]),
 ([1,5,10,3],[1,1,5,5],[1,1,5,5],[1,2,2,1,1,3,3,1])]
def coord (x i : Nat) := if i == 0 then x%5 else x/5%5
def cross (s : Shape) (i j k : Nat) : Nat :=
  let (a,b,c,f) := s
  ((List.range 8).map (fun h =>
    let u := h/4; let v := h/2%2; let w := h%2
    f[h]! * coord a[i]! u * coord b[j]! v * coord c[k]! w)).sum % 5

def crossGood (s : Shape) : Bool :=
  (List.range 16).all (fun n =>
    let i := n/4; let j := n%4
    cross s i j (i ^^^ j) == 1)
def crossOrbit (s : Shape) : Bool :=
  (List.range 16).all (fun n =>
    let j := n/4; let k := n%4
    ((List.range 4).map (fun h => cross s h (j ^^^ h) (k ^^^ h))).sum % 5 == 2)
theorem seven_cross_representatives_sound : shapes.all (fun s => crossGood s && crossOrbit s) = true := by decide

/-- Literal cubic evaluation for the surviving normal form. -/
def vec3 (n : Nat) : List Nat := [n%5,n/5%5,n/25%5]
def tensorEntries : List Nat := [1,4,0,0,0,1,1,0,0,0]
def sortedIndices : List (List Nat) := [[0,0,0],[0,0,1],[0,0,2],[0,1,1],[0,1,2],[0,2,2],[1,1,1],[1,1,2],[1,2,2],[2,2,2]]
def ti (i j k : Nat) : Nat :=
  ([1,4,0,4,0,0,0,0,1,4,0,0,0,1,0,0,0,0,0,0,1,0,0,0,1,0,0] : List Nat)[9*i+3*j+k]!
def tr (a b c : Nat) : Nat := ((List.range 27).map (fun n =>
  let i := n/9; let j := n/3%3; let k := n%3
  ti i j k * (vec3 a)[i]! * (vec3 b)[j]! * (vec3 c)[k]!)).sum % 5
def ys : List (List Nat) := [[17,17,23,23],[55,55,80,80],[68,68,93,93]]
def y (r i : Nat) := ys[r]![i]!
def g1 : Bool := (List.range 3).all fun r =>
  (List.range 64).all fun n =>
    let i := n/16; let j := n/4%4; let k := n%4
    !(i < j && j < k) || tr (y r i) (y r j) (y r k) == 1

def g2 : Bool := (List.range 16).all fun n =>
  let i := n/4; let j := n%4
  tr (y 0 i) (y 1 j) (y 2 (i ^^^ j)) == 1

def g3 : Bool := (List.range 16).all fun n =>
  let j := n/4; let k := n%4
  ((List.range 4).map fun h => tr (y 0 h) (y 1 (j ^^^ h)) (y 2 (k ^^^ h))).sum % 5 == 2

def ell (d i : Nat) : Nat := if i==0 || i==d then 0 else 1
def pairidx (d s : Nat) : Nat := if s==0 then 0 else if d==1 then 2 else 1

def g4 : Bool := (List.range 3).all fun r =>
  (List.range 3).all fun dd => (List.range 2).all fun s => (List.range 4).all fun k =>
    let d := dd+1; let p := (r+1)%3; let q := (r+2)%3
    let i := pairidx d s; let j := pairidx d (1 ^^^ s ^^^ ell d k)
    (tr (y p i) (y p (i ^^^ d)) (y r k) + tr (y q j) (y q (j ^^^ d)) (y r (k ^^^ d))) % 5 == 1

theorem normal_form_g1 : g1 = true := by decide
theorem normal_form_g2 : g2 = true := by decide
theorem normal_form_g3 : g3 = true := by decide
theorem normal_form_g4 : g4 = true := by decide

#print axioms affine_index_permutations
#print axioms admissible_relations
#print axioms canonical_relations
#print axioms relation_triple_count
#print axioms seven_cross_representatives_sound
#print axioms normal_form_g1
#print axioms normal_form_g2
#print axioms normal_form_g3
#print axioms normal_form_g4
end RankThreeCross12
