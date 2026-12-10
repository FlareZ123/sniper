import Std
open Lean.Grind
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace S5AllCore62

/-- The first two remainder coefficients give a weighted variance identity.
  r = number of distinct ratios, q=(-2)^r; c1,c2 are coefficients of
  their monic root polynomial, W and s2 are weighted and unweighted
  second power sums. -/
theorem variance_identity (r q T c1 c2 W s2 : Rat)
    (h1 : 36*c1+(12*r+8+q)*T=0)
    (h2 : 54*(2*c2+W)+3*(24*r-8-q)*c1*T+(18*r*r+6*r-26-q)*T*T=0)
    (h3 : 2*c2=c1*c1-s2) :
    432*(W-s2)+(q*q+8*q+48*r-144)*T*T=0 := by grind

/-- The coefficient of T^2 is strictly positive for every real r>=4,
  irrespective of q; this identity exhibits the square. -/
theorem positive_factor (r q : Rat) :
    q*q+8*q+48*r-144=(q+4)*(q+4)+48*r-160 := by grind

/-- Common algebraic identity behind the maximal-arrow-chain criterion.
  h=n-3, L=sum c_i b_i, end deviation b_e=1, K=sum retained c_i/(1+2b_i).
  The full ratio scale is L-h*b_i and the full total is 3L. -/
theorem maximal_chain_equivalence (L h K : Rat) (hh : h ≠ 0) :
    (2*L+h)*K=h*h ↔ (2*L+h)/h*K=h := by
  constructor <;> intro H <;> grind

#print axioms variance_identity
#print axioms positive_factor
#print axioms maximal_chain_equivalence
end S5AllCore62
