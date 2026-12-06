import Std

/-! Rational coefficient checks for the complex monomial group thresholds.
The invariant monomial, hypergeometric, and phase-averaging proofs are in prose. -/

def R (a b c r : Rat) : Rat := a+r*b+r*(r-1)*c/6

theorem radial_axis (a b d : Rat) :
  36*a+4*d*b=(36-4*d)*a+4*d*(a+b) := by grind

theorem phase_axis (a b d : Rat) :
  20*a+4*d*b=(20-4*d)*a+4*d*(a+b) := by grind

theorem phase_axis_bound (d : Rat) (h1 : 0 ≤ d) (h2 : d ≤ 7) :
    0 ≤ 36-4*d ∧ 20-4*d ≤ 36-4*d ∧ -(20-4*d) ≤ 36-4*d := by grind

theorem phase_diagonal_weights (a b c d X0 X1 X2 : Rat)
    (h0 : X0=28) (h1 : X1=12*d) (h2 : X2=4*d*(d-1)) :
    X0*a+X1*b+X2*c/6+8*R a b c d=36*a+20*d*b+2*d*(d-1)*c := by
  unfold R
  grind

theorem phase_diagonal_signed (a b d X0 X1 : Rat)
    (h0 : X0=28) (h1 : X1=12*d) :
    X0*a+X1*b-8*(a+d*b)=20*a+4*d*b := by grind

theorem binomial_first (d : Rat) :
    12*d/3+24*(2*d)/3=20*d := by grind

theorem binomial_second (d : Rat) :
    12*d*(d-1)/9+24*4*d*(d-1)/9=12*d*(d-1) := by grind

theorem hypergeom_first (d : Rat) : 28*3*d/7=12*d := by grind

theorem hypergeom_second (d : Rat) :
    28*3*2*d*(d-1)/(7*6)=4*d*(d-1) := by grind

theorem four_block_diagonal (a b c : Rat) :
    24*R a b c 1+12*R a b c 3=36*a+60*b+12*c := by
  unfold R
  grind

theorem four_phase_signed (a b : Rat) :
    24*(a+b)-4*(a+3*b)=20*a+12*b := by grind

theorem four_block_axis (a b : Rat) :
    36*a+12*b=24*a+12*(a+b) := by grind

theorem axis_negative (k e : Rat) :
    36*(1+e)-4*(k-1)=4*(10-k)+36*e := by grind

theorem real_axis_negative (k : Rat) :
    30*33-64*(2*k-1)=1054-128*k := by grind

theorem radial_mixed_laplace (b c k : Rat) :
    32*b+4*(k-2)*c=2*(16*b+2*(k-2)*c) := by grind

#print axioms radial_axis
#print axioms phase_axis
#print axioms phase_axis_bound
#print axioms phase_diagonal_weights
#print axioms phase_diagonal_signed
#print axioms binomial_first
#print axioms binomial_second
#print axioms hypergeom_first
#print axioms hypergeom_second
#print axioms four_block_diagonal
#print axioms four_phase_signed
#print axioms four_block_axis
#print axioms axis_negative
#print axioms real_axis_negative
#print axioms radial_mixed_laplace
