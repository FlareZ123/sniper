import Std
namespace NonsmoothTensor7

-- The two-face convex interpolation uses weights a/t and b/t.
theorem pair_weights_cleared (a b t : Rat) (h : t = a+b) :
    a+b = t := h.symm

theorem pair_convex_coordinates (a b t : Rat) (h : t = a+b) :
    a*t = t*a ∧ b*t = t*b ∧ a+b=t := by grind

-- Clearing H^3 in the rank-one completed-square identity.
theorem completed_square (D L H lam U J : Rat) :
    (D*D*H*H - 2*D*L*H + 2*L*L + U*H*H - J*H +
      (2*D+H-lam)*H*H*H) =
    (D*H-L+H*H)*(D*H-L+H*H)+L*L-lam*H*H*H+
      2*L*H*H+U*H*H-J*H := by grind

-- Algebra after absorbing the boundary term C B/m.
theorem absorbed_deficit (m gamma C B V : Rat) (hm : 0 ≤ m) (hg : 0 ≤ gamma)
    (hc : 0 ≤ C) (hv : 0 ≤ V)
    (h : (m+C)*B ≥ (m*m*gamma-m*C)*V) :
    (m+C)*B ≥ (m+C)*(m*gamma-C*(1+gamma))*V := by
  have h1 := Rat.mul_nonneg hc hc
  have h2 := Rat.mul_nonneg h1 (show 0 ≤ 1+gamma by grind)
  have h3 := Rat.mul_nonneg h2 hv
  grind

-- The phase bound chooses lambda=q*sqrt(m); avoid square roots by clearing.
theorem phase_balance (q r m lam : Rat) (hr : r*r=m) (hl : lam=q*r) :
    q*q*m=lam*lam := by grind

-- The lower coefficient is the Cauchy--Schwarz projection of the score.
theorem projection_identity (r p c : Rat) :
    (r-c*p)*(r-c*p) = r*r-2*c*p*r+c*c*p*p := by grind

#print axioms pair_weights_cleared
#print axioms pair_convex_coordinates
#print axioms completed_square
#print axioms absorbed_deficit
#print axioms phase_balance
#print axioms projection_identity
end NonsmoothTensor7
