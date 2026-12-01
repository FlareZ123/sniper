import Std
namespace ConnectedThresholdAgent3
abbrev Poly := List Nat
abbrev Group := Nat × Nat
def add : Poly → Poly → Poly
  | [], b => b
  | a, [] => a
  | a :: as, b :: bs => (a+b) :: add as bs
def mul : Poly → Poly → Poly
  | [], _ => []
  | a :: as, b => add (b.map (a * ·)) (0 :: mul as b)
def trim (a : Poly) : Poly := (a.reverse.dropWhile (· == 0)).reverse
def times (a b : Poly) : Poly := trim (mul a b)
def le (a b : Poly) : Bool :=
  (List.range a.length).all (fun i => a[i]! <= b[i]?.getD 0)
def Q (ls : List Nat) : Poly :=
  let (A,B) := ls.foldl (fun (A,B) l =>
    let G := List.replicate l 1
    (times A G, add (times B G) (List.replicate l 0 ++ A))) ([1],[])
  trim (add A B)
def q (g e : Nat) : Poly :=
  let a := e / g
  let b := e % g
  Q (List.replicate (g-b) (a+1) ++ List.replicate b (a+2))
def prod (gs : List Group) : Poly :=
  gs.foldl (fun f (g,e) => times f (q g e)) [1]
def target (p s : Nat) : List Group :=
  let d := p/3
  let r := p%3
  if s <= d then
    let a := p/s
    let t := p%s
    List.replicate (s-t) (a,0) ++ List.replicate t (a+1,0)
  else if s == d+1 then
    if r == 0 then List.replicate (d-1) (3,0) ++ [(3,1)]
    else if r == 1 then List.replicate (d-1) (3,0) ++ [(2,0),(2,0)]
    else List.replicate d (3,0) ++ [(2,0)]
  else
    if r == 0 then List.replicate (d-2) (3,0) ++ [(3,1),(3,1)]
    else if r == 1 then List.replicate (d-1) (3,0) ++ [(4,2)]
    else List.replicate (d-1) (3,0) ++ [(2,0),(3,1)]
def richs : List (List Group) :=
  [[],[(1,1)],[(2,1)],[(3,1)],[(3,2)],[(4,2)],[(3,1),(3,1)]]
def weight (gs : List Group) : Nat :=
  (gs.map (fun (g,e) => 3*(e+1)-g)).sum
def pSum (gs : List Group) : Nat := (gs.map Prod.fst).sum
def sSum (gs : List Group) : Nat := (gs.map (fun (_,e) => e+1)).sum
def residues : List (List Group) :=
  ([3,4,5,6] : List Nat).flatMap (fun w =>
    richs.flatMap (fun rs =>
      if weight rs <= w then
        let t := w - weight rs
        (List.range (t/2+1)).map (fun a =>
          let gs := rs ++ List.replicate a (1,0) ++ List.replicate (t-2*a) (2,0)
          gs ++ List.replicate ((5+2-pSum gs)/3) (3,0))
      else []))
def checkedResidue (gs : List Group) : Bool :=
  let p := pSum gs
  let s := sSum gs
  5 <= p && s <= p/3+2 && le (prod gs) (prod (target p s))
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem residue_certificate : residues.length = 28 ∧ residues.all checkedResidue = true := by decide
theorem exceptional_split : le (prod [(4,0),(5,5)]) (prod [(2,0),(3,1),(4,3)]) = true := by decide
theorem local_first_difference_3 :
  (prod [(3,1),(3,1),(3,1)]).take 4 = [1,9,36,81] ∧
  (prod [(3,0),(6,4)]).take 4 = [1,9,36,82] := by decide
theorem local_first_difference_2 :
  (prod [(2,0),(3,1),(3,1)]).take 4 = [1,8,27,48] ∧
  (prod [(3,0),(5,3)]).take 4 = [1,8,27,49] := by decide
theorem local_second_highest :
  prod [(4,2),(3,1)] = [1,7,22,37,33,12] ∧
  prod [(4,3),(3,0)] = [1,7,21,37,34,12] := by decide
theorem local_dominance :
  le (prod [(4,1),(3,1)]) (prod [(4,2),(3,0)]) = true ∧
  q 4 1 = prod [(2,0),(2,0)] := by decide
#print axioms residue_certificate
#print axioms exceptional_split
#print axioms local_first_difference_3
#print axioms local_first_difference_2
#print axioms local_second_highest
#print axioms local_dominance
end ConnectedThresholdAgent3
