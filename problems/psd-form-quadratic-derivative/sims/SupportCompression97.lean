import Std

/-! Rational coefficient and finite rank checks for Agent97's overlapping-support
positive moment and degree-eight curve reduction. The real cone, projective
curve, and matrix-rank implications are the written proof. -/
namespace SupportCompression97
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem pair_scaled (a b s t : Rat) :
  (t*a+s*b)^6+(t*a-s*b)^6 =
  2*t^6*a^6+30*t^4*s^2*a^4*b^2+30*t^2*s^4*a^2*b^4+2*s^6*b^6 := by grind

theorem binary_pair (a b : Rat) :
  30*((a^4+b^4)*(a^2+b^2)-(14/15)*(a^6+b^6)) =
  (a+b)^6+(a-b)^6 := by grind

theorem cross_budget (M alpha b T : Rat) :
  15*b^2*alpha-(T-M*b^2) = (M+15*alpha)*b^2-T := by grind

theorem strict_residual (M alpha b T : Rat)
    (h : (M+15*alpha)*b^2=1) (ht : T<1) :
    0 < 15*b^2*alpha-(T-M*b^2) := by grind

theorem atom_cost (n : Rat) : n+15*((16-n)/15)=16 := by grind

theorem mixed_cost (a b t d c : Rat) :
  a/16+b/8+t/3+(2*d+c)/16 = (3*a+6*b+16*t+6*d+3*c)/48 := by grind

def curveLower (r e : Nat) : Nat :=
  r + min e r + min e (r+1) + min e (r+2)

theorem degree8_rank6 : curveLower 6 8 = 27 ∧ 6*(6+1)/2+1 < curveLower 6 8 := by decide

theorem degree8_rank7 : curveLower 7 8 = 30 ∧ 7*(7+1)/2+1 < curveLower 7 8 := by decide

theorem degree8_rank8 : curveLower 8 8 = 32 ∧ curveLower 8 8 ≤ 8*(8+1)/2+1 := by decide

theorem curve_budget (e : Nat) (he : e ≤ 7) : 2*e+1 ≤ 16 := by omega

theorem singular_span_bound (r e : Nat) (hr : 6 ≤ r) (he : e ≤ 8) : e < 2*(r-1) := by omega

-- The actual integer planes and their 21 rank-one rows, reduced modulo 101.
def planes : List (List Int × List Int) :=
  [([-1, 0, 0, -1, 1, -1], [1, -1, -1, 1, 0, 0]),
   ([-1, -1, 1, 0, 0, 1], [-1, 0, -1, 0, -1, 0]),
   ([0, 1, -1, -1, -1, -1], [1, 1, -1, -1, 1, -1]),
   ([-1, -1, 1, 1, 0, 1], [-1, 1, -1, 0, -1, -1]),
   ([-1, -1, 1, -1, 1, -1], [0, -1, 1, 1, -1, -1]),
   ([-1, 1, -1, -1, 0, -1], [1, 1, 1, 0, -1, 1]),
   ([1, -1, 1, 0, 1, 0], [-1, -1, 1, 1, -1, -1])]

def dirs : List (List Int) := planes.flatMap fun (a,b) => [a,b,List.zipWith (·+·) a b]
def rows : List (List Nat) := dirs.map fun v =>
  (List.range 6).flatMap fun i =>
    ((List.range 6).filter (i ≤ ·)).map fun j =>
      Int.toNat ((v[i]! * v[j]!) % 101)

