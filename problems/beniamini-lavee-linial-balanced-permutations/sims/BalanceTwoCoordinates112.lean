import Std

namespace BalanceTwoCoordinates112

def dot (a b : List Int) : Int := (a.zip b).foldl (fun s p => s + p.1 * p.2) 0
def K : List Int := [-8,-9,-10,-11,-12,-13,1,-7]
def A : List Int := [1,1,1,1,1,1,3,3]
def Y : List Int := [-8,3,-5,-7,6,4,1,2]
def B : List Int := [-2,1,0,0,0,0,0,1]

theorem moment_table : dot K K = 729 ∧ dot K A = -81 ∧ dot A A = 24 ∧
    dot K Y = 27 ∧ dot K B = 0 ∧ dot A Y = 2 ∧ dot A B = 2 := by decide

def b2 (x : Rat) : Rat := x * (x-1)/2
def b4 (x : Rat) : Rat := x * (x-1)*(x-2)*(x-3)/24

theorem grid_base (m : Rat) :
    b4 (m*m)/24 - b4 (m+1)*b4 (m+2) = (m^4-m^2)/288 := by
  simp [b4]
  grind

theorem raw_delta (m u v : Rat) :
    2*((b2 ((m+1)/2+u)-b2 ((m+1)/2-u)) *
      (b2 (m/2+v)-b2 (m/2-v)) - ((m-1)/2+u)*((m-1)/2-u)) =
    2*m*(m-1)*u*v+2*u^2-(m-1)^2/2 := by
  simp [b2]
  grind

theorem aggregate_delta (m : Rat) :
    2*m*(m-1)*(m^2/576+m/576+1) + 2*(m^2-3*m+6) - 4*(m-1)^2 - 8 =
    (m^4-m^2)/288 := by grind

-- A swap pair is represented by its original orientation, and the 2+2
-- macro-order determines whether the target requires both ascents or both descents.
def target (want a b : Bool) : Int := if a == want && b == want then 1 else 0

theorem interaction (want a b : Bool) :
    target want (!a) (!b) - target want (!a) b - target want a (!b) + target want a b =
      if a == b then 1 else -1 := by cases want <;> cases a <;> cases b <;> decide

theorem aggregate_interaction (r : Rat) : 2*b2 r-r^2 = -r := by simp [b2]; grind

#print axioms moment_table
#print axioms grid_base
#print axioms raw_delta
#print axioms aggregate_delta
#print axioms interaction
#print axioms aggregate_interaction
end BalanceTwoCoordinates112
