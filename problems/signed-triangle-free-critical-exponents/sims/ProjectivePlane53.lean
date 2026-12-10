import Std

namespace ProjectivePlane53

-- A cyclic (21,5,1) difference set, giving the plane of order 4.
def D : List Nat := [0,1,4,14,16]
def entry (i j : Nat) : Int := if D.contains ((j + 21 - i) % 21) then 6 else -1
def rowDot (i j : Nat) : Int := ((List.range 21).map (fun k => entry i k * entry j k)).sum

def rowSum (i : Nat) : Int := ((List.range 21).map (entry i)).sum

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_rows_orthogonal : (List.range 21).all (fun i => (List.range 21).all (fun j => rowDot i j == if i == j then 196 else 0)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_row_sums : (List.range 21).all (fun i => rowSum i == 14) = true := by decide

-- Sufficient integer comparison for 15*sqrt(6) > 8+7*sqrt(14).
theorem radical_bound : 15^2 * 6 > (8 : Nat)^2 + 7^2 * 14 + 2 * 8 * 7 * 4 := by decide

#print axioms all_rows_orthogonal
#print axioms all_row_sums
#print axioms radical_bound

end ProjectivePlane53