def inverseCols : List (List Nat) :=
  [[0, 0, 0, 0, 0, 0, 100, 100, 99, 0, 1, 100, 100, 1, 1, 0, 0, 100, 0, 100, 1],
   [0, 0, 0, 0, 0, 0, 50, 51, 0, 100, 49, 1, 0, 100, 49, 0, 0, 0, 0, 0, 0],
   [0, 50, 50, 0, 0, 0, 1, 51, 1, 1, 1, 50, 1, 1, 1, 0, 0, 0, 0, 0, 0],
   [0, 68, 34, 68, 68, 67, 24, 22, 47, 35, 13, 31, 64, 2, 30, 68, 34, 83, 67, 33, 85],
   [0, 0, 0, 0, 0, 0, 1, 100, 100, 3, 4, 99, 100, 3, 4, 0, 0, 0, 0, 0, 0],
   [0, 0, 0, 0, 0, 0, 0, 1, 1, 100, 99, 1, 1, 100, 99, 0, 0, 0, 0, 0, 0],
   [0, 67, 84, 67, 67, 17, 0, 0, 1, 34, 33, 34, 17, 50, 50, 68, 35, 84, 68, 84, 84],
   [0, 33, 67, 33, 33, 34, 77, 26, 2, 18, 41, 68, 85, 50, 75, 84, 68, 68, 85, 17, 16],
   [67, 54, 82, 62, 12, 11, 91, 100, 15, 38, 31, 98, 77, 67, 59, 12, 56, 89, 78, 5, 57],
   [1, 66, 32, 67, 15, 17, 29, 29, 4, 35, 7, 35, 22, 51, 74, 64, 32, 87, 68, 36, 82],
   [0, 66, 33, 66, 66, 68, 53, 3, 55, 85, 30, 86, 20, 50, 98, 67, 34, 34, 68, 34, 33],
   [0, 67, 54, 87, 47, 27, 76, 75, 81, 35, 40, 53, 16, 21, 57, 28, 75, 23, 27, 13, 44],
   [0, 84, 57, 74, 94, 54, 39, 39, 88, 17, 89, 58, 35, 40, 47, 54, 47, 73, 54, 78, 11],
   [0, 84, 7, 74, 94, 3, 51, 0, 61, 68, 78, 57, 84, 91, 61, 54, 47, 98, 54, 78, 37],
   [0, 59, 22, 64, 54, 74, 25, 50, 70, 17, 63, 72, 33, 81, 46, 74, 27, 27, 74, 37, 7],
   [34, 56, 11, 23, 73, 73, 60, 25, 34, 80, 89, 44, 6, 85, 44, 22, 11, 29, 56, 12, 61],
   [0, 51, 51, 0, 0, 0, 100, 0, 50, 49, 49, 1, 50, 49, 49, 0, 0, 0, 0, 0, 0],
   [0, 0, 0, 0, 0, 0, 51, 50, 50, 1, 52, 100, 50, 1, 52, 0, 0, 0, 0, 0, 0],
   [0, 2, 1, 2, 2, 100, 46, 48, 95, 96, 51, 0, 98, 99, 50, 100, 99, 0, 100, 0, 1],
   [0, 1, 0, 1, 1, 0, 11, 12, 23, 99, 38, 0, 50, 50, 63, 50, 100, 25, 50, 0, 76],
   [0, 33, 67, 33, 33, 34, 1, 1, 2, 68, 66, 68, 35, 0, 100, 34, 68, 67, 34, 67, 67]]

def dotMod (a b : List Nat) : Nat := (List.zipWith (·*·) a b).sum % 101

def identityRows : List (List Nat) := (List.range 21).map fun i =>
  (List.range 21).map fun j => if i=j then 1 else 0

theorem literal_inverse : rows.map (fun row => inverseCols.map (dotMod row)) = identityRows := by decide +kernel

theorem literal_shape : rows.length = 21 ∧ rows.all (fun r => r.length == 21) = true ∧
  inverseCols.length = 21 ∧ inverseCols.all (fun r => r.length == 21) = true := by decide +kernel

#print axioms pair_scaled
#print axioms binary_pair
#print axioms cross_budget
#print axioms strict_residual
#print axioms atom_cost
#print axioms mixed_cost
#print axioms degree8_rank6
#print axioms degree8_rank7
#print axioms degree8_rank8
#print axioms curve_budget
#print axioms singular_span_bound
#print axioms literal_inverse
#print axioms literal_shape
end SupportCompression97
