import Std

namespace MedialCompressionMixing16

def ib (b : Bool) : Int := if b then 1 else 0

def shared (q : Int) (vzero wzero same good : Bool) : Int :=
  if same then 2*q else if vzero && wzero then 0 else
  if vzero || wzero then 2 else if good then 4 else 1

theorem good_identity (q : Int) (vzero wzero same good : Bool)
    (hs : same = true -> vzero = true /\ wzero = true)
    (hg : good = true -> vzero = false /\ wzero = false) :
    3 * ib good = shared q vzero wzero same good - 1 - ib vzero - ib wzero
      + 3 * ib (vzero && wzero) - 2*q*ib same := by
  cases vzero <;> cases wzero <;> cases same <;> cases good <;>
    simp_all [shared, ib] <;> omega

theorem group_pair_bound (a r : Int) (h : r <= a \/ a+1 <= r) :
    (r-a)*(r-a-1) >= 0 := by
  rcases h with h | h
  · have h1 : r-a <= 0 := by omega
    have h2 : r-a-1 <= 0 := by omega
    exact Int.mul_nonneg_of_nonpos_of_nonpos h1 h2
  · have h1 : 0 <= r-a := by omega
    have h2 : 0 <= r-a-1 := by omega
    exact Int.mul_nonneg h1 h2

theorem sqrt_lower : (433 : Nat)^2 < 3*250^2 := by decide

theorem x_lower : (69 : Nat)*625 < 866*50 := by decide

theorem x_upper : (791 : Nat)^2*2 > 5*500^2 := by decide

theorem case_one : (162764081276229 : Nat)*250 > 9*1953125000000000 := by decide

theorem case_two : (1276303 : Nat)*1000 > 161*7812500 := by decide

theorem case_three : (280115493869 : Nat)*1000 > 491*512000000000 := by decide

#print axioms good_identity
#print axioms group_pair_bound
#print axioms sqrt_lower
#print axioms x_lower
#print axioms x_upper
#print axioms case_one
#print axioms case_two
#print axioms case_three
end MedialCompressionMixing16
