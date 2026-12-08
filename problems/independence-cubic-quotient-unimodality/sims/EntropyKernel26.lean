import Std

/-- The level-set square completion in the finite-size estimate. -/
theorem levelBoundGeneral (a B c t : Rat) (hc : 0 < c) (ht : 0 < t)
    (h : a*t*t ≤ B*t-c) : 4*c*a ≤ B*B := by
  have hh : 0 ≤ (B*t-2*c)*(B*t-2*c) := by
    rcases Rat.le_total (a := 0) (b := B*t-2*c) with hp | hn
    · exact Rat.mul_nonneg hp hp
    · have hneg : 0 ≤ -(B*t-2*c) := by grind
      have hn2 := Rat.mul_nonneg hneg hneg
      grind
  have hc4 : 0 ≤ 4*c := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_left h hc4
  have h3 : 4*c*(B*t-c) ≤ B*B*t*t := by grind
  have h4 : (4*c*a)*(t*t) ≤ (B*B)*(t*t) := by grind
  exact Rat.le_of_mul_le_mul_right h4 (Rat.mul_pos ht ht)

/-- Rational constants for the logarithmic derivative estimate. -/
def eHi : Rat := 738906/100000
def cLo : Rat := 438905/100000
def boundB (s T : Nat) : Rat :=
  let z : Rat := (T : Rat)/(s : Rat)
  2+2*eHi/(s : Rat)*(3-2*z)/(6-9*z+2*z*z)

def shorten (s T : Nat) : Nat :=
  match ((List.range T).filter fun (q : Nat) =>
    let x : Rat := (q : Rat)
    decide (x*x/4-boundB s T*x+cLo > 0 ∧ x/2 ≥ boundB s T)).head? with
  | some q => q
  | none => T

def timeCap (s : Nat) : Nat := (List.range 14).foldl (fun T _ => shorten s T) 14

def nCap (s : Nat) : Rat :=
  let x : Rat := s
  if s ≥ 24 then
    let B := boundB s (timeCap s)
    x*(x+1)/2+1+x*x*max (1/4) (B*B/(4*cLo))
  else if s ≥ 4 then
    23/8*x*x+x/2+1
  else
    x*(x+1)/2+1+(4*((3/2 : Rat)^s-1)+30*x)/3

set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
 theorem finiteCaps : (List.range 65).all (fun s =>
    if s = 0 then true else decide (nCap s < 3134 ∧ nCap s - (s : Rat)-3 < 3067)) = true := by decide +kernel

#print axioms levelBoundGeneral
#print axioms finiteCaps
