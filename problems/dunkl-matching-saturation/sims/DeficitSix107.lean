import Std

namespace DeficitSix107

-- The denominator of each singleton-part cost is a divisor of 60.
def cost6 (a : Nat) : Nat := if 1 <= a && a <= 6 then 60 / (7-a) else 60

def load6 (n : Nat) : Nat :=
  let ds := (List.range n).foldl (fun ds i =>
    ds ++ [((List.range (i+1)).map (fun j => cost6 (j+1) + ds.getD (i-j) 60)).foldl min 60]) [0]
  ds.getD n 60

theorem load_values : (load6 9, load6 10, load6 11, load6 12) = (45,50,55,60) := by decide

-- Cross-cut estimates for deficit six; q=x+y, p<=q-13.
theorem no_twelve_cut (x y p : Int) (hx : 12 <= x) (hy : 12 <= y)
    (hp : p+13 <= x+y) : 12*p < x*y := by
  have h : 0 <= (x-12)*(y-12) := Int.mul_nonneg (by omega) (by omega)
  have he : (x-12)*(y-12) = x*y-12*(x+y)+144 := by grind
  omega

theorem hall_excess_ten (y p h : Nat) (hy : y <= 29) (hp : p+3 <= y)
    (hh : 6*h + 5*y <= 6*p) : h <= 1 := by omega

theorem hall_excess_eleven (y p h : Nat) (hy : y <= 47) (hp : p+2 <= y)
    (hh : 12*h + 11*y <= 12*p) : h <= 1 := by omega

-- At most s-1 inactive X vertices; hence l X-X factors cannot
-- accommodate all active vertices with just one per pair.
theorem active_double (s l i : Nat) (hi : i <= s-1) (hs : 1 <= s)
    (hcount : i + l >= s+l) : False := by omega

#print axioms load_values
#print axioms no_twelve_cut
#print axioms hall_excess_ten
#print axioms hall_excess_eleven
#print axioms active_double
end DeficitSix107
