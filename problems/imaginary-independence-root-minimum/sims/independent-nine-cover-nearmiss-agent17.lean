import Init

def independenceCoefficients : List Int :=
  [1,24,183,713,1883,3787,5935,7269,6978,5252,3077,1378,456,105,15,1]

def quotientStep (qs : List Int) (k : Nat) : List Int :=
  let q2 := if k < 2 then 0 else qs.getD (k - 2) 0
  let q4 := if k < 4 then 0 else qs.getD (k - 4) 0
  qs ++ [independenceCoefficients.getD k 0 - 3 * q2 - q4]

def quotientCoefficients : List Int :=
  (List.range 16).foldl quotientStep []

theorem exact_quotient_coefficients :
  quotientCoefficients = [1,24,180,641,1342,1840,1729,1108,449,88,1,6,4,-1,2,-2] := by
  decide

theorem nonzero_division_tail :
  quotientCoefficients.getD 12 0 = 4 ∧
  quotientCoefficients.getD 13 0 = -1 ∧
  quotientCoefficients.getD 14 0 = 2 ∧
  quotientCoefficients.getD 15 0 = -2 := by
  decide
