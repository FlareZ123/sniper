import Std

namespace PetersenNorms
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def signs : List Int := [-1,0,1]
def vecs : Nat → List (List Int)
  | 0 => [[]]
  | n+1 => signs.flatMap (fun x => (vecs n).map (fun xs => x::xs))
def vertices : List (Nat × Nat) := [(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4)]
def edges : List (List Nat) := [[0,7,14],[0,8,13],[0,9,12],[1,5,14],[1,6,13],[1,9,11],[2,4,14],[2,6,12],[2,8,11],[3,4,13],[3,5,12],[3,7,11],[4,9,10],[5,8,10],[6,7,10]]
def feasible (E : List (List Nat)) (t : List Int) : Bool :=
  (List.range 15).all fun i => t[i]!.natAbs ≤ (E.filter (·.contains i)).length

def update (e : List Nat) (a : Int) (t : List Int) : List Int :=
  (List.range 15).map fun i => t[i]! - if e.contains i then a else 0

def dfs : List (List Nat) → List Int → List Nat
  | [], t => if t.all (· == 0) then [0] else []
  | e::es, t => signs.flatMap fun a =>
      let u := update e a t
      if feasible es u then (dfs es u).map (· + (a*a).natAbs) else []

def target (c : Int) (x : List Int) : List Int :=
  (vertices.map fun (a,b) => x[a]!+x[b]!+c) ++ x.map (fun a => -3*a-c)

def norms (c : Int) (x : List Int) : List Nat :=
    let t := target c x
    if feasible edges t then (dfs edges t).map (· + ((x.map fun a => a*a).sum+c*c).natAbs) else []

def counts (l : List Nat) (w : List Nat) : List Nat := w.map fun a => (l.filter (· == a)).length

theorem case0 : let l := norms 0 [0,0,0,0,0];
    (l.all fun w => [0,6,8].contains w) = true ∧ counts l [0,6,8] = [1,20,30] := by decide +kernel

theorem case1 : let l := norms 0 [-1,0,0,0,1];
    (l.all fun w => [8,14].contains w) = true ∧ counts l [8,14] = [1,2] := by decide +kernel

theorem case2 : let l := norms 0 [-1,-1,0,1,1];
    (l.all fun w => [16].contains w) = true ∧ counts l [16] = [1] := by decide +kernel

theorem case3 : let l := norms 1 [-1,-1,0,0,0];
    (l.all fun w => [10,12].contains w) = true ∧ counts l [10,12] = [6,9] := by decide +kernel

theorem case4 : norms 1 [-1,-1,-1,0,1] = [] := by decide +kernel

#print axioms case0
#print axioms case1
#print axioms case2
#print axioms case3
#print axioms case4
end PetersenNorms
