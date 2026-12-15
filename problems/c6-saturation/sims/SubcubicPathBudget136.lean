/- Exact certificate for the subcubic length-five walk budget.
   No graph enumeration, floating-point arithmetic, or solver is used. -/
import Std

namespace SubcubicPathBudget136

inductive T where
  | a | b | c | d | e | f
  deriving DecidableEq, Repr
open T

-- (degree, number of degree-two neighbors):
-- a=(2,0), b=(2,1), c=(3,0), d=(3,1), e=(3,2), f=(3,3).
def deg : T → Int
  | a | b => 2
  | _ => 3

def k : T → Int
  | a | c => 0
  | b | d => 1
  | e => 2
  | f => 3

def i2 (u : T) : Int := if deg u = 2 then 1 else 0

-- A neighbor of a degree-two vertex has at least one degree-two
-- neighbor; a neighbor of a degree-three vertex has at least one
-- degree-three neighbor.
def legal (u v : T) : Prop :=
  i2 u ≤ k v ∧ k v ≤ deg v - (1 - i2 u)

instance legalDec (u v : T) : Decidable (legal u v) := by
  unfold legal
  infer_instance

def offset : T → T → Int
  | a, d => 4
  | d, a => -4
  | a, e => 2
  | e, a => -2
  | a, f => -2
  | f, a => 2
  | b, d => 10
  | d, b => -10
  | b, e => 8
  | e, b => -8
  | b, f => 2
  | f, b => -2
  | c, d => -4
  | d, c => 4
  | c, e => -10
  | e, c => 10
  | d, e => -6
  | e, d => 6
  | _, _ => 0

def L (v u : T) : Int := 2 * (deg v - 1) - k v + i2 u

def F (u : T) (others : List T) : Int :=
  (others.map (fun w => k w - i2 u)).sum

def q (u v : T) (others : List T) : Int :=
  F u others * L v u + offset u v

def score2 (u v w : T) : Int := q u v [w] + q u w [v]

def score3 (u v w z : T) : Int :=
  q u v [w,z] + q u w [v,z] + q u z [v,w]

theorem offset_antisymmetric (u v : T) : offset u v + offset v u = 0 := by
  cases u <;> cases v <;> decide

theorem two_neighbor_budget (u v w : T) :
    deg u = 2 → k u = i2 v + i2 w → legal u v → legal u w →
    score2 u v w ≤ 10 := by
  cases u <;> cases v <;> cases w <;> decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem three_neighbor_budget (u v w z : T) :
    deg u = 3 → k u = i2 v + i2 w + i2 z → legal u v → legal u w → legal u z →
    score3 u v w z ≤ 6 := by
  cases u <;> cases v <;> cases w <;> cases z <;> decide

-- Arithmetic after summing the vertex budgets.  b,s are the counts
-- of degree-three and degree-two vertices respectively.
theorem no_large_small_defect (n b s : Int) (hn : n ≥ 22)
    (hnbs : n = b + s) (hdefect : s ≥ b / 2 + 2)
    (heven : b % 2 = 0) (hcount : s * (n - 3) ≤ 10 * s + 6 * b) : False := by
  have hs : s ≥ 9 := by omega
  have hp : (s - 9) * (n - 7) ≥ 0 := Int.mul_nonneg (by omega) (by omega)
  have heq : s * (n - 3) = s * (n - 7) + 4 * s := by
    rw [show n - 3 = (n - 7) + 4 by omega, Int.mul_add]
    rw [Int.mul_comm s 4]
  have hex : (s - 9) * (n - 7) = s * (n - 7) - 9 * (n - 7) := by
    rw [Int.sub_mul]
  omega

end SubcubicPathBudget136

#print axioms SubcubicPathBudget136.offset_antisymmetric
#print axioms SubcubicPathBudget136.two_neighbor_budget
#print axioms SubcubicPathBudget136.three_neighbor_budget
#print axioms SubcubicPathBudget136.no_large_small_defect
