import Std

-- All numbers are weights of the four binary words 00,01,10,11
-- after prepending/appending no symbol, 0, or 1.  Motzkin excursions
-- [1,1,2,4,9]; x=[1,4,16,320,6400], y=[1,1,1,1,1].
def motzWeight (w : List Bool) : Nat := Id.run do
  let mut run := 0
  let mut ones := 0
  let mut weight := 1
  let f := #[1,1,2,4,9]
  for b in w do
    if b then
      weight := weight * f[run]!
      run := 0
      ones := ones + 1
    else
      run := run + 1
  return weight * f[run]! * (#[1,4,16,320,6400] : Array Nat)[ones]!

def middleWords : List (List Bool) := [[false,false],[false,true],[true,false],[true,true]]
def m (a b : List Bool) : Int := Int.ofNat ((middleWords.map (fun w => motzWeight (a ++ w ++ b))).sum)

def det3 (a b c d e f : Int) : Int := a*d*f+2*b*c*e-a*e*e-d*c*c-f*b*b

theorem matrix_exact :
  m [] [] = 26 ∧ m [] [false] = 32 ∧ m [] [true] = 360 ∧
  m [false] [false] = 41 ∧ m [false] [true] = 384 ∧ m [true] [true] = 7072 := by decide

theorem negative_determinant :
  det3 (m [] []) (m [] [false]) (m [] [true]) (m [false] [false])
    (m [false] [true]) (m [true] [true]) = -3072 := by decide

-- Coefficient at q^2 of (1+q)(4*4+5*2*q+3*2*q^2+4*q^3) -
-- (2*2+2*q+2*q^2)^2, with x=y=(1,1,2,4,...).
theorem negative_coefficient : (5*2+3*2 : Int) - (4*2*2+4) = -4 := by decide

#print axioms matrix_exact
#print axioms negative_determinant
#print axioms negative_coefficient
