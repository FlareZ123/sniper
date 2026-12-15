import Lean

/-! Exact scalar certificate for the distinct-cycle exterior gap argument.
The analytic weight bounds and combinatorial coefficient majorant are proved
in the accompanying manuscript, not asserted as kernel-checked here. -/
namespace DistinctGap141

def lo (q : Nat) : Rat :=
  match q with
  | 1 => 1/2
  | 2 => 1/20
  | 3 => 1/4
  | 4 => 1/2
  | _ => 16/25

def hi (q : Nat) : Rat :=
  match q with
  | 1 => 12/5
  | 2 => 6
  | 3 => 31/10
  | 4 => 21/10
  | _ => 17/10

def r (a : Nat) : Rat := if a <= 1 then 0 else ((a*a-1 : Nat) : Rat)^60 / ((a*a : Nat) : Rat)^60

def rightCost (rb : Rat) (u : Rat) : Rat := u*rb+6*rb^3*(3-rb^2)/(1-rb^2)^2

def leftCost (C rc : Rat) : Rat := 6*C*2*rc^2*(2-rc^2)/(1-rc^2)^2

def pairCost (a b : Nat) : Rat :=
  let c := if b > a then a-1 else a+1
  let C := if c = 0 then 0 else (4/3)*r a
  let rb := r b
  let rc := r c
  (if c=0 then 0 else (hi (a-1)+hi a)*C) +
  (if b < a && b=1 then 0 else rightCost rb (hi (if b>a then b else b-1))) +
  leftCost C rc

theorem pair12 : pairCost 1 2 < lo 1 := by decide +kernel
theorem pair21 : pairCost 2 1 < lo 1 := by decide +kernel
theorem pair23 : pairCost 2 3 < lo 2 := by decide +kernel
theorem pair32 : pairCost 3 2 < lo 2 := by decide +kernel
theorem pair34 : pairCost 3 4 < lo 3 := by decide +kernel
theorem pair43 : pairCost 4 3 < lo 3 := by decide +kernel
theorem pair45 : pairCost 4 5 < lo 4 := by decide +kernel

theorem largeMode : (19/5 : Rat)*(2/75)+rightCost (1/16) (31/10)+leftCost (2/75) (1/16) < 1/2 := by decide +kernel

theorem neighborBalance : (1/5 : Rat)+2/41 < 1/4 := by decide +kernel

def fact (n : Nat) : Nat := (List.range n).foldl (fun a i => a*(i+1)) 1

def expLower (x : Rat) : Rat := (List.range 13).foldl (fun a j => a+x^j/(fact j : Rat)) 0

def expUpper (x : Rat) : Rat := (1-x/256)^256 |>.inv

theorem exp175 : expLower (7/4) > 5 := by decide +kernel
theorem exp375 : expLower (15/4) > 42 := by decide +kernel
theorem exp4 : expLower 4 > 50 := by decide +kernel
theorem exp25div9 : expLower (25/9) > 16 := by decide +kernel

theorem derivativeLower3 : (1-(7/10 : Rat)*(2/3)^2)/expUpper (2*(2/3)^2) > 1/4 := by decide +kernel
theorem derivativeUpper3 : expUpper ((17/100)*(2/3)^2)*(1+4*(2/3)^2) < 31/10 := by decide +kernel
theorem derivativeUpper4 : expUpper ((17/100)*(1/2)^2)*(1+4*(1/2)^2) < 21/10 := by decide +kernel

def poleTail (sc : Rat) : Rat := 3*(sc/(sc+8))^6+5*(sc/(sc+24))^6+sc^6*(1/(7:Rat)^11+1/(20*(7:Rat)^10))

theorem nearestPoleTail : poleTail 8 < 1/20 := by decide +kernel
theorem nearestPoleImag : (1 : Rat)-(1/60)^2 > (99/100)^2 := by decide +kernel
theorem innerRadius : (203/100 : Rat)^2*61 > 4*60+10 := by decide +kernel
theorem outerRadius : (63/25 : Rat)^2*61 > (25/4)*60+10 := by decide +kernel
theorem poleNearestFactor : (2 : Rat)/(1+19/20)<(51/50)^2 := by decide +kernel

#print axioms pair32
#print axioms largeMode
#print axioms derivativeLower3
#print axioms nearestPoleTail
end DistinctGap141
