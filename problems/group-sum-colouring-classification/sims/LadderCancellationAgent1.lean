import Std

namespace LadderCancellation

-- T is the sum of the cell lengths minus one; m is the number of cells.
def A (m : Int) := 2*m+1
def P (T m : Int) := T+m-1
def budget (T m : Int) := 2*T+4*m-1

theorem weight_sum (T m j : Int) :
    -(P T m + A m) + (j-T) + T + P T m + A m = j := by
  unfold P A; omega

theorem positive_mass (T m : Int) :
    P T m + P T m + A m = budget T m := by
  unfold P A budget; omega

theorem root_component_bounds (T m j x : Int)
    (ht : 0 ≤ T) (hm : 1 ≤ m) (hj : budget T m < j)
    (hx : -(m-1) ≤ x) (hx' : x ≤ budget T m) :
    -j < x-(P T m+A m) ∧ x-(P T m+A m) < j := by
  unfold P A budget at *; omega

-- The root component cannot omit both sentinels, or omit the B sentinel
-- while including the C sentinel, or include both sentinels.
theorem omit_both (T m b : Int) (hm : 1 ≤ m) (hb : b ≤ P T m) :
    b ≠ P T m+A m := by unfold P A at *; omega

theorem omit_b (T m b : Int) (hb : b < P T m) :
    b+A m ≠ P T m+A m := by omega

theorem include_both (T m b : Int) (hb : 0 < b) :
    b+P T m+A m ≠ P T m+A m := by omega

-- Each positive rail vertex of weight three pays for at most two
-- unpaired negative vertices of weight minus one.
theorem positive_connected (x y z : Int) (hx : 0 ≤ x)
    (hy : 0 ≤ y) (hz : 0 ≤ z) (hc : z ≤ 2*x)
    (hn : 0 < x+y) : 0 < 3*x+y-z := by omega

theorem attachment_size (T m j L : Int) :
    T+2+(3*L-1)*(j+2*(T+3*m-1)) =
    T+2+(3*L-1)*(j+2*(P T m+A m-1)) := by
  unfold P A; have h : T+3*m-1 = T+m-1+(2*m+1)-1 := by omega
  rw [h]

-- Exact base cases used for the infinite exponent ranges.
theorem base_cases :
    (3:Nat)^4 > 20*4-1 ∧
    (5:Nat)^3 > 4*3*(5+1)-1 ∧
    (7:Nat)^3 > 4*3*(7+1)-1 ∧
    (11:Nat)^2 > 4*2*(11+1)-1 ∧
    (5:Nat)^4 > 2*(5^2+5^3+5^3)+5 ∧
    (5:Nat)^5 > 2*(5^3+5^3+5^4)+5 := by decide

end LadderCancellation
#print axioms LadderCancellation.weight_sum
#print axioms LadderCancellation.positive_mass
#print axioms LadderCancellation.root_component_bounds
#print axioms LadderCancellation.omit_both
#print axioms LadderCancellation.omit_b
#print axioms LadderCancellation.include_both
#print axioms LadderCancellation.positive_connected
#print axioms LadderCancellation.attachment_size
#print axioms LadderCancellation.base_cases
