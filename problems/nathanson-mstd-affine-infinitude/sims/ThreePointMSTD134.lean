import Lean
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace ThreePointMSTD134

def core : List Int := [-7, -5, -4, -3, 0, 4, 5, 7]
def fiber : List Int := [0, 1, 3]
def negSet (s : List Int) : List Int := (s.map Neg.neg).eraseDups
def sumSet (s t : List Int) : List Int :=
  (s.flatMap fun x => t.map fun y => x+y).eraseDups
def diffSet (s t : List Int) : List Int :=
  (s.flatMap fun x => t.map fun y => x-y).eraseDups
def sameSet (s t : List Int) : Bool := s.all t.contains && t.all s.contains
def symDiffCount (a b : List Int) : Nat :=
  (a.filter fun x => !(b.contains x)).length +
  (b.filter fun x => !(a.contains x)).length

theorem core_card : core.length = 8 := by rfl
theorem fiber_card : fiber.length = 3 := by rfl
theorem core_sum_card : (sumSet core core).length = 26 := by decide
theorem core_diff_card : (diffSet core core).length = 25 := by decide
theorem core_mstd : (sumSet core core).length > (diffSet core core).length := by decide

theorem exact_three_point_symmetrization :
    sameSet (sumSet core fiber) (sumSet (negSet core) fiber) = true := by decide

theorem fiber_difference_in_both :
    (diffSet fiber fiber).all (sumSet core core).contains = true ∧
    (diffSet fiber fiber).all (diffSet core core).contains = true := by decide

theorem two_point_defect_is_two :
    symDiffCount (sumSet core [0, 1]) (sumSet (negSet core) [0, 1]) = 2 := by decide

def x0 : List Int := [0, 3]
def x1 : List Int := [0, 2, 3]
def y0 : List Int := [1, 2, 4]
def y1 : List Int := [1, 4]
def p012 : List Int := [0, 1, 2]
def disjoint (s t : List Int) : Bool := s.all fun x => !(t.contains x)

theorem three_point_cross_counterexample :
    sameSet (sumSet x0 p012) (sumSet x1 p012) = true ∧
    sameSet (sumSet y0 p012) (sumSet y1 p012) = true ∧
    disjoint x0 y0 = true ∧ disjoint x1 y1 = true ∧
    x1.contains 2 = true ∧ y0.contains 2 = true := by decide

theorem sum_layer_count_formula (r : Nat) :
    26 + 44*r + 13*r*(r-1) = 13*r*r + 31*r + 26 := by
  cases r with
  | zero => rfl
  | succ r => simp only [Nat.succ_sub_one, Nat.succ_mul, Nat.mul_succ, Nat.mul_comm]; omega

theorem diff_layer_count_formula (r : Nat) :
    25 + 44*r + 13*r*(r-1) = 13*r*r + 31*r + 25 := by
  cases r with
  | zero => rfl
  | succ r => simp only [Nat.succ_sub_one, Nat.succ_mul, Nat.mul_succ, Nat.mul_comm]; omega

#print axioms core_mstd
#print axioms exact_three_point_symmetrization
#print axioms fiber_difference_in_both
#print axioms three_point_cross_counterexample
#print axioms sum_layer_count_formula
#print axioms diff_layer_count_formula
end ThreePointMSTD134
