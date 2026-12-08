import Std

namespace RootLeafOrbit51

def carry (u c : Nat) : Nat := u + c - 1
def occupied (u c : Nat) : Prop := 0 < u + c

theorem free_resets {u c : Nat} (h : ¬ occupied u c) : carry u c = 0 := by
  unfold occupied at h
  unfold carry
  omega

theorem selected_two_slots (c : Nat) :
    occupied 0 2 ∧ occupied (carry 0 2) c := by
  unfold occupied carry
  omega

theorem isolated_pattern :
    occupied 0 2 ∧ occupied (carry 0 2) 0 ∧
      ¬ occupied (carry (carry 0 2) 0) 0 := by
  unfold occupied carry
  decide

theorem trial_count (h r s t skipped : Nat)
    (hr : 1 ≤ r) (hc : 2 ≤ h) (ht : t + skipped = h - 2)
    (hs : skipped ≤ r - 1 + 2*s) : h ≤ t + r + 2*s + 1 := by
  omega

theorem alpha_exact : (31 : Nat)*31^2 = 29791 ∧ 70*40^2 = 112000 := by decide

theorem chernoff_certificate :
    (26 : Nat)^5 * 52^21 * 500^10 < 15^5 * 63^21 * 441^10 := by decide

theorem sqrt_three_upper : (3 : Nat)*15^2 < 26^2 := by decide

def a : Nat := 29791
def d : Nat := 112000
def expDen : Nat := 6*d^3
def expNum : Nat := expDen + 6*a*d^2 + 3*a^2*d + a^3

theorem exp_certificate :
    500*26*expNum < 441*(41*expNum - 15*expDen) := by decide

theorem final_base_certificate :
    (441 : Nat)*2000^14 < 500*1983^14 := by decide

#print axioms free_resets
#print axioms selected_two_slots
#print axioms isolated_pattern
#print axioms trial_count
#print axioms alpha_exact
#print axioms chernoff_certificate
#print axioms sqrt_three_upper
#print axioms exp_certificate
#print axioms final_base_certificate
end RootLeafOrbit51
