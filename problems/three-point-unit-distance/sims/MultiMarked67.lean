import Std

-- The small-support region m <= c*M^2 makes the m term in the
-- per-support incidence estimate dominate both nonlinear terms.
theorem multi67_small_region (u : Rat) (h : 0 < u) :
    7*(2*u)-17*u < 0 ∧ 2*u-2*u=0 := by grind

-- Global rich-curve counts intersect the sphere and core estimates
-- at m=M^(4/3) and q=M^(12/11), respectively.
theorem multi67_crossovers :
    (6:Rat)/(7/2+1)=4/3 ∧ (7:Rat)/2*(4/3)=14/3 ∧
    (6:Rat)/(9/2+1)=12/11 ∧ (9:Rat)/2*(12/11)=54/11 := by grind

theorem multi67_balance :
    (4:Rat)+27/83-9*(17/83)=206/83 ∧
    (4:Rat)-(14/3)*(27/83)=206/83 ∧
    (12:Rat)/5+2/5*(17/83)=206/83 ∧
    (77:Rat)/31-206/83=5/2573 ∧
    (1924:Rat)/775-206/83=42/64325 := by grind

-- Small-support sphere, degenerate sphere, and plane slack.
theorem multi67_small_slack :
    (4:Rat)-(54/11)*(27/83)<206/83 ∧
    (3:Rat)-2*(27/83)<206/83 ∧
    (1:Rat)+7/10<206/83 ∧ (2:Rat)<206/83 := by grind

-- Large support region m,q >= c*M^2: monotone terms evaluated at M^2.
theorem multi67_large_slack :
    (4:Rat)-7*(27/83)<206/83 ∧
    (4:Rat)-9*(27/83)<206/83 ∧
    (3:Rat)-4*(27/83)<206/83 ∧
    (4:Rat)+7/2*(7/10)-17*(27/83)<206/83 ∧
    (2:Rat)+7*(7/10)-17*(27/83)<206/83 ∧
    (2:Rat)+7/10-2*(27/83)<206/83 ∧
    (4:Rat)+5/2*(7/10)-17*(27/83)<206/83 ∧
    (3:Rat)+5*(7/10)-17*(27/83)<206/83 ∧
    (3:Rat)-3*(27/83)<206/83 ∧
    (3:Rat)-2*(27/83)<206/83 := by
  repeat' apply And.intro
  all_goals grind

theorem multi67_other_slack :
    (37:Rat)/13-7/13*(7/10)<206/83 ∧
    (7:Rat)/3-(7/10)/3<206/83 ∧
    (3:Rat)-7/10<206/83 ∧
    (34:Rat)/15+14/15*(17/83)=204/83 ∧ (204:Rat)/83<206/83 ∧
    (3:Rat)-3*(17/83)<206/83 ∧ (369:Rat)/197<206/83 ∧
    (17:Rat)/83<1/4 := by
  repeat' apply And.intro
  all_goals grind

#print axioms multi67_small_region
#print axioms multi67_crossovers
#print axioms multi67_balance
#print axioms multi67_small_slack
#print axioms multi67_large_slack
#print axioms multi67_other_slack
