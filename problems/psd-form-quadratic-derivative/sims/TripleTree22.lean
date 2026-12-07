import Std

namespace TripleTree22

-- Exact integer arithmetic, with a fixed denominator for the transfers.
def cols : Array (List Nat) := #[
 [0], [1], [2], [3], [4], [5],
 [2,4], [1,3,5], [0,1,3,5], [1,3], [0,2,4], [0,2,4,5],
 [0,1,2,3,4], [1,2,3,4,5], [0,1,3,4,5],
 [0], [0], [1], [1], [2], [2], [3], [4], [4], [5], [5]]

def rows : List (Int × List (Nat × Int)) := [
 (10000, [(0,-5),(13,-14),(15,10),(16,10)]),
 (3815, [(1,-8),(11,-25),(17,16),(18,16)]),
 (8063, [(2,-5),(14,-14),(19,10),(20,10)]),
 (2658, [(3,0),(1,-24),(11,-25),(21,21)]),
 (3833, [(4,-8),(8,-25),(22,16),(23,16)]),
 (10000, [(5,-5),(12,-14),(24,10),(25,10)])]

def moment (i j : Nat) : Int := Int.ofNat ((cols[i]!).filter (fun a => (cols[j]!).contains a)).length

def vec (row : List (Nat × Int)) (a : Nat) : Int :=
  row.foldl (fun s (j,u) => s + if (cols[j]!).contains a then u else 0) 0

def addAt (xs : Array Int) (i : Nat) (v : Int) : Array Int := xs.set! i (xs[i]! + v)

def addRow (xs : Array Int) (r : Int × List (Nat × Int)) : Array Int :=
  let (w, row) := r
  let (c,u) := row.head!
  let norm := (List.range 6).foldl (fun s a => s + vec row a * vec row a) 0
  let dot := (cols[c]!).foldl (fun s a => s + vec row a) 0
  let ys := addAt xs c (w*(2*norm + 20*u*dot + 8*u*u*moment c c))
  row.tail.foldl (fun ys (j,b) => addAt ys j (w*(4*b*dot+8*b*b*moment c j))) ys

def initial : Array Int := rows.foldl addRow (Array.replicate 26 0)
def projected : List Int := (List.range 6).map (fun a =>
  (List.range 26).foldl (fun s j => s + if (cols[j]!).contains a then initial[j]! else 0) 0)

theorem projected_exact : projected = [-9920,-11168,-11470,-9612,-11384,-9920] := by decide +kernel

def relations : List (Nat × List Nat) := [
 (12,[10,9]), (13,[6,7]), (14,[8,4]), (11,[10,5]),
 (8,[7,0]), (7,[9,5]), (10,[6,0]), (9,[1,3]), (6,[2,4]),
 (15,[0]), (16,[0]), (17,[1]), (18,[1]), (19,[2]), (20,[2]),
 (21,[3]), (22,[4]), (23,[4]), (24,[5]), (25,[5])]

def validRelation (r : Nat × List Nat) : Bool :=
  let (j,ks) := r
  (List.range 6).all (fun a =>
    (ks.filter (fun k => (cols[k]!).contains a)).length == (if (cols[j]!).contains a then 1 else 0))
  && (List.range 6).any (fun a => !(cols[j]!).contains a)

theorem valid_relations : relations.all validRelation = true := by decide +kernel

def D : Int := 200000000

def transfer (xs : Array Int) (r : Nat × List Nat) : Array Int :=
  let (j,ks) := r
  let d := ((List.range 6).filter (fun a => !(cols[j]!).contains a)).head!
  let t := -xs[j]! - D
  let ys := addAt xs j t
  let zs := ks.foldl (fun ys k => addAt ys k (-t)) ys
  addAt zs d (15 * Int.ofNat t.natAbs / D)

def start : Array Int := initial.map (fun x => D*x)
def state (k : Nat) : Array Int := (relations.take k).foldl transfer start

theorem transfer_integral : (List.range 20).all (fun k =>
  ((state k)[(relations[k]!).1]! % D) == 0) = true := by decide +kernel

def final : Array Int := state 20

theorem auxiliary_negative : ((List.range 20).map (fun j => final[j+6]!)).all (fun v => v == -D) = true := by decide +kernel
theorem all_strict : final.toList.all (fun v => decide (v < 0)) = true := by decide +kernel
theorem singleton_margin : (List.range 6).all (fun i => decide (final[i]! < -9600*D)) = true := by decide +kernel

-- Triplicate-center optimum: use the identity in the written proof to
-- obtain the exact threshold 13/3 and the optimal coefficients.
theorem triple_center_integer (a b c s : Int) (h : a+b+c=s) :
  3*(2*s*s + 20*a*s + 8*a*a + 4*(b+c)*s + 8*(b*b+c*c)) - 26*s*s =
  4*(3*a+s)*(3*a+s) + 12*(b-c)*(b-c) := by
  subst s
  grind

#print axioms projected_exact
#print axioms valid_relations
#print axioms transfer_integral
#print axioms auxiliary_negative
#print axioms all_strict
#print axioms singleton_margin
#print axioms triple_center_integer
end TripleTree22
