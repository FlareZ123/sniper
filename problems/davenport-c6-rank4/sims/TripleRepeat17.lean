import Std

/- The analytic proof identifies cross matrices with J+I and 2I-J over F_5.
   These scalar lemmas certify their row sums, invertibility, and the symmetry
   consequence used to rule out the triple-repeated row. -/
abbrev F := Fin 5
abbrev V4 := Fin 4 → F

def sum4 (v : V4) : F := v 0 + v 1 + v 2 + v 3

def ma (v : V4) (j : Fin 4) : F := sum4 v + v j

def mb (v : V4) (j : Fin 4) : F := 2 * v j - sum4 v

-- A small reusable finite-field arithmetic identity. This is kernel checked.
theorem sum_ma (a b c d : F) :
    let v : V4 := (fun j => if j = 0 then a else if j = 1 then b else if j = 2 then c else d)
    sum4 (ma v) = 0 := by
  decide +revert

theorem sum_mb (a b c d : F) :
    let v : V4 := (fun j => if j = 0 then a else if j = 1 then b else if j = 2 then c else d)
    sum4 (mb v) = 3 * sum4 v := by
  decide +revert

theorem sum_eq_zero (s : F) (h : 3 * s = 0) : s = 0 := by
  decide +revert

theorem unit_two (s : F) (h : 2 * s = 0) : s = 0 := by
  decide +revert

theorem cross_kernel (s x : F) (hs : s = 0) (h : 2*x-s = 0) : x = 0 := by
  decide +revert

theorem cross_slope (s x : F) (hs : s = 0) :
    2*x-s = 2*(s+x) := by
  decide +revert

theorem diagonal_impossible : (1 : F) ≠ 2 * 1 := by decide

#print axioms sum_ma
#print axioms sum_mb
#print axioms sum_eq_zero
#print axioms unit_two
#print axioms cross_kernel
#print axioms cross_slope
#print axioms diagonal_impossible
