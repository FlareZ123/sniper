import Std
namespace JointRunnerDirector
def defect (a b : Bool) : Nat := if a == b then 1 else 0
theorem deletion_loss (a b c : Bool) :
    defect a b + defect b c <= defect a c + 1 := by
  cases a <;> cases b <;> cases c <;> decide
theorem singleton_sign_parity (k r e : Nat) :
    (k + 1 + (r + 1) + e) % 2 = (k + r + e) % 2 := by omega
theorem double_sign_parity (k r e : Nat) :
    (k + 1 + r + (e + 1)) % 2 = (k + r + e) % 2 := by omega
def P : Nat := 3927
def Q : Nat := 1250
def L : Nat := 314159
def M : Nat := 100000
def Rnum : Nat := 8*Q*M^2 + Q*L^2 - 4*P*M^2
theorem lower_envelope_positive : 4*P*M^2 < 8*Q*M^2 + Q*L^2 := by decide
theorem strict_marginal_gap :
    P^6 * 8*Q*M^2 < Rnum * Q^6 * 1536 := by decide
theorem runner_above_bulk :
    16*Q*M^3 < L*Rnum := by decide
theorem runner_below_one :
    P^2*M < 4*L*Q^2 := by decide
theorem eta_below_one : P^4 < 192*Q^4 := by decide
theorem hs_ratio_gap : 48*M^2 < 9*L^2 := by decide
#print axioms deletion_loss
#print axioms singleton_sign_parity
#print axioms double_sign_parity
#print axioms lower_envelope_positive
#print axioms strict_marginal_gap
#print axioms runner_above_bulk
#print axioms runner_below_one
#print axioms eta_below_one
#print axioms hs_ratio_gap
end JointRunnerDirector
