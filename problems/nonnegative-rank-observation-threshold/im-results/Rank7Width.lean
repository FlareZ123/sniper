import Std

namespace Rank7Width

/-- In a pair-cover of all 28 pairs, every non-unique pair occurs at least twice.
    Together with the bipartite upper bound for unique pairs, this is the
    necessary scalar inequality used by the high-column-first enumeration. -/
theorem pairBudget (u s cap : Nat) (hu : u ≤ 28)
    (hs : u + 2 * (28 - u) ≤ s) (hc : u ≤ cap) : 56 ≤ s + cap := by
  omega

/-- The sum of pair incidences and bipartite capacities for columns of
    degrees 2,3,4,5,6 is respectively 2,5,10,16,24 per column. -/
theorem widthAtLeastFifteen (a b c d e : Nat)
    (hm : 2*a + 3*b + 4*c + 5*d + 6*e = 34)
    (hq : 15 ≤ a+b+c+d+e) :
    2*a + 5*b + 10*c + 16*d + 24*e < 56 := by
  omega

/-- The three degree profiles at width 14 not excluded by the pair budget. -/
theorem widthFourteenProfiles (a b c d e : Nat)
    (hm : 2*a + 3*b + 4*c + 5*d + 6*e = 34)
    (hq : a+b+c+d+e = 14)
    (hb : 56 ≤ 2*a + 5*b + 10*c + 16*d + 24*e) :
    (a=12 ∧ b=0 ∧ c=1 ∧ d=0 ∧ e=1) ∨
    (a=11 ∧ b=2 ∧ c=0 ∧ d=0 ∧ e=1) ∨
    (a=12 ∧ b=0 ∧ c=0 ∧ d=2 ∧ e=0) := by
  omega

/-- Exhaustive elementary status argument for a triangle of unique row pairs. -/
theorem triangleStatus (a b c : Bool) : a=b ∨ b=c ∨ c=a := by
  cases a <;> cases b <;> cases c <;> decide

end Rank7Width

namespace Rank7Width

/-- At most S-28 distinct pairs can be repeated, since every repeated pair
    consumes at least one of the incidences beyond the 28 mandatory pairs. -/
theorem repeatedBudget (r s : Nat) (h : 28+r ≤ s) : r ≤ s-28 := by omega

theorem sixColumnWidthFourteen (r s : Nat) (hr : 6 ≤ r)
    (hs : s ≤ 33) (hcost : 28+r ≤ s) : False := by omega

/-- If two degree-five columns each require four repeated pairs, but only four
    repeated pairs exist, their repeated-pair sets must agree. Their overlap
    has exactly four pairs, impossible for an intersection of size at most 5. -/
theorem twoFiveColumns (r a b shared t : Nat)
    (hr : r ≤ 4) (ha : 4 ≤ a) (hb : 4 ≤ b)
    (hsa : shared ≤ a) (hsb : shared ≤ b)
    (hu : a+b ≤ r+shared) (har : a ≤ r) (hbr : b ≤ r)
    (ht : t ≤ 5) (hshared : shared = t*(t-1)/2) : False := by
  have h4 : shared = 4 := by omega
  have ht' : t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4 ∨ t=5 := by omega
  rcases ht' with h|h|h|h|h|h <;> subst t <;> omega

end Rank7Width
#print axioms Rank7Width.pairBudget
#print axioms Rank7Width.widthAtLeastFifteen
#print axioms Rank7Width.widthFourteenProfiles
#print axioms Rank7Width.triangleStatus
#print axioms Rank7Width.repeatedBudget
#print axioms Rank7Width.sixColumnWidthFourteen
#print axioms Rank7Width.twoFiveColumns
