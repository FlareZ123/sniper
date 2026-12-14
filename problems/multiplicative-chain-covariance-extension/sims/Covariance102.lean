import Std

namespace Covariance102

def idx (N : Nat) : List Nat :=
  (List.range N).flatMap fun t => [2 * 6^t, 3 * 6^t]

def a3 : List Int := [1,0,-1,-1,0,2,1,-1]
def b3 : List Int := [0,1,1,-1,-2,0,1,1]

def a2 : List Int :=
  [2839714,0,-3758445,2004504,3163972,-4716480,-572220,5650528,
   -1615629,-3941280,2186850,1811536]
def b2 : List Int :=
  [0,2839714,-2004504,-3758445,4716480,3163972,-5650528,-572220,
   3941280,-1615629,-1811536,2186850]

def doubled3 (q : Nat) : Int :=
  if q = 1 then 2 else if q = 4 then -1 else if q = 6 || q = 9 then 1 else 0

def doubled2 (q : Nat) : Int :=
  if q = 1 then 2 else if q = 4 || q = 6 then 1 else 0

def pairs (N : Nat) : List (Nat × Nat) :=
  (List.range N).flatMap fun i => (List.range N).map fun j => (i,j)

def pairCoeff (a b : List Int) (ij : Nat × Nat) : Int :=
  a[ij.1]! * a[ij.2]! + b[ij.1]! * b[ij.2]!

def comparable (ns : List Nat) (ij : Nat × Nat) : Bool :=
  let x := ns[ij.1]!
  let y := ns[ij.2]!
  max x y % min x y == 0

def cancel (ns : List Nat) (a b : List Int) : Bool :=
  (pairs ns.length).all fun ij => comparable ns ij || pairCoeff a b ij == 0

def value (ns : List Nat) (a b : List Int) (c : Nat → Int) : Int :=
  ((pairs ns.length).map fun ij =>
    if comparable ns ij then
      let x := ns[ij.1]!
      let y := ns[ij.2]!
      pairCoeff a b ij * c (max x y / min x y)
    else 0).sum

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem three_missing_cancel : cancel (idx 4) a3 b3 = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem two_missing_cancel : cancel (idx 6) a2 b2 = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem three_doubled_sum : value (idx 4) a3 b3 doubled3 = -4 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem two_doubled_sum : value (idx 6) a2 b2 doubled2 = -8 * 17^9 := by decide

theorem three_negative : value (idx 4) a3 b3 doubled3 < 0 := by
  rw [three_doubled_sum]
  decide

theorem two_negative : value (idx 6) a2 b2 doubled2 < 0 := by
  rw [two_doubled_sum]
  decide

-- Rational arithmetic underlying the two-support phase witness.
theorem phase_unit : (15 : Int)^2 + 8^2 = 17^2 := by decide
theorem phase_projection : (2 : Int)*15+8 = 38 := by decide
theorem weights_square : (([2,3,4,4,3,2] : List Int).map (fun h => h*h)).sum = 58 := by decide
theorem weights_adjacent : (2*3+3*4+4*4+4*3+3*2 : Int) = 52 := by decide
theorem variance_numerator : (2*58*17-2*19*52 : Int) = -4 := by decide

-- Polynomial identities for the independent quadratic norm formula.
theorem quadratic_expansion (x y s t u : Rat) :
  (x*t*u + y*s)^2 + t^2*(1-u^2) + (y*t*u - x*s)^2 =
  (x^2+y^2)*(t^2*u^2+s^2)+t^2*(1-u^2) := by grind

theorem quadratic_param_identity (x y s t u : Rat)
    (h1 : x^2+y^2=1) (h2 : s^2+t^2=1) :
  (x*t*u + y*s)^2 + t^2*(1-u^2) + (y*t*u - x*s)^2 = 1 := by
  calc
    _ = (x^2+y^2)*(t^2*u^2+s^2)+t^2*(1-u^2) := quadratic_expansion x y s t u
    _ = s^2+t^2 := by rw [h1]; grind
    _ = 1 := h2

theorem norm_square_expansion (A B b x : Rat) :
  ((A*x+B)^2 + b^2*(1-x^2)) = (A^2-b^2)*x^2+2*A*B*x+B^2+b^2 := by grind

theorem norm_square_completion (A B b x : Rat) (D : Rat) (h : D=b^2-A^2) :
  D*((A*x+B)^2+b^2*(1-x^2))+(D*x-A*B)^2 = D*(B^2+b^2)+(A*B)^2 := by
  rw [h]
  grind

#print axioms three_missing_cancel
#print axioms two_missing_cancel
#print axioms three_doubled_sum
#print axioms two_doubled_sum
#print axioms three_negative
#print axioms two_negative
#print axioms phase_unit
#print axioms phase_projection
#print axioms weights_square
#print axioms weights_adjacent
#print axioms variance_numerator

#print axioms quadratic_expansion
#print axioms quadratic_param_identity
#print axioms norm_square_expansion
#print axioms norm_square_completion

end Covariance102
