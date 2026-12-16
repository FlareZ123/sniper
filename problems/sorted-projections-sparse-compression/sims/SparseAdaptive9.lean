import Lean

/-! Exact algebraic cores for adaptive sorted-projection direction thinning.
The real-tensor, finite signed measure, and geometric arguments are in the manuscript. -/
namespace SparseAdaptive9
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev Point := Int × Int

def X2 : List Point := [(0,0),(1,1)]
def Y2 : List Point := [(0,1),(1,0)]
def X3 : List Point := [(0,0),(1,1),(2,-1)]
def Y3 : List Point := [(0,1),(1,-1),(2,0)]
def X4 : List Point := [(0,0),(1,1),(2,-3),(3,-2)]
def Y4 : List Point := [(0,1),(2,0),(1,-2),(3,-3)]

def proj (a b : Int) (xs : List Point) : List Int :=
  xs.map fun x => a*x.1+b*x.2

def insertInt (a : Int) : List Int → List Int
  | [] => [a]
  | x :: xs => if a ≤ x then a :: x :: xs else x :: insertInt a xs

def sortInt : List Int → List Int
  | [] => []
  | x :: xs => insertInt x (sortInt xs)

def sortedProj (a b : Int) (xs : List Point) : List Int := sortInt (proj a b xs)

def moment (r : Nat) (a b : Int) (xs : List Point) : Int :=
  ((proj a b xs).map fun x => x^r).sum

-- All required rays and the unique nonzero target ray for each small gadget.
theorem gadget2 : X2.length = 2 ∧ Y2.length = 2 ∧
  sortedProj 1 0 X2 = sortedProj 1 0 Y2 ∧
  sortedProj 0 1 X2 = sortedProj 0 1 Y2 ∧
  sortedProj 1 1 X2 ≠ sortedProj 1 1 Y2 := by decide

theorem gadget3 : X3.length = 3 ∧ Y3.length = 3 ∧
  sortedProj 1 0 X3 = sortedProj 1 0 Y3 ∧
  sortedProj 0 1 X3 = sortedProj 0 1 Y3 ∧
  sortedProj 1 1 X3 = sortedProj 1 1 Y3 ∧
  sortedProj 2 1 X3 ≠ sortedProj 2 1 Y3 := by decide

theorem gadget4 : X4.length = 4 ∧ Y4.length = 4 ∧
  sortedProj 1 0 X4 = sortedProj 1 0 Y4 ∧
  sortedProj 0 1 X4 = sortedProj 0 1 Y4 ∧
  sortedProj 1 1 X4 = sortedProj 1 1 Y4 ∧
  sortedProj 2 1 X4 = sortedProj 2 1 Y4 ∧
  sortedProj 3 1 X4 ≠ sortedProj 3 1 Y4 := by decide

-- Symbolic first distinguishing power sum; these identities are universal
-- over integer directions, hence also polynomial identities over R.
theorem gadget2_moment (a b : Int) :
  moment 2 a b X2 - moment 2 a b Y2 = 2*a*b := by
  simp [moment, proj, X2, Y2]
  grind

theorem gadget3_moment (a b : Int) :
  moment 3 a b X3 - moment 3 a b Y3 = -6*a*b*(a-b) := by
  simp [moment, proj, X3, Y3]
  grind

theorem gadget4_moment (a b : Int) :
  moment 4 a b X4 - moment 4 a b Y4 = 24*a*b*(a-b)*(a-2*b) := by
  simp [moment, proj, X4, Y4]
  grind

-- Hadamard parameterization of four centered point projections.
def had (u v w : Int) : List Int := [u+v+w,u-v-w,-u+v-w,-u-v+w]
def ps (r : Nat) (xs : List Int) : Int := (xs.map fun x => x^r).sum

theorem had1 (u v w : Int) : ps 1 (had u v w) = 0 := by
  simp [ps, had]; grind

theorem had2 (u v w : Int) : ps 2 (had u v w) = 4*(u*u+v*v+w*w) := by
  simp [ps,had]; grind

theorem had3 (u v w : Int) : ps 3 (had u v w) = 24*u*v*w := by
  simp [ps,had]; grind

theorem had4 (u v w : Int) : ps 4 (had u v w) =
  4*(u^4+v^4+w^4+6*u*u*v*v+6*u*u*w*w+6*v*v*w*w) := by
  simp [ps,had]; grind

-- Two cross-pair evaluations remove all mixed cubic terms at the pair.
theorem cross_cubic (c e : Int) (h1 : c+e=0) (h2 : 4*c+2*e=0) : c=0 ∧ e=0 := by omega

-- Four factors vanish on all permitted ray ratios, and not on the target.
theorem fourth_ray_factor (a b : Int) (h : b=0 ∨ a=0 ∨ a=b ∨ a=2*b) :
  a*b*(a-b)*(a-2*b)=0 := by rcases h with h|h|h|h <;> simp [h]

theorem fourth_target : (3:Int)*1*(3-1)*(3-2*1) ≠ 0 := by decide

#print axioms gadget2
#print axioms gadget3
#print axioms gadget4
#print axioms gadget2_moment
#print axioms gadget3_moment
#print axioms gadget4_moment
#print axioms had1
#print axioms had2
#print axioms had3
#print axioms had4
#print axioms cross_cubic
#print axioms fourth_ray_factor
#print axioms fourth_target
end SparseAdaptive9
