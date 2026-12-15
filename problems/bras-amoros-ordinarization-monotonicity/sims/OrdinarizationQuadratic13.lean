import Lean

/-! Exact rational audit of the sharpened m >= 13 r^2 constants.
The manuscript proves the uniform parameter bounds and the exponential-series
inequality; this file checks the resulting rational evaluations and sum. -/

def expNum (a b : Nat) := 2*b*(3*b-a) + 2*a*(3*b-a) + 3*a^2
def expDen (a b : Nat) := 2*b*(3*b-a)

theorem exp_x_bound_exact : expNum 16 205 * 122795 = 132763 * expDen 16 205 := by decide

theorem zG_exact :
    2 * 16 * 122795 + 16 * 132763 = 6053648 := by decide

theorem zB_exact :
    3 * 16 * 122795 + 16 * 132763 = 8018368 := by decide

theorem exp_zG_bound_exact :
    expNum 6053648 25172975 * 1748647681289075 =
      2224135997631427 * expDen 6053648 25172975 := by decide

theorem exp_zB_bound_exact :
    expNum 8018368 25172975 * 1699189833847075 =
      2336875478153187 * expDen 8018368 25172975 := by decide

theorem good_charge_exact :
    16 * 2224135997631427 * 358472774664260375 =
      35586175962102832 * 205 * 1748647681289075 := by decide

theorem bad_argument_exact :
    3 * 16 * 205 * 122795 + 16^2 * 132763 =
      1242290128 := by decide

theorem nongeneric_good_charge_exact :
    212 * 2336875478153187 * 1242290128 * 1797563196303028221841203125 =
      615452395417496582949642432 * 205 * 1699189833847075 * 5160459875 := by decide

theorem nongeneric_bad_charge_exact :
    424^3 * 212 * 132763 * 5196333151656225 =
      2145410926598144 * 591^3 * 205 * 122795 := by decide

-- T=13/144; the Newton polynomial and generic loss use 2*x'=8/193.
theorem newton_polynomial_exact :
    144^4 + 15 * 13 * 144^3 + 25 * 13^2 * 144^2 +
      10 * 13^3 * 144 + 13^4 = 1103050417 := by decide

theorem newton_loss_exact :
    8 * 1103050417 * 9436829184 =
      1103050417 * 193 * 131 * 144^3 := by decide

-- Exact sum of G, B, E_bad, and L.
def sumNum : Nat :=
  35586175962102832 * 1797563196303028221841203125 * 5196333151656225 * 9436829184 +
  615452395417496582949642432 * 358472774664260375 * 5196333151656225 * 9436829184 +
  2145410926598144 * 358472774664260375 * 1797563196303028221841203125 * 9436829184 +
  1103050417 * 358472774664260375 * 1797563196303028221841203125 * 5196333151656225

def sumDen : Nat :=
  358472774664260375 * 1797563196303028221841203125 * 5196333151656225 * 9436829184

theorem total_charge_exact :
    sumNum * 9009002593702828263519614238777157298466374712000000 =
      8751445323329073568051447417610551422735865648877773 * sumDen := by decide

theorem total_charge_strictly_below_one :
    8751445323329073568051447417610551422735865648877773 <
      9009002593702828263519614238777157298466374712000000 := by decide

-- The finite-r polynomial inequalities behind rho, beta, x', and q.
theorem rho_parameter_bound (r : Nat) (hr : 4 <= r) :
    205*r^2 <= 16*(13*r^2-r+1) := by
  let s := r-4
  have hs : r = s+4 := by omega
  rw [hs]
  simp [Nat.pow_succ, Nat.add_mul, Nat.mul_add]
  omega

theorem beta_parameter_bound (r : Nat) (hr : 4 <= r) :
    205*(2*r-1) <= 7*(13*r^2-r+1) := by
  let s := r-4
  have hs : r = s+4 := by omega
  rw [hs]
  simp [Nat.pow_succ, Nat.add_mul, Nat.mul_add]
  omega

