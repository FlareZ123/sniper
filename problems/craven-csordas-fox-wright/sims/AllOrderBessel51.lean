import Std
/-! Exact integer-cleared margins for all-order Bessel extension.
The Bessel and hypergeometric arguments are analytical proofs. -/
namespace AllOrderBessel51
-- Upper Taylor bound through degree 6 with geometric remainder.
theorem log6pi_lower : (25 : Nat)*(587^0*200^7*5040*1013 + 587^1*200^6*5040*1013 + 587^2*200^5*2520*1013 + 587^3*200^4*840*1013 + 587^4*200^3*210*1013 + 587^5*200^2*42*1013 + 587^6*200^1*7*1013 + 587^7*1600)
  < 471*200^7*5040*1013 := by decide
theorem log10_upper : (0 : Nat) + 2303^0*1000^9*362880 + 2303^1*1000^8*362880 + 2303^2*1000^7*181440 + 2303^3*1000^6*60480 + 2303^4*1000^5*15120 + 2303^5*1000^4*3024 + 2303^6*1000^3*504 + 2303^7*1000^2*72 + 2303^8*1000^1*9 + 2303^9*1000^0*1 > 10*1000^9*362880 := by decide
theorem exp_12_5_lower : (0 : Nat) + 12^0*5^8*40320 + 12^1*5^7*40320 + 12^2*5^6*20160 + 12^3*5^5*6720 + 12^4*5^4*1680 + 12^5*5^3*336 + 12^6*5^2*56 + 12^7*5^1*8 + 12^8*5^0*1 > 11*5^8*40320 := by decide
theorem exp2_lower : (0 : Nat) + 2^0*1^5*120 + 2^1*1^4*120 + 2^2*1^3*60 + 2^3*1^2*20 + 2^4*1^1*5 + 2^5*1^0*1 > 7*1^5*120 := by decide
theorem harmonic10 : (2520:Nat)+1260+840+630+504+420+360+315+280+252=7381 := by decide
theorem euler_margin : (7381:Nat)*1000 > (2303+50+575)*2520 := by decide
theorem log_loss : (22:Nat)*1000 < 227*97 := by decide
theorem linear_log_margin : (587:Nat)+115-400=302 := by decide
theorem lower_z_margin : (151:Nat)*20 > 227+139*20 := by decide
theorem quadratic_margin : (151:Nat)^2*11 > 227*20*11+20000*10 := by decide
theorem cubic_margin : (139:Nat)^3 > 60*151*227 := by decide
theorem second_node_margin : (2:Nat)*11-11-10=1 := by decide
theorem monotone_norm_margin : (3:Nat)*7>4 ∧ 9*35>16*5 := by decide
theorem spacing_arithmetic (d:Rat) :
  (1-d/2)^2-(1-d)=d*d/4 := by grind
-- Numerator of derivative of (b-r)^2/[b(b-n)], after cancellation.
theorem shifted_basis_derivative (b r n:Rat) :
  2*b*(b-n)-(b-r)*(b-n)-(b-r)*b=(2*r-n)*b-r*n := by grind
theorem shifted_basis_upper (b r n:Rat) :
  b*(b-n)-(b-r)^2=(2*r-n)*b-r*r := by grind
theorem shifted_basis_node (n r e f:Rat) (h : f=-n*e) :
  f+2*r*e=(2*r-n)*e := by grind
-- All slopes <=1/(d+1) satisfy the shifted zero-distance criterion.
theorem square_lower_distance (d:Rat) :
  (d+1)*(d+2)-d*(d+3)=2 := by grind
theorem first_range_square (d:Rat) :
  (5/4+d/2)*(d+2)-d*(d+3) =
    (3/2-d)*(d/2+3/2)+1/4 := by grind
theorem second_range_square (d:Rat) :
  (d+1/2)*(d+2)-d*(d+3)=1-d/2 := by grind
#print axioms shifted_basis_derivative
#print axioms shifted_basis_upper
#print axioms shifted_basis_node
#print axioms square_lower_distance
#print axioms first_range_square
#print axioms second_range_square
#print axioms log6pi_lower
#print axioms log10_upper
#print axioms exp_12_5_lower
#print axioms exp2_lower
#print axioms harmonic10
#print axioms euler_margin
#print axioms log_loss
#print axioms linear_log_margin
#print axioms lower_z_margin
#print axioms quadratic_margin
#print axioms cubic_margin
#print axioms second_node_margin
#print axioms monotone_norm_margin
#print axioms spacing_arithmetic
end AllOrderBessel51
