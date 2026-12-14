import Init
set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 0

/-!
Rational certificates for Agent 3's sharp all-real concavity threshold,
conditional only on the separately proved analytic identities and
Bernoulli-integral bounds in the companion manuscript. The atanh series
truncation bounds are rational and their exact inequalities are checked
by the Lean kernel, not by floating-point approximation.
-/

private def logLowerBound (n : Nat) : Rat :=
  let t : Rat := ((n-1 : Nat) : Rat) / ((n+1 : Nat) : Rat)
  (List.range 12).foldl (fun acc k =>
    acc + 2 * t^(2*k+1) / ((2*k+1 : Nat) : Rat)) (0:Rat)

private def logUpperBound (n : Nat) : Rat :=
  let t : Rat := ((n-1 : Nat) : Rat) / ((n+1 : Nat) : Rat)
  logLowerBound n + 2*t^25 / (25*(1-t*t))

private def zeta10 : Rat :=
  (List.range 10).foldl (fun acc k =>
    acc + 1/((((k+1:Nat):Rat)^3))) (0:Rat)

private theorem log_n2_bracket :
  (69:Rat)/100 < logLowerBound 2 ∧ logUpperBound 2 < (70:Rat)/100 := by
  decide +kernel
private theorem log_n3_bracket :
  (109:Rat)/100 < logLowerBound 3 ∧ logUpperBound 3 < (110:Rat)/100 := by
  decide +kernel
private theorem log_n4_bracket :
  (138:Rat)/100 < logLowerBound 4 ∧ logUpperBound 4 < (139:Rat)/100 := by
  decide +kernel
private theorem log_n5_bracket :
  (160:Rat)/100 < logLowerBound 5 ∧ logUpperBound 5 < (161:Rat)/100 := by
  decide +kernel
private theorem log_n6_bracket :
  (179:Rat)/100 < logLowerBound 6 ∧ logUpperBound 6 < (180:Rat)/100 := by
  decide +kernel
private theorem log_n7_bracket :
  (194:Rat)/100 < logLowerBound 7 ∧ logUpperBound 7 < (195:Rat)/100 := by
  decide +kernel

/-- K(7) is strictly positive by the exact Bernoulli and logarithm
bounds: K(1)>2*(zeta10+1/242)-31/432. -/
theorem K7_lower_positive :
  0 < 2*(zeta10 + (1:Rat)/242) - (31:Rat)/432 -
     ((70:Rat)^2/(100^2*2) + (110:Rat)^2/(100^2*3) +
      (139:Rat)^2/(100^2*4) + (161:Rat)^2/(100^2*5) +
      (180:Rat)^2/(100^2*6)) := by
  decide +kernel

/-- K(8) is strictly negative by the exact Bernoulli and logarithm
bounds: K(1)<2*(zeta10+1/200)+31/432. -/
theorem K8_upper_negative :
  2*(zeta10 + (1:Rat)/200) + (31:Rat)/432 -
     ((69:Rat)^2/(100^2*2) + (109:Rat)^2/(100^2*3) +
      (138:Rat)^2/(100^2*4) + (160:Rat)^2/(100^2*5) +
      (179:Rat)^2/(100^2*6) + (194:Rat)^2/(100^2*7)) < 0 := by
  decide +kernel

/-- g(2)>0 from log(2)>56/81, ensuring K'(q)<0 on [2,3]. -/
theorem K_derivative_log2_gap :
  0 < 3*((56:Rat)/81)^2 - 2*((56:Rat)/81) - (1:Rat)/25 := by
  decide +kernel

#print axioms K7_lower_positive
#print axioms K8_upper_negative
#print axioms K_derivative_log2_gap
