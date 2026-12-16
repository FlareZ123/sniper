import Std

namespace GirthSevenCore30

abbrev Pos := Fin 7
abbrev V := Fin 35

def cycAdj (a b : Pos) : Bool := b == a+1 || a == b+1
def stepTwo (a b : Pos) : Bool := b == a+2 || a == b+2
def triple (i j : Pos) : Bool := j == i || j == i+2 || j == i+5
def pair (i j : Pos) : Bool := j == i+2 || j == i+5

-- The two endpoint positions of the dominating triple are the only
-- pair at cyclic distance three among its three selected positions.
def distThree (a b : Pos) : Bool := b == a+3 || a == b+3

theorem triple_dist_three : forall (i a b : Pos),
    triple i a = true -> triple i b = true -> distThree a b = true ->
    pair i a = true /\ pair i b = true := by decide

-- If both ends of a distance-three pair are neither equal nor adjacent
-- to j, the pair is exactly {j-2,j+2}.
theorem far_pair : forall (j l : Pos),
    l+2 != j -> l+5 != j -> cycAdj (l+2) j = false ->
    cycAdj (l+5) j = false -> l=j := by decide

-- Literal 35-vertex core.  The 7 C vertices are 0..6, centers 7..13,
-- the nonboundary T vertices 14..20, and b_i^- / b_i^+ are 21+2i / 22+2i.
def c (i : Pos) : V := ⟨i.val, by omega⟩
def k (i : Pos) : V := ⟨7+i.val, by omega⟩
def t (i : Pos) : V := ⟨14+i.val, by omega⟩
def b (i : Pos) (s : Bool) : V := ⟨21+2*i.val+(if s then 1 else 0), by split <;> omega⟩

def posList : List Pos := List.finRange 7

def edgeList : List (V × V) := posList.flatMap fun i =>
  [(c i,c (i+1)), (t i,t (i+2)), (k i,t i),
   (k i,b i false), (k i,b i true),
   (b i false,c (i+5)), (b i true,c (i+2))]

def adj (u v : V) : Bool := edgeList.any fun e =>
  (u == e.1 && v == e.2) || (v == e.1 && u == e.2)

def chosen : List V := [c 5,k 0,k 4,t 1,b 2 false,b 3 false,b 5 false,b 6 false]
def selected (v : V) : Bool := chosen.contains v
def covered (v : V) : Bool := chosen.any fun u => u == v || adj u v

-- This is exactly independence and isolation of the induced graph,
-- with no assumption that the desired conclusion already holds.
theorem core_independent : forall (u v : V),
    selected u = true -> selected v = true -> adj u v = false := by decide

theorem core_isolating : forall (u v : V),
    adj u v = true -> covered u = true \/ covered v = true := by decide

theorem core_size : (List.finRange 35 |>.filter selected).length = 8 := by decide

theorem core_holes : (List.finRange 35 |>.filter (fun v => !covered v)).map Fin.val =
    [2,16,19,23,24,26,32,34] := by decide

#print axioms triple_dist_three
#print axioms far_pair
#print axioms core_independent
#print axioms core_isolating
#print axioms core_size
#print axioms core_holes
end GirthSevenCore30
