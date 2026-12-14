abbrev Edge := Nat × Nat

def edge (a b : Nat) : Edge := if a <= b then (a,b) else (b,a)
def allEdges : List Edge := [edge 0 1, edge 0 2, edge 0 3, edge 0 4, edge 0 5, edge 0 6, edge 1 2, edge 1 3, edge 1 4, edge 1 5, edge 1 6, edge 2 3, edge 2 4, edge 2 5, edge 2 6, edge 3 4, edge 3 5, edge 3 6, edge 4 5, edge 4 6, edge 5 6]
def countEdge (es : List Edge) (e : Edge) : Nat := (es.filter fun x => x == e).length
def sameEdges (xs ys : List Edge) : Bool := allEdges.all fun e => decide (countEdge xs e = countEdge ys e)
def shares (e1 e2 : Edge) : Bool :=
  e1.1 == e2.1 || e1.1 == e2.2 || e1.2 == e2.1 || e1.2 == e2.2
def allCrossShare (rs bs : List Edge) : Bool := rs.all fun r => bs.all fun b => shares r b

def R : List Edge := [edge 0 1, edge 1 2, edge 2 3, edge 3 4, edge 4 5, edge 5 6, edge 0 6]
def B2 : List Edge := [edge 0 1, edge 1 2, edge 2 6, edge 4 6, edge 4 5, edge 3 5, edge 0 3]
def B3 : List Edge := [edge 0 1, edge 1 3, edge 2 3, edge 2 4, edge 4 6, edge 5 6, edge 0 5]

def B2Common : List Edge := [edge 0 1, edge 1 2, edge 4 5]
def B2AR : List Edge := [edge 0 6, edge 2 3]
def B2AB : List Edge := [edge 0 3, edge 2 6]
def B2BR : List Edge := [edge 3 4, edge 5 6]
def B2BB : List Edge := [edge 3 5, edge 4 6]
def B2Mix1 : List Edge := [edge 0 1, edge 1 2, edge 2 3, edge 3 5, edge 4 5, edge 4 6, edge 0 6]
def B2Mix2 : List Edge := [edge 0 1, edge 1 2, edge 2 6, edge 5 6, edge 4 5, edge 3 4, edge 0 3]

def B3Common : List Edge := [edge 0 1, edge 2 3, edge 5 6]
def B3AR : List Edge := [edge 0 6, edge 4 5]
def B3AB : List Edge := [edge 0 5, edge 4 6]
def B3BR : List Edge := [edge 1 2, edge 3 4]
def B3BB : List Edge := [edge 1 3, edge 2 4]
def B3Mix1 : List Edge := [edge 0 1, edge 2 3, edge 5 6, edge 0 6, edge 4 5, edge 1 3, edge 2 4]
def B3Mix2 : List Edge := [edge 0 1, edge 2 3, edge 5 6, edge 0 5, edge 4 6, edge 1 2, edge 3 4]

theorem B2_all_four_choices_are_Hamilton :
  sameEdges (B2Common ++ B2AR ++ B2BR) R = true ∧
  sameEdges (B2Common ++ B2AB ++ B2BB) B2 = true ∧
  sameEdges (B2Common ++ B2AR ++ B2BB) B2Mix1 = true ∧
  sameEdges (B2Common ++ B2AB ++ B2BR) B2Mix2 = true := by decide

theorem B2_parts_all_opposite_pairs_share_sites :
  allCrossShare B2AR B2AB = true ∧ allCrossShare B2BR B2BB = true := by decide

theorem B3_all_four_choices_are_Hamilton :
  sameEdges (B3Common ++ B3AR ++ B3BR) R = true ∧
  sameEdges (B3Common ++ B3AB ++ B3BB) B3 = true ∧
  sameEdges (B3Common ++ B3AR ++ B3BB) B3Mix1 = true ∧
  sameEdges (B3Common ++ B3AB ++ B3BR) B3Mix2 = true := by decide

theorem B3_parts_all_opposite_pairs_share_sites :
  allCrossShare B3AR B3AB = true ∧ allCrossShare B3BR B3BB = true := by decide

#print axioms B2_all_four_choices_are_Hamilton
#print axioms B2_parts_all_opposite_pairs_share_sites
#print axioms B3_all_four_choices_are_Hamilton
#print axioms B3_parts_all_opposite_pairs_share_sites
