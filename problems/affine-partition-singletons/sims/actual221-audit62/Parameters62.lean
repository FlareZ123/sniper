import Std
namespace A62Actual221
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def r (e H : Nat) : Nat :=
  if H >= 14 then (30-e+7)/8 else if H == 13 then (29-e+7)/8 else (24-e+7)/8
def exceptional (e H : Nat) : Nat := if e == 4 && H <= 9 then 4 else if e == 5 && H == 9 then 3 else 0
def feasible (e H R : Nat) : Bool :=
  let d := max 1 (min (H-R-exceptional e H) 16 - e - 3)
  let rr := (24-e+7)/8
  e+4 <= H && H <= 17 && R <= min H (17-H) &&
  R*(rr-1) <= H-e-4 && (17-H)*d+R*max 0 (rr-d) <= 13-e &&
  (H != 17 || e == 13)
def strengthened (e H R : Nat) : Bool :=
  let d := max 1 (min (H-R-exceptional e H) 16 - e - 3)
  feasible e H R && R*(r e H-1) <= H-e-4 && (17-H)*d+R*max 0 (r e H-d) <= 13-e
def initial : List (Nat × Nat × Nat) :=
  (List.range 10).flatMap fun k => (List.range 18).flatMap fun H =>
    (List.range 18).filterMap fun R => if feasible (k+4) H R then some (k+4,H,R) else none
def reduced : List (Nat × Nat × Nat) :=
  initial.filter fun (e,H,R) => strengthened e H R && H <= 15 && (e,H,R) != (7,15,2) && (e,H,R) != (11,15,0) && e != 6 && e != 7 && (e,H,R) != (9,13,0)
theorem initial_count : initial.length = 35 := by decide
theorem reduced_list : reduced = [(4,8,0),(4,9,0),(5,9,0),(8,12,0),(10,14,0)] := by decide
theorem pair_balance_17 : 17*351 > 4*(55*54/2) := by decide
theorem gram57 : max (36+3) (max (8*4+10+1) (max (7*4+20) (8*4+22))) < 57 := by decide
theorem weighted57 : 15*3+2*4+1 < 57 := by decide
theorem weighted_baseline : 15*5*5+2*4*4 > 20*20 := by decide
theorem centroid_four {a b c d : Int} (h1 : a+b=c+d) (h2 : a+c=b+d) : b=c := by omega
theorem six_high_rank3 : 3*18+4 < 60 := by decide
theorem six_high_rank4 : 2*18+20 < 60 := by decide
theorem H13_no_five : 2*22+12 < 59 := by decide
theorem H14_no_five : 2*22+12 < 58 := by decide
theorem H15_no_five : 2*22+11 < 57 := by decide
theorem H16_no_five : 2*22+10 < 56 := by decide
theorem H17_no_five : 2*22+10 < 55 := by decide
#print axioms initial_count
#print axioms reduced_list
#print axioms centroid_four
end A62Actual221
