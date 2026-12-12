import Std

/-! Exact formal coefficient identities for the weighted-height pole proof.
The analytic/differential field argument is in the accompanying manuscript.
The Laurent coefficient expressions are literal integer-polynomial identities;
therefore they apply over every characteristic-zero field. -/
namespace WeightedHeightPole44

-- w = r/z + b0 + b1*z + ..., w_s = -r/z^2 + b1 + ... .
-- Coefficients of w_ss + 5*w*w_s + 2*w^3 at z^-3, z^-2, z^-1.
theorem coeff_m3 (r : Int) :
    2*r - 5*r*r + 2*r*r*r = r*(2*r-1)*(r-2) := by grind

theorem coeff_m2 (r b0 : Int) :
    -5*r*b0 + 2*(3*r*r*b0) = r*(6*r-5)*b0 := by grind

theorem coeff_m1 (r b0 b1 : Int) :
    5*(r*b1-b1*r) + 2*(3*r*r*b1+3*r*b0*b0) =
      6*r*(r*b1+b0*b0) := by grind

theorem multiple_root_order (r : Int) (hr : r >= 2)
    (h : r*(2*r-1)*(r-2)=0) : r=2 := by
  rcases Int.mul_eq_zero.mp h with h1 | h2
  · rcases Int.mul_eq_zero.mp h1 with h3 | h4 <;> omega
  · omega

theorem simple_root_residue (b0 b1 : Int) (h : 6*(b1+b0*b0)=0) :
    b1 + b0*b0 = 0 := by omega

theorem double_root_residues (b0 b1 : Int)
    (h2 : 2*(6*2-5)*b0=0)
    (h1 : 6*2*(2*b1+b0*b0)=0) : b0=0 ∧ b1=0 := by
  have hb : b0=0 := by omega
  subst b0
  simp at h1
  omega

-- Product/quotient differentiation cleared of denominators.
-- H*P_t = H_t*P + H^2*v_t and H*P_s = H_s*P + H^2*v_s
-- are represented in the derivation by P=Hv and H_t=(Hv)_s.
theorem velocity_elimination (H w v vt vs ws wss c : Int) :
    (H*w*v+H*vs)*v + H*vt -
      (H*w*v*v+2*H*v*vs+c*H*(wss+5*w*ws+2*w*w*w)) =
    H*(vt-v*vs-c*(wss+5*w*ws+2*w*w*w)) := by grind

-- Real weighted quartic: H=12s²+2a*t, G_st=4a*s, G_tt=2b.
theorem quartic_coefficients (s t a b c : Int) :
    (12*s*s+2*a*t)*(2*b)-(4*a*s)*(4*a*s)-
      c*((12*s*s+2*a*t)*24+(24*s)*(24*s)) =
    (24*b-16*a*a-864*c)*s*s + (4*a*b-48*c*a)*t := by grind

theorem quartic_eliminate (a b c : Int)
    (hs : 24*b-16*a*a-864*c=0)
    (ht : 4*a*b-48*c*a=0) (hc : 0<c) : a=0 ∧ b=36*c := by
  have hfact : 4*a*(b-12*c)=0 := by grind
  rcases Int.mul_eq_zero.mp hfact with h1 | h2
  · have ha : a=0 := by omega
    subst a
    omega
  · have ha2 : 0 <= a*a := by
      by_cases h : 0 <= a
      · exact Int.mul_nonneg h h
      · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    have hsq : 24*b - 16*(a*a) - 864*c = 0 := by grind
    omega

end WeightedHeightPole44
#print axioms WeightedHeightPole44.coeff_m3
#print axioms WeightedHeightPole44.coeff_m2
#print axioms WeightedHeightPole44.coeff_m1
#print axioms WeightedHeightPole44.multiple_root_order
#print axioms WeightedHeightPole44.simple_root_residue
#print axioms WeightedHeightPole44.double_root_residues
#print axioms WeightedHeightPole44.velocity_elimination
#print axioms WeightedHeightPole44.quartic_coefficients
#print axioms WeightedHeightPole44.quartic_eliminate
