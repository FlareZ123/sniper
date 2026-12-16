import Lean

/- Integer/rational endpoint gates for the all-column-centered weighted
   star exclusion. Real moments and minimization are analytic in manuscript. -/

theorem centered_square_coeffs :
    780 <= 28*28 ∧ 12000045 <= 10000*35*35 ∧
    480 <= 2*35*7 ∧ 15 <= 7*7 := by decide

theorem error_absorption : 252 + 175 + 63 < 500 := by decide

theorem wide_box_one :
    252 * 1400 * 2000000 + 315 * 10000 * 2000000 + 63 * 10000 * 1400 <
      (4 * 10000 * 1400 * 2000000) / 15 := by decide

theorem wide_box_two :
    252 * 440 * 200000 + 315 * 1000 * 200000 + 63 * 1000 * 440 <
      (17 * 1000 * 440 * 200000) / 15 := by decide

theorem heavy_box_one :
    252 * 500 + 315 * 1000 + 63 * 1000 <
      (17*1000*500)/15 := by decide

theorem heavy_box_two :
    252 * 1500 * 3000 + 315 * 10000 * 3000 + 63 * 10000 * 1500 <
      (4*10000*1500*3000)/15 := by decide

theorem rare_root_bounds :
    1400*1400 < 2000000 ∧ 440*440 < 200000 := by decide

theorem ratio_cap : 32 * 127 * 127 * 10000 < 52 * 100 * 100 * 9999 := by decide

theorem initial_center_bound :
    45*(156*10000+3*(1+10000))*20 < 16*100000000 ∧
    50+27+36 < 250 := by decide

-- Upper rational approximations to sqrt((p+7)/p) at denominator 10^7.
def up : Nat → Nat
  | 1 => 28284272
  | 2 => 21213204
  | 3 => 18257419
  | 4 => 16583124
  | 5 => 15491934
  | 6 => 14719602
  | 7 => 14142136
  | _ => 0

def radcheck (p : Nat) : Bool :=
    decide (p*(up p-1)^2 <= (p+7)*10000000^2 ∧
            (p+7)*10000000^2 < p*(up p)^2)

def margincheck (p Rnum Rden Mnum Mden rho : Nat) : Bool :=
  -- G_R(rho/1e7) < -Mnum/Mden after clearing positive denominators.
  decide (2*p*(8-p)*(Rnum-Rden)*(rho-10000000)*rho*Mden +
          Mnum*Rden*10000000*rho <
          Rnum*p*10000000^2*Mden + (8-p)*Rden*10000000*rho*Mden)

def allp : List Nat := [1,2,3,4,5,6,7]

theorem radical_brackets : allp.all radcheck = true := by decide

theorem ratio_margins :
    allp.all (fun p => margincheck p 5 4 2 5 (up p)) = true ∧
    allp.all (fun p => margincheck p 6 5 17 10 (up p)) = true ∧
    allp.all (fun p => margincheck p 1 1 59 10 (up p)) = true := by decide

theorem critical_unique_lower :
    allp.all (fun p => margincheck p 12673 10000 0 1 (up p)) = true := by decide

theorem critical_unique_upper :
    ([1,3,4,5,6,7] : List Nat).all
      (fun p => margincheck p 12674 10000 0 1 (up p)) = true ∧
    margincheck 2 12674 10000 0 1 (up 2-1) = false := by decide

#print axioms centered_square_coeffs
#print axioms error_absorption
#print axioms wide_box_one
#print axioms wide_box_two
#print axioms heavy_box_one
#print axioms heavy_box_two
#print axioms rare_root_bounds
#print axioms ratio_cap
#print axioms initial_center_bound
#print axioms radical_brackets
#print axioms ratio_margins
#print axioms critical_unique_lower
#print axioms critical_unique_upper
