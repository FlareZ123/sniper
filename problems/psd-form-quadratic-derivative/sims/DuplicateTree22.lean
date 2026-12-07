import Std

namespace DuplicateTree22

-- Only integer arithmetic for the displayed finite certificate is formalized.

def cols : Array (List Nat) := #[
 [0], [1], [2], [3], [4], [5], [6], [7], [8], [9],
 [0,1,2,3,4], [0,1], [2,3,4], [3,4], [5,6,7,8,9], [5,6], [7,8,9], [8,9],
 [1], [2], [3], [4], [5], [6], [7], [8], [9]]

def rows : List (Int × List (Nat × Int)) := [
 (882, [(0,431),(11,383),(12,-966),(14,-1000)]),
 (758, [(1,43),(12,-931),(14,-973),(18,1000)]),
 (845, [(2,4),(13,-980),(14,-1000),(19,993)]),
 (1000, [(3,13),(11,-904),(14,-1000),(20,968)]),
 (1000, [(4,13),(11,-904),(14,-1000),(21,968)]),
 (922, [(5,43),(10,-973),(16,-931),(22,1000)]),
 (922, [(6,43),(10,-973),(16,-931),(23,1000)]),
 (849, [(7,39),(10,-1000),(15,-994),(24,982)]),
 (895, [(8,21),(10,-968),(15,-1000),(25,969)]),
 (895, [(9,21),(10,-968),(15,-1000),(26,969)])]

def moment (i j : Nat) : Int := Int.ofNat ((cols[i]!).filter (fun a => (cols[j]!).contains a)).length

def vec (row : List (Nat × Int)) (a : Nat) : Int :=
  row.foldl (fun s (j,u) => s + if (cols[j]!).contains a then u else 0) 0

def addAt (xs : Array Int) (i : Nat) (v : Int) : Array Int := xs.set! i (xs[i]! + v)

def addRow (xs : Array Int) (r : Int × List (Nat × Int)) : Array Int :=
  let (w, row) := r
  let (c,u) := row.head!
  let norm := (List.range 10).foldl (fun s a => s + vec row a * vec row a) 0
  let dot := (cols[c]!).foldl (fun s a => s + vec row a) 0
  let ys := addAt xs c (w*(2*norm + 20*u*dot + 8*u*u*moment c c))
  row.tail.foldl (fun ys (j,b) => addAt ys j (w*(4*b*dot+8*b*b*moment c j))) ys

def initial : Array Int := rows.foldl addRow (Array.replicate 27 0)
def projected : List Int := (List.range 10).map (fun a =>
  (List.range 27).foldl (fun s j => s + if (cols[j]!).contains a then initial[j]! else 0) 0)

theorem projected_exact : projected =
 [-88716076,-89084636,-77168002,-90503592,-90503592,-108561380,-108561380,-72498010,-75650336,-75650336] := by decide +kernel

def relations : List (Nat × List Nat) := [
 (10,[11,12]), (14,[15,16]), (12,[2,13]), (16,[7,17]),
 (11,[0,1]), (13,[3,4]), (15,[5,6]), (17,[8,9])] ++ (List.range 9).map (fun i => (18+i,[i+1]))

def validRelation (r : Nat × List Nat) : Bool :=
  let (j,ks) := r
  (List.range 10).all (fun a =>
    (ks.filter (fun k => (cols[k]!).contains a)).length == (if (cols[j]!).contains a then 1 else 0))
  && (List.range 10).any (fun a => !(cols[j]!).contains a)

theorem valid_relations : relations.all validRelation = true := by decide +kernel

def D : Int := 200000000

def transfer (xs : Array Int) (r : Nat × List Nat) : Array Int :=
  let (j,ks) := r
  let d := ((List.range 10).filter (fun a => !(cols[j]!).contains a)).head!
  let t := -xs[j]! - D
  let ys := addAt xs j t
  let zs := ks.foldl (fun ys k => addAt ys k (-t)) ys
  addAt zs d (15 * Int.ofNat t.natAbs / D)

def final : Array Int := relations.foldl transfer (initial.map (fun x => D*x))

theorem auxiliary_negative : ((List.range 17).map (fun j => final[j+10]!)).all (fun v => v == -D) = true := by decide +kernel
theorem all_strict : final.toList.all (fun v => decide (v < 0)) = true := by decide +kernel
theorem singleton_margin : (List.range 10).all (fun i => decide (final[i]! < -70000000*D)) = true := by decide +kernel

#print axioms projected_exact
#print axioms valid_relations
#print axioms auxiliary_negative
#print axioms all_strict
#print axioms singleton_margin
end DuplicateTree22
