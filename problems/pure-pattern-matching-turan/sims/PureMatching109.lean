import Lean
namespace PureMatching109
abbrev Edge := Nat × Nat

def verts (n : Nat) : List Nat := (List.range n).map (·+1)
def pattern (k kind : Nat) (u : List Nat) : List Edge :=
  (List.range k).map fun i =>
    if kind == 0 then (u[i]!,u[k+i]!)
    else if kind == 1 then (u[i]!,u[2*k-1-i]!)
    else (u[2*i]!,u[2*i+1]!)

def hit (D es : List Edge) : Bool := es.any fun e => D.contains e
def priorDel : List Edge :=
  [(1,2),(1,3),(1,4),(3,8),(3,9),(4,8),(4,9),(8,11),(9,11),(10,11)]
def omitVert (n h : Nat) : List Nat := (verts n).filter (· != h)

theorem priorDel_valid :
    priorDel.Nodup ∧ priorDel.length = 10 ∧
    priorDel.all (fun e => 1 ≤ e.1 ∧ e.1 < e.2 ∧ e.2 ≤ 11) = true := by decide +kernel

theorem prior_all_patterns :
    (verts 11).all (fun h => [0,1,2].all fun p =>
      hit priorDel (pattern 5 p (omitVert 11 h))) = true := by decide +kernel

theorem prior_excess : 11*10/2-priorDel.length = 45 ∧ 4*11 < 45 := by decide +kernel

def q41Del : List Edge := [(2,5)]
theorem q41_pure_absent :
    [0,1].all (fun p => hit q41Del (pattern 3 p (verts 6))) = true := by decide +kernel

def NSpack : List (List Edge) :=
  [[(1,4),(2,5),(3,6)],[(1,5),(2,6),(3,4)],[(1,6),(2,4),(3,5)]]

def endpoints (es : List Edge) : List Nat :=
    es.flatMap fun e => [e.1,e.2]

theorem q41_NS_pack :
    NSpack.length = 3 ∧ NSpack.flatten.Nodup ∧
    NSpack.all (fun es => es.length = 3 ∧ (endpoints es).Nodup ∧
      es.all (fun e => 1 ≤ e.1 ∧ e.1 ≤ 3 ∧ 4 ≤ e.2 ∧ e.2 ≤ 6) = true) = true := by decide +kernel

theorem q41_gap : 6*5/2-q41Del.length = 14 ∧ 14 > 6*5/2-NSpack.length := by decide +kernel

#print axioms priorDel_valid
#print axioms prior_all_patterns
#print axioms prior_excess
#print axioms q41_pure_absent
#print axioms q41_NS_pack
#print axioms q41_gap
end PureMatching109
