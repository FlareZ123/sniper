import Std

-- Integer polynomial 90 Omega(S_14,t), in ascending coefficient order.
def starCoeffs : List Int := [0,105,0,-691,0,1365,0,-1287,0,715,0,-273,0,105,45,6]

def chooseInt : Nat → Nat → Int
  | _,0 => 1
  | 0,_+1 => 0
  | n+1,k+1 => chooseInt n k + chooseInt n (k+1)

def coeff (i : Nat) : Int := starCoeffs[i]?.getD 0

def shiftMinusOneCoeff (j : Nat) : Int :=
  ((List.range 16).map (fun i => if j ≤ i then coeff i * chooseInt i j * (-1 : Int)^(i-j) else 0)).sum

def differenceCoeffs : List Int :=
  (List.range 16).map (fun j => coeff j - shiftMinusOneCoeff j)

def homogenizedValue (x y : Int) : Int :=
  ((List.range 16).map (fun i => coeff i * x^i * y^(15-i))).sum

theorem star_difference_identity : differenceCoeffs = (List.replicate 14 0 ++ [90,0]) := by decide
theorem star_zero : coeff 0 = 0 := by decide
theorem star_at_one : starCoeffs.sum = 90 := by decide
theorem star_derivative_at_one : ((List.range 16).map (fun i => Int.ofNat i * coeff i)).sum = 1365 := by decide
theorem normalized_derivative_positive : (1365 : Int) - 15*90 = 15 := by decide
theorem explicit_violation : homogenizedValue 101 100 > 90 * (101 : Int)^15 := by decide

#print axioms star_difference_identity
#print axioms star_zero
#print axioms star_at_one
#print axioms star_derivative_at_one
#print axioms normalized_derivative_positive
#print axioms explicit_violation
