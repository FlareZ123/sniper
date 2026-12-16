import Std

/- Exact scalar certificates for the outer-region argument. The analytic
   Sturm, integration and winding arguments are separate from these checks. -/
namespace FiskOrder4Outer38

def polyLo (a b : Nat) : Nat :=
  4 * 1000^6 + 6*a^4*1000^2 - (5*b^2*1000^4 + b^6)

def polyPositive (a b : Nat) : Bool :=
  5*b^2*1000^4 + b^6 < 4*1000^6 + 6*a^4*1000^2

def boxOne (a : Nat) : Bool :=
  let b := a+1
  polyPositive a b &&
  1024*(1000^2+b^2)^10 < (2*a)^5*(polyLo a b)^2*50^2*1000^3

def boxTwo (a : Nat) : Bool :=
  let b := a+1
  polyPositive a b &&
  1024*(1000^2+b^2)^10 < (2*a)^4*(1000^2-b^2)*(polyLo a b)^2*72^2*1000^2

-- The rational grid covers r in [2/5,1] and [19/100,42/100].
theorem first_grid : (List.range 600).all (fun i => boxOne (400+i)) = true := by decide +kernel
theorem second_grid : (List.range 230).all (fun i => boxTwo (190+i)) = true := by decide +kernel

-- Remaining exact scalar comparisons (rational, not floating-point).
theorem scalar_bounds :
    (408 : Rat)^2 > 50^3 ∧
    (3 : Rat)^2 * (1 - 9 / 408^2) > (299/100)^2 ∧
    5/(4*50 : Rat) + 5/12 < 45/100 ∧
    (71/12 : Rat) < (19/10)*(314/100) ∧
    (4/5 : Rat)*(22/7) < 254/100 ∧
    (1 - 1/50 : Rat) > (49/51)^2 ∧
    (51/100 : Rat)/(3 : Rat) = 17/100 ∧
    (8/5 : Rat)*(22/7)/2 = 88/35 ∧
    (8/5 : Rat)*(22/28+1) = 20/7 ∧
    (8/5 : Rat)*(2/3+1) = 8/3 ∧
    (5/4 : Rat)^5 * (11/10)^4 > 2^2 ∧
    (88/35 : Rat)*(11/320)+(8/3)/4+2*(20/7)/16 = 4663/4200 ∧
    (88/35 : Rat)*(8/3)+(20/7)^2 = 10928/735 ∧
    (320 : Rat)/256-4663/4200-(10928/735)/320 = 2743/29400 ∧
    (320/100 : Rat) > 8/3 ∧ (408/144 : Rat) > 8/3 ∧
    (2/5 : Rat)^2 < 2*(2/5) ∧
    (19/100 : Rat)^2+5*(19/100) < 1 ∧
    (42/100 : Rat)^2+2*(42/100) > 1 ∧
    (7/2 : Rat)^2 < 80*(2/5)^2 ∧
    (1+2/5 : Rat)^2 < 2 ∧ (3/2 : Rat)^2 > 2 := by decide +kernel

#print axioms first_grid
#print axioms second_grid
#print axioms scalar_bounds
end FiskOrder4Outer38
