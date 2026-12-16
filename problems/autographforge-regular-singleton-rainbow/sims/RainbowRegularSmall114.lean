import Std
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace RainbowRegularSmall114
abbrev V := Fin 10
def verts : List V := List.finRange 10
def leafEdges : List (Nat × Nat) :=
  [(0,1),(0,2),(0,5),(1,4),(1,6),(2,5),(2,7),(3,4),(3,5),(3,6),(4,7),(6,7)]
def adj (u v : V) : Bool :=
  if u.val < 8 then
    if v.val < 8 then leafEdges.contains (min u.val v.val, max u.val v.val)
    else v.val == 8 + u.val % 2
  else if v.val < 8 then u.val == 8 + v.val % 2
  else false
def closed (u v : V) : Bool := (u == v) || adj u v
def degree (v : V) : Nat := (verts.filter (adj v)).length
def centers (v : V) : Bool := (v == 8) || (v == 9)
def red (v : V) : Bool := (v == 1) || (v == 2)
def blue (v : V) : Bool := (v == 0) || (v == 3) || (v == 4)
def pair (a b : V) (x : V) : Bool := (x == a) || (x == b)
def rainbow (r b : V → Bool) : Bool :=
  verts.all (fun v => !(r v && b v) &&
    (r v || b v ||
      (verts.any (fun u => r u && adj u v) &&
       verts.any (fun u => b u && adj u v))))
def pairFeasible (a b c d : V) : Bool :=
  (a != b) && (c != d) && (a != c) && (a != d) && (b != c) && (b != d) &&
  verts.all (fun v => pair a b v || pair c d v ||
    ((adj a v || adj b v) && (adj c v || adj d v)))
def pairCertificate : Bool :=
  verts.all (fun a => verts.all (fun b => verts.all (fun c => verts.all (fun d =>
    !pairFeasible a b c d))))
theorem adjacency_symmetric : ∀ u v : V, adj u v = adj v u := by decide
theorem adjacency_irreflexive : ∀ u : V, adj u u = false := by decide
theorem degree_four : ∀ v : V, degree v = 4 := by decide
theorem centers_dominate : verts.all (fun v => centers v || adj 8 v || adj 9 v) = true := by decide
theorem no_disjoint_pair_labeling : pairCertificate = true := by decide
theorem weight_five : rainbow red blue = true ∧
  (verts.filter red).length + (verts.filter blue).length = 5 := by decide
def treeEdges : List (V × V) := [(1,0),(2,0),(5,0),(4,1),(6,1),(7,2),(3,5),(8,0),(9,1)]
theorem tree_certificate : treeEdges.all (fun (u,v) => adj u v) = true := by decide
#print axioms adjacency_symmetric
#print axioms adjacency_irreflexive
#print axioms degree_four
#print axioms centers_dominate
#print axioms no_disjoint_pair_labeling
#print axioms weight_five
#print axioms tree_certificate
end RainbowRegularSmall114
