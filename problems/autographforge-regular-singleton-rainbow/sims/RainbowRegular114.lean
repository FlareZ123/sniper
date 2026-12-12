import Std
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace RainbowRegular114
abbrev V := Fin 20
def verts : List V := List.finRange 20
def offsets : List Nat := [1,2,3,8,10,15,16,17]
def adj (u v : V) : Bool :=
  if u.val < 18 then
    if v.val < 18 then offsets.contains ((v.val + 18 - u.val) % 18)
    else v.val == 18 + u.val % 2
  else if v.val < 18 then u.val == 18 + v.val % 2
  else false
def closed (u v : V) : Bool := (u == v) || adj u v
def degree (v : V) : Nat := (verts.filter (adj v)).length
def commonClosed (u v : V) : Nat :=
  (verts.filter (fun x => closed u x && closed v x)).length
def center0 : V := 18
def center1 : V := 19
def centers (v : V) : Bool := (v == center0) || (v == center1)
def blue (v : V) : Bool := (v == 0) || (v == 4) || (v == 10)
def dominates (p : V → Bool) : Bool :=
  verts.all (fun v => verts.any (fun u => p u && closed u v))
def rainbow (r b : V → Bool) : Bool :=
  verts.all (fun v => !(r v && b v) &&
    (r v || b v ||
      (verts.any (fun u => r u && adj u v) &&
       verts.any (fun u => b u && adj u v))))
def nearDomPair (u v : V) : Bool :=
  (verts.filter (fun x => closed u x || closed v x)).length >= 18
theorem adjacency_symmetric : ∀ u v : V, adj u v = adj v u := by decide
theorem adjacency_irreflexive : ∀ u : V, adj u u = false := by decide
theorem degree_nine : ∀ v : V, degree v = 9 := by decide
theorem closed_size_ten : ∀ v : V, (verts.filter (closed v)).length = 10 := by decide
theorem centers_dominate : dominates centers = true := by decide
theorem centers_disjoint_neighborhoods : commonClosed center0 center1 = 0 := by decide
theorem pair_intersection_bound : ∀ u v : V,
    u ≠ v → ¬ (centers u = true ∧ centers v = true) → commonClosed u v ≥ 3 := by decide
theorem unique_near_dom_pair : ∀ u v : V,
    nearDomPair u v = true → centers u = true ∧ centers v = true ∧ u ≠ v := by decide
theorem rainbow_five : rainbow centers blue = true := by decide
theorem rainbow_five_weight : (verts.filter centers).length + (verts.filter blue).length = 5 := by decide
def romanLabel (v : V) : Nat := if centers v then 2 else 0
def romanValid : Bool := verts.all (fun v =>
  romanLabel v <= 2 &&
    (romanLabel v != 0 || verts.any (fun u => adj u v && romanLabel u == 2)))
theorem roman_four : romanValid = true ∧ (verts.map romanLabel).sum = 4 := by decide
def pathStep (i : Fin 17) : Bool := adj (Fin.castLE (by decide : 17 ≤ 20) i)
  ⟨i.val + 1, by omega⟩
theorem leaf_chain : ∀ i : Fin 17, pathStep i = true := by decide
theorem centers_attached : adj center0 0 = true ∧ adj center1 1 = true := by decide
#print axioms adjacency_symmetric
#print axioms adjacency_irreflexive
#print axioms degree_nine
#print axioms closed_size_ten
#print axioms centers_dominate
#print axioms centers_disjoint_neighborhoods
#print axioms pair_intersection_bound
#print axioms unique_near_dom_pair
#print axioms rainbow_five
#print axioms rainbow_five_weight
#print axioms roman_four
#print axioms leaf_chain
#print axioms centers_attached
end RainbowRegular114