theorem xprime_parameter_bound (r : Nat) (hr : 4 <= r) :
    193*r <= 4*(12*r^2+1) := by
  let s := r-4
  have hs : r = s+4 := by omega
  rw [hs]
  simp [Nat.pow_succ, Nat.add_mul, Nat.mul_add]
  omega

theorem exceptional_parameter_bound (r m : Nat) (hr : 4 <= r) (hm : 13*r^2 <= m) :
    591*2*(2*m+3*r-4) <= 424*3*(2*m+6-r^2-3*r) := by
  let s := r-4
  let t := m-13*r^2
  have hs : r = s+4 := by omega
  have ht : m = 13*r^2+t := by omega
  rw [ht, hs]
  simp [Nat.pow_succ, Nat.add_mul, Nat.mul_add]
  omega

theorem newton_factor (u t : Nat) :
    13*(12*u+t)^2 = 144*(13*u+t)*u + 168*u*t + 13*t^2 := by
  simp [Nat.pow_succ, Nat.add_mul, Nat.mul_add, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  let v := u*t
  have h1 : u*(t*156) = v*156 := by simp [v, Nat.mul_assoc]
  have h2 : u*(t*144) = v*144 := by simp [v, Nat.mul_assoc]
  have h3 : u*(t*168) = v*168 := by simp [v, Nat.mul_assoc]
  rw [h1, h2, h3]
  omega

theorem newton_parameter_bound (r a : Nat) (ha : 13*r^2 <= a) :
    144*a*r^2 <= 13*(a-r^2)^2 := by
  let t := a-13*r^2
  let u := r^2
  have ht : a = 13*u+t := by omega
  rw [ht]
  have hsub : 13*u+t-u = 12*u+t := by omega
  rw [hsub]
  have hf := newton_factor u t
  rw [hf]
  change 144 * (13*u+t) * u <= 144 * (13*u+t) * u + 168*u*t + 13*t^2
  simp [Nat.add_assoc]

theorem forbidden_pair_budget_bound (r : Nat) (hr : 4 <= r) :
    r*(r+1)+2*r-2 <= 2*r^2 := by
  let s := r-4
  have hs : r = s+4 := by omega
  rw [hs]
  simp [Nat.pow_succ, Nat.add_mul, Nat.mul_add]
  omega

theorem exponential_arguments_below_three :
    16 < 3*205 /\ 6053648 < 3*25172975 /\ 8018368 < 3*25172975 := by decide

theorem exceptional_ratio_below_one : 424 < 591 := by decide

theorem generic_tail_argument_bound : 64 < 193 := by decide

theorem rho_denominator_positive (r : Nat) (hr : 4 <= r) :
    0 < 13*r^2-r+1 := by omega

theorem xprime_denominator_positive (r : Nat) : 0 < 12*r^2+1 := by omega

theorem exceptional_denominator_positive (r m : Nat) (hr : 4 <= r) (hm : 13*r^2 <= m) :
    0 < 2*m+6-r^2-3*r := by
  let s := r-4
  let t := m-13*r^2
  have hs : r = s+4 := by omega
  have ht : m = 13*r^2+t := by omega
  rw [ht, hs]
  simp [Nat.pow_succ, Nat.add_mul, Nat.mul_add]
  omega

-- Axiom audit: the rational decision theorem is closed by computation; the
-- general parameter inequalities use only Lean's standard propext/Quot.sound.
#print axioms total_charge_strictly_below_one
#print axioms rho_parameter_bound
#print axioms beta_parameter_bound
#print axioms xprime_parameter_bound
#print axioms exceptional_parameter_bound
#print axioms newton_parameter_bound
#print axioms forbidden_pair_budget_bound
#print axioms exponential_arguments_below_three
#print axioms exceptional_ratio_below_one
#print axioms generic_tail_argument_bound
#print axioms exceptional_denominator_positive
