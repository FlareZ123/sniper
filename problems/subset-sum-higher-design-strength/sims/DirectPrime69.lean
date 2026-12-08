import Std

theorem oppositeNumerator (p N l s : Int) :
  s*(N-l-2) - (p-s)*(l-1) = s*(N-3) - p*(l-1) := by grind

theorem residualIndexMargin (h M : Int) (hh : 5 <= h) (hm : 5 <= M) :
    h*M-3 <= 2*((h-1)*(M-1)-1) := by
  have hz : 0 <= (h-2)*(M-2) - 1 := by
    have h1 : 3 <= h-2 := by omega
    have h2 : 3 <= M-2 := by omega
    have h3 := Int.mul_le_mul_of_nonneg_right h1 (by omega : 0 <= M-2)
    have h4 := Int.mul_le_mul_of_nonneg_left h2 (by omega : 0 <= (3:Int))
    omega
  have he : 2*((h-1)*(M-1)-1) - (h*M-3) = (h-2)*(M-2)-1 := by grind
  omega

example : (4^6 * 6^6 : Nat) > 720 * (5*7^5) := by decide
example : (4^4 * 24^4 : Nat) > 24 * (25*5^3*25) := by decide

def row21 : List Nat := [1,21,210,1330,5985,20349,54264,116280,203490,293930,352716,352716,293930,203490,116280,54264,20349,5985,1330,210,21,1]
def row2 : List Nat := [1,2,1]

def finiteMargin (k : Nat) : Bool :=
  let l := k/5
  let r := k%5
  let B := row21[l-1]!
  let C := row21[l-2]!
  let H := 625 * row2[k/25-1]!
  let a := Int.natAbs ((r+1 : Nat) * (B : Int) - (4-(r:Int))*(C:Int))
  decide (H < a) && (if r=4 then true else decide (H < min (r+1) (4-r)*(B+C)))

def nextRow (a : List Nat) : List Nat := List.zipWith Nat.add (0::a) (a++[0])
def pascal : Nat → List Nat
  | 0 => [1]
  | n+1 => nextRow (pascal n)

theorem rowsCorrect : pascal 21 = row21 ∧ pascal 2 = row2 := by decide
theorem finite125Margins : ((List.range 37).map (fun i => finiteMargin (25+i))).all id = true := by decide

#print axioms oppositeNumerator
#print axioms residualIndexMargin
#print axioms rowsCorrect
#print axioms finite125Margins
