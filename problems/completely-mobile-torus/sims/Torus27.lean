import Std

namespace Torus27
abbrev Point := Nat × Nat

def cycDist (n a b : Nat) : Nat :=
  let d := max a b - min a b
  min d (n-d)

def dist (s t : Nat) (a b : Point) : Nat :=
  cycDist s a.1 b.1 + cycDist t a.2 b.2

def goodTriple (s t : Nat) (a b c : Point) : Bool :=
  let x := dist s t a b
  let y := dist s t a c
  let z := dist s t b c
  decide (x+y>z ∧ x+z>y ∧ y+z>x)

def pairs : List α → List (α × α)
  | [] => []
  | a::as => as.map (fun b => (a,b)) ++ pairs as

def compatible (s t : Nat) (p : Point) (A : List Point) : Bool :=
  !(A.contains p) && (pairs A).all (fun (a,b) => goodTriple s t p a b)

def gp (s t : Nat) : List Point → Bool
  | [] => true
  | a::as => compatible s t a as && gp s t as

def verts (s t : Nat) : List Point :=
  (List.range s).flatMap (fun x => (List.range t).map (fun y => (x,y)))

-- All k-element extensions of A, in the order of the candidate list.
-- Passing a point is always allowed; taking it filters only triples
-- involving it and a previously taken point.
def extend (s t : Nat) (A : List Point) (k : Nat) : List Point → List (List Point)
  | [] => if k == 0 then [A] else []
  | p::ps =>
    if k == 0 then [A] else
    if ps.length+1 < k then [] else
    extend s t A k ps ++
      (if compatible s t p A then extend s t (p::A) (k-1) ps else [])

def anchored (s t k : Nat) : List (List Point) :=
  extend s t [(0,0)] (k-1) ((verts s t).drop 1)

def nbr (s t d : Nat) (p : Point) : Point :=
  match d with
  | 0 => ((p.1+1)%s,p.2)
  | 1 => ((p.1+s-1)%s,p.2)
  | 2 => (p.1,(p.2+1)%t)
  | _ => (p.1,(p.2+t-1)%t)

def moveExists (s t d : Nat) (A : List Point) : Bool :=
  A.any (fun p => compatible s t (nbr s t d p) (A.erase p))

def axes (s t : Nat) (A : List Point) : Nat :=
  (if moveExists s t 0 A || moveExists s t 1 A then 1 else 0) +
  (if moveExists s t 2 A || moveExists s t 3 A then 2 else 0)

def counts (s t k : Nat) : List Nat :=
  let M := (anchored s t k).map (axes s t)
  (List.range 4).map (fun d => (M.filter (· == d)).length)

-- Independent direct enumeration. Compiled native_decide, not a fully
-- kernel-only formalization of the infinite classification.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem thinThree : ([4,6,8,10,12].map (fun s => counts s 3 6)) =
  [[0,0,0,0],[2,0,0,0],[0,18,0,0],[0,84,0,0],[0,276,0,0]] := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem thinSix : ([4,6,8,10,12].map (fun s => counts s 6 6)) =
  [[0,0,0,0],[8,0,0,0],[0,84,0,0],[0,408,0,0],[0,1352,0,0]] := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exceptions : [(4,3,4),(5,3,5),(6,4,5),(6,5,6)].map (fun (s,t,k) => counts s t k) =
  [[4,0,6,0],[0,0,10,0],[0,50,0,0],[0,0,30,0]] := by native_decide
#print axioms thinThree
#print axioms thinSix
#print axioms exceptions
end Torus27
