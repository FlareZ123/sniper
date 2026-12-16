import GeodesicSampling18

namespace GeodesicSampling18

/-- Ceiling of a nonnegative rational quotient. -/
def ceilDiv (a b : Nat) : Nat := (a + b - 1) / b

/-- Coarse one-arm row-trace bound using only the sum of the first j layer widths. -/
def coarseOneArm (n r d j : Nat) : Nat :=
  let s := n - r
  let rowBudget := r - d + j - 1
  let markedBudget := s - (d - j - 1) + 2
  balanced j rowBudget * balanced (j + 2) markedBudget

/--
Coarse two-arm trace bound. Since w(w-1) <= w^2, weighted AM-GM gives
prod_{a<=i} w_a(w_a-1) prod_{i<a<=j} w_a
 <= 4^i (sum_{a<=j} w_a)^(i+j) / (i+j)^(i+j).
-/
def coarseTwoArm (n r d i j : Nat) : Nat :=
  let s := n - r
  let e := i + j
  let rowBudget := r - d + j - 1
  let markedBudget := s - (d - j - 1) + 2
  let numerator := 4 ^ i * rowBudget ^ e
  let denominator := e ^ e
  ceilDiv numerator denominator * balanced (e + 2) markedBudget

/-- A profile-independent upper bound on the root-deletion score. -/
def coarseWidthCap (n r d : Nat) : Nat :=
  let s := n - r
  let b := s - d + 1
  let one := (List.range d).map (fun x => coarseOneArm n r d (x + 1)) |>.sum
  let two := (List.range d).map (fun x =>
    let i := x + 1
    (List.range (d - i + 1)).map (fun y =>
      let j := i + y
      coarseTwoArm n r d i j) |>.sum) |>.sum
  1 + b + b * (b - 1) / 2 + one + two

/-- Check every high-diameter profile using the coarser AM-GM bound. -/
def coarseHighOK (n : Nat) : Bool :=
  (List.range (n / 2 - 9)).all (fun x =>
    let r := x + 10
    (List.range (r - 9)).all (fun y =>
      let d := y + 9
      coarseWidthCap n r d < target n - target (n - 1)))

end GeodesicSampling18

open GeodesicSampling18
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem coarseHigh20 : coarseHighOK 20 = true := by decide
#print axioms coarseHigh20
theorem coarseHigh21 : coarseHighOK 21 = true := by decide
#print axioms coarseHigh21
theorem coarseHigh22 : coarseHighOK 22 = true := by decide
#print axioms coarseHigh22
theorem coarseHigh23 : coarseHighOK 23 = true := by decide
#print axioms coarseHigh23
theorem coarseHigh24 : coarseHighOK 24 = true := by decide
#print axioms coarseHigh24
theorem coarseHigh25 : coarseHighOK 25 = true := by decide
#print axioms coarseHigh25
theorem coarseHigh26 : coarseHighOK 26 = true := by decide
#print axioms coarseHigh26
theorem coarseHigh27 : coarseHighOK 27 = true := by decide
#print axioms coarseHigh27
theorem coarseHigh28 : coarseHighOK 28 = true := by decide
#print axioms coarseHigh28
theorem coarseHigh29 : coarseHighOK 29 = true := by decide
#print axioms coarseHigh29
theorem coarseHigh30 : coarseHighOK 30 = true := by decide
#print axioms coarseHigh30
