import Lean

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option warningAsError true

namespace RibbonReview133

abbrev Fr := Nat × Nat

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def mul (a b : Fr) : Fr := (a.1*b.1,a.2*b.2)
def subOne (a : Fr) : Fr := (a.2-a.1,a.2)
def le (a b : Fr) : Bool := decide (a.1*b.2 ≤ b.1*a.2)
def lt (a b : Fr) : Bool := decide (a.1*b.2 < b.1*a.2)

def pUpper (n : Nat) : Fr := (n^n*100000^n,fac n*271828^n)
def edge (u v : Nat) : Fr :=
  (v*fac (u+v)*u^u*v^v,fac u*fac v*(u+v)^(u+v+1))
def upper (u v tail : Nat) : Fr := if v == tail then pUpper u else edge u v

def reserve : Nat → Fr
  | 1 => (1,2)
  | 2 => (3,8)
  | 3 => (5,16)
  | 4 => (9,32)
  | _ => (1,4)

def categoryOK : Bool := (List.range 5).all fun i => (List.range 5).all fun j =>
  let u := i+1
  let v := j+1
  if u == 1 && v == 1 then
    le (upper u v 5) (1,4) && le (1,4) (upper u v 5)
  else le (upper u v 5) (mul (983,1000) (mul (reserve u) (subOne (reserve v))))

theorem category_reserves : categoryOK = true := by decide

theorem exponential_lower :
  271828*fac 9 < 100000*((List.range 10).map fun i => fac 9 / fac i).foldl (·+·) 0 := by decide

-- Original and stronger constant gates, with actual finite-B inflation.
theorem original_edge_slack : lt (mul (401,400) (983,1000)) (79,80) = true := by decide

theorem strengthened_edge_slack_three : lt (mul (181,180) (983,1000)) (89,90) = true := by decide

theorem strengthened_edge_slack_four : lt (mul (321,320) (983,1000)) (79,80) = true := by decide

-- x <= (385/256) delta, delta <= 1/128.  The bound e^x <= 1/(1-x)
-- gives an excess at most (49280/32383)delta, strictly less than (8/5)delta.
theorem trapezoid_inflation_gate : lt (49280,32383) (8,5) = true := by decide

theorem original_one_cut : lt (mul (mul (2,1) (201,200)) (pUpper 1)) (4,5) = true := by decide

theorem strengthened_one_cut : lt (mul (mul (2,1) (81,80)) (pUpper 1)) (7,8) = true := by decide

def tailFactor (infl : Fr) (n : Nat) : Fr := mul (mul (301,25) infl) (pUpper n)
def tailProd (infl : Fr) (n : Nat) : Fr := ((List.range n).map fun i => tailFactor infl (i+10)).foldl mul (1,1)

theorem original_tail : (List.range 16).all (fun n => lt (tailProd (401,400) n) (13,1)) = true := by decide

theorem strengthened_tail : (List.range 16).all (fun n => lt (tailProd (181,180) n) (15,1)) = true := by decide

theorem original_tail_factor : lt (tailFactor (401,400) 25) (1,1) = true := by decide

theorem strengthened_tail_factor : lt (tailFactor (181,180) 25) (1,1) = true := by decide

-- S_r counts odd subsets of the r labelled boundaries with weight 2^|C|.
def debtSum (r : Nat) : Nat := if r % 2 == 0 then (3^r-1)/2 else (3^r+1)/2

-- Z_j = a1/den, Z_(j-1) = a0/(den/prevDen).
-- For next edge e=n/d, the numerator over den*d is d*a1-n*prevDen*a0.
-- This avoids relying on truncating subtraction: strict positivity is checked.
-- rho is independently a product of the pref-merge upper ratios.
def debtTree (infl cap terminalCap : Fr) : Nat → Nat → Nat → Nat → Nat → Nat → Nat → Nat → Nat → Nat → Bool
  | fuel, r, last, pref, a0, a1, prevDen, den, rhoN, rhoD =>
    let target := if r == 9 then terminalCap else cap
    let valid := if r < 2 then true else decide (a1 > 0) &&
      lt (rhoN*den*debtSum r,rhoD*a1) cap &&
      lt (rhoN*den*debtSum r,rhoD*a1) target
    valid && match fuel with
    | 0 => true
    | f+1 => (List.range 3).all fun i =>
      let v := i+1
      let e := mul infl (upper last v 3)
      let p := mul infl (upper pref v 3)
      let lhs := e.2*a1
      let rhs := e.1*prevDen*a0
      decide (rhs < lhs) && debtTree infl cap terminalCap f (r+1) v (pref+v)
        a1 (lhs-rhs) e.2 (den*e.2) (rhoN*p.1) (rhoD*p.2)

-- The depth-three tree is kernel-checked here. Larger depth is separately
-- replayed by the exact independent Python checker; no native axiom is used.
theorem original_small_tree : (List.range 3).all (fun i =>
    debtTree (401,400) (4,5) (1,39) 3 0 (i+1) (i+1) 1 1 1 1 1 1) = true := by decide

theorem strengthened_small_tree : (List.range 3).all (fun i =>
    debtTree (181,180) (7,8) (1,30) 3 0 (i+1) (i+1) 1 1 1 1 1 1) = true := by decide

-- The generic rational matching recurrence, independent of concrete weights.
theorem matching_step (x y c d e : Rat) (hx : 0 ≤ x)
    (hd : 0 ≤ 1-d) (hprev : c*x ≤ y) (hedge : e ≤ c*(1-d)) :
    d*y ≤ y-e*x := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hedge hx
  have h2 := Rat.mul_le_mul_of_nonneg_left hprev hd
  have h3 : e*x ≤ (1-d)*y := by
    apply Rat.le_trans h1
    rw [Rat.mul_comm c (1-d), Rat.mul_assoc]
    exact h2
  apply Rat.le_sub_iff.mpr
  calc
    d*y + e*x ≤ d*y + (1-d)*y := Rat.add_le_add_left.mpr h3
    _ = (d + (1-d))*y := (Rat.add_mul d (1-d) y).symm
    _ = y := by rw [Rat.add_comm d (1-d), Rat.sub_add_cancel, Rat.one_mul]

-- Every critical singleton adjacent pair has sufficient reserve:
-- after multiplying out the denominator, j(j+1) <= m².
theorem singleton_position (m j : Nat) (hj : j+1 ≤ m) : j*(j+1) ≤ m*m := by
  exact Nat.mul_le_mul (by omega) hj

-- This is the exponent comparison in the stronger integer conductor.
theorem conductor_exponent (m : Nat) (hm : 2 ≤ m) : 3*(m*m)+10*m+7 < 32*(m*m) := by
  have h : m ≤ m*m := by
    have h' := Nat.mul_le_mul_left m (show 1 ≤ m by omega)
    simpa using h'
  have h2 : 2 ≤ m*m := Nat.le_trans hm h
  omega

#print axioms category_reserves
#print axioms exponential_lower
#print axioms original_edge_slack
#print axioms strengthened_edge_slack_three
#print axioms strengthened_edge_slack_four
#print axioms trapezoid_inflation_gate
#print axioms original_one_cut
#print axioms strengthened_one_cut
#print axioms original_tail
#print axioms strengthened_tail
#print axioms original_tail_factor
#print axioms strengthened_tail_factor
#print axioms original_small_tree
#print axioms strengthened_small_tree
#print axioms matching_step
#print axioms singleton_position
#print axioms conductor_exponent

end RibbonReview133
