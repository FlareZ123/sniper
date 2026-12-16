import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace UnitFreeZero56

-- j-th virtual two-root moment interpolation, after j-2 and j-1.
def degreeBounds : Bool :=
  (List.range 5).all fun c0 =>
    let c := c0 + 1
    let b := 5 - c
    (List.range 8).all fun j0 =>
      let j := j0 + 3
      decide (j * (j - 2) + j * b < (17 - c) * (j - 2))

theorem interpolation_degree_bounds : degreeBounds = true := by decide

-- After p9,p10, possible growth is at most h/9 at finite places and
-- 1+p/9 at infinity; nonintegral growth has denominator at most two.
def growthBounds : Bool :=
  (List.range 5).all fun h =>
    decide (2*h < 9) && decide (2*(9+h) < 27)

theorem half_integral_growth_bounds : growthBounds = true := by decide

-- Complete the square and scale by a nonzero square, so the leading
-- coefficient is either 1 or 3. This leaves 34 normalized quadratic tests.
def isSq (v : Nat) : Bool := [0,1,2,4,8,9,13,15,16].contains (v % 17)

def squareCount (a d : Nat) : Nat :=
  ((List.range 17).filter fun s => isSq (a*(s*s+17-d))).length

def quadraticTest : Bool :=
  [1,3].all fun a =>
    (List.range 17).all fun d =>
      if a == 1 && d == 0 then squareCount a d == 17
      else decide (squareCount a d <= 10)

theorem normalized_quadratic_square_values : quadraticTest = true := by decide

def leadingClasses : Bool :=
  (List.range 16).all fun a0 =>
    let a := a0+1
    (List.range 16).any fun s0 =>
      let s := s0+1
      (s*s%17 == a) || (3*s*s%17 == a)

theorem normalized_leading_coefficients : leadingClasses = true := by decide

-- Global incidence budget: all weights 3..7 in the unit-free family are impossible.
def nonunitWeightBounds : Bool :=
  (List.range 10).all fun e =>
    (List.range 5).all fun w0 =>
      let w := w0+3
      decide (w+(18-e-w)*(12-w) > 52-4*e)

theorem exclude_weights_three_to_seven : nonunitWeightBounds = true := by decide

theorem two_large_weights : 8 + 8 > 12 := by decide
theorem one_small_weight : 9 < 12 := by decide

-- Every normal is zero-bearing, except possibly e=w=9.
def zeroBearingTest : Bool :=
  (List.range 10).all fun e =>
    (List.range 10).all fun w =>
      if e+w >= 18 then (e == 9) && (w == 9) else true

theorem zero_bearing_exception : zeroBearingTest = true := by decide

#print axioms interpolation_degree_bounds
#print axioms half_integral_growth_bounds
#print axioms normalized_quadratic_square_values
#print axioms normalized_leading_coefficients
#print axioms exclude_weights_three_to_seven
#print axioms two_large_weights
#print axioms one_small_weight
#print axioms zero_bearing_exception
end UnitFreeZero56
