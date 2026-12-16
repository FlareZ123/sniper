import Lean

namespace BellGapsCritic

def gapPos (opp : Bool) : Nat := if opp then 1 else 0
def gapNeg (d : Nat) (opp : Bool) : Nat :=
  if d % 2 = (if opp then 0 else 1) then 1 else 0
def gapNonreal (d : Nat) (opp : Bool) : Nat :=
  d - (gapPos opp + gapNeg d opp)

theorem gap_degree_budget (d : Nat) (opp : Bool) (hd : 0 < d) :
    gapNonreal d opp + gapPos opp + gapNeg d opp = d := by
  cases opp <;> simp [gapNonreal, gapPos, gapNeg] <;> split <;> omega

theorem gap_real_iff (d : Nat) (opp : Bool) (hd : 0 < d) :
    gapNonreal d opp = 0 <-> Or (d = 1) (And (d = 2) (opp = true)) := by
  cases opp <;> simp [gapNonreal, gapPos, gapNeg] <;> split <;> omega

theorem gap_nonreal_even (d : Nat) (opp : Bool) (hd : 0 < d) :
    gapNonreal d opp % 2 = 0 := by
  cases opp <;> simp [gapNonreal, gapPos, gapNeg] <;> split <;> omega

theorem gap_charge (d r : Nat) (opp : Bool) (hd : 0 < d)
    (hlo : d - 1 <= r) (hpar : r % 2 = gapPos opp) :
    gapNonreal d opp + gapPos opp <= r := by
  cases opp <;> simp [gapNonreal, gapPos, gapNeg] at * <;> split <;> omega

theorem gap_charge_parity (d : Nat) (opp : Bool) (hd : 0 < d) :
    (gapNonreal d opp + gapPos opp) % 2 = gapPos opp := by
  cases opp <;> simp [gapNonreal, gapPos, gapNeg] <;> split <;> omega

theorem gap_charge_range (d : Nat) (opp : Bool) (hd : 0 < d) :
    And (d - 1 <= gapNonreal d opp + gapPos opp)
        (gapNonreal d opp + gapPos opp <= d) := by
  cases opp <;> simp [gapNonreal, gapPos, gapNeg] <;> split <;> omega

theorem gap_charge_slack_even (d r : Nat) (opp : Bool) (hd : 0 < d)
    (hlo : d - 1 <= r) (hpar : r % 2 = gapPos opp) :
    (r - (gapNonreal d opp + gapPos opp)) % 2 = 0 := by
  have h := gap_charge d r opp hd hlo hpar
  have hp := gap_charge_parity d opp hd
  omega

def bridge (n parity : Nat) : Nat := n + (if n % 2 = parity then 0 else 1)

theorem bridge_minimum (n parity r : Nat) (hp : parity <= 1)
    (hn : n <= r) (hr : r % 2 = parity) : bridge n parity <= r := by
  simp [bridge]
  split <;> omega

theorem bridge_realizes (n parity : Nat) (hp : parity <= 1) :
    And (n <= bridge n parity) ((bridge n parity) % 2 = parity) := by
  simp [bridge]
  split <;> omega

#print axioms gap_degree_budget
#print axioms gap_real_iff
#print axioms gap_nonreal_even
#print axioms gap_charge
#print axioms gap_charge_parity
#print axioms gap_charge_range
#print axioms gap_charge_slack_even
#print axioms bridge_minimum
#print axioms bridge_realizes
end BellGapsCritic
