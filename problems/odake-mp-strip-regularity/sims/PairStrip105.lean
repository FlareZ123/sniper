import Std

def energy (n delta : Rat) : Rat := n * (n + 1 - 2*delta)

theorem energy_span (n delta : Rat) : energy (n+1) delta - energy (n-1) delta = 2*(2*n+1-2*delta) := by
  unfold energy
  grind

theorem raising_y (n delta : Rat) :
    let e := energy n delta
    let c := n+1-2*delta
    c*(e+2-2*delta)+2*e = energy (n+1) delta*c := by
  simp [energy]
  grind

theorem raising_g (n delta : Rat) :
    2*(n+1-2*delta)+energy n delta+2*delta = energy (n+1) delta := by
  simp [energy]
  grind

theorem commutator_cancel (a b : Rat) (h1 : a+b=0) (h2 : a-b=0) : a=0 ∧ b=0 := by
  grind

-- All admissible j for the n+1 threshold correspond to j-1 for n,
-- except j=1, which cannot occur below the upper cutoff.
theorem threshold_shift (d j D : Int) (_hj : j>=2) :
    D > 2*(d+1-j)+1 ↔ D > 2*(d-(j-1))+1 := by omega

theorem first_excluded (d D : Int) (h : D < 2*d+1) : ¬ D > 2*(d+1-1)+1 := by omega

theorem reflected_pair (d T : Int) (_hd : d>=1) (h1 : T>=d+1) (h2 : T<=2*d-1) :
    0<=T-(d+1) ∧ T-d=(T-(d+1))+1 ∧ T-d<d ∧ T+1>2*(T-d)+1 := by omega

#print axioms energy_span
#print axioms raising_y
#print axioms raising_g
#print axioms commutator_cancel
#print axioms threshold_shift
#print axioms first_excluded
#print axioms reflected_pair
