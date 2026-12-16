import Std
namespace C4RookObstructions
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev Graph := List Nat
-- Fixed nine column labels suffice by the interpolation bound.
def deg (m : Nat) : Nat := ((List.range 9).filter fun j => m.testBit j).length
def edges (G : Graph) : Nat := (G.map deg).sum
def cover (G : Graph) (r c : Nat) : Bool := (List.range (2^G.length)).any fun R =>
  deg R <= r && deg ((G.zipIdx.foldl (fun u (row,i) => if R.testBit i then u else u ||| row) 0)) <= c
def minimal (G : Graph) : Bool := !cover G 2 2 &&
  (G.zipIdx.all fun (m,i) => (List.range 9).all fun j =>
    !m.testBit j || cover (G.set i (m ^^^ (2^j))) 2 2)
def templates : List Graph := [
  [1, 2, 4, 8, 16],
  [1, 2, 2, 4, 4, 8, 8],
  [1, 2, 2, 4, 8, 12],
  [1, 2, 4, 8, 14],
  [1, 2, 4, 10, 12],
  [1, 6, 10, 12],
  [1, 1, 6, 24, 24],
  [1, 1, 10, 12, 12],
  [3, 5, 10, 12],
  [5, 14, 6, 8],
  [1, 1, 1, 2, 2, 2, 4, 4, 4],
  [1, 1, 1, 2, 2, 4, 4, 6],
  [1, 1, 1, 2, 4, 6, 6],
  [1, 1, 1, 6, 6, 6],
  [1, 1, 2, 2, 4, 4, 7],
  [1, 1, 2, 2, 4, 5, 6],
  [1, 1, 2, 4, 6, 7],
  [1, 1, 2, 5, 6, 6],
  [1, 1, 6, 6, 7],
  [1, 2, 3, 4, 5, 6],
  [1, 2, 4, 7, 7],
  [1, 2, 5, 6, 7],
  [1, 3, 5, 6, 6],
  [1, 6, 7, 7],
  [3, 5, 6, 7],
  [7, 7, 7]
]
theorem exactly26 : templates.length = 26 := by decide
theorem all_minimal : templates.all minimal = true := by decide
theorem edge_bound : templates.all (fun G => edges G <= 9) = true := by decide
#print axioms exactly26
#print axioms all_minimal
#print axioms edge_bound
end C4RookObstructions
