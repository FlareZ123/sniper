import Std

namespace Frac75
set_option maxRecDepth 10000
set_option maxHeartbeats 2000000

/-! Rational endpoint certificates for the continuous-order ideal moment proof.
    Analytic convexity, real powers, and probabilistic estimates are proved in prose. -/

def K2 (p : Rat) : Rat := 1+p/(1-p)+p*(1+p)/(4*(1-p)^2)
def K3 (p : Rat) : Rat := 1+3*p/(2*(1-p))+3*p*(1+p)/(4*(1-p)^2)+p*(1+4*p+p*p)/(8*(1-p)^3)
def pu (i : Nat) : Rat := ([208,193,179,166,154,142,132,122] : List Nat)[i]! / (1000 : Rat)
def boundK (i : Nat) : Rat :=
  let t : Rat := (i+1 : Nat) / (8 : Rat)
  (1-t)*K2 (pu i)+t*K3 (pu i)

/-- Eight rational bounds on p at alpha = 2+i/8. -/
theorem parameter_grid : ∀ i : Fin 8,
    (1 : Rat)/2^(16+i.val) < (pu i.val + (pu i.val)^2)^8 := by decide +kernel

/-- Convex interpolation upper bounds on the geometric moment on each interval. -/
theorem moment_grid : ∀ i : Fin 8, (boundK i.val)^3 < 3 := by decide +kernel

/-- Rational comparison for the chord bound (1-p)^(-6/5) <= 1+8p/5. -/
theorem chord_endpoint : ((100:Rat)/79)^6 < ((167:Rat)/125)^5 := by decide +kernel

/-- The nonzero real parameter p is always below 21/100 for alpha>=2. -/
theorem p_upper : (1:Rat)/4 < 21/100+(21/100)^2 := by decide +kernel

/-- For alpha<3 it is above 1/9. -/
theorem p_lower : (1:Rat)/9+(1/9)^2 < 1/8 := by decide +kernel

/-- Positive slack in the elementary polynomial comparison. -/
theorem chord_poly_slack : (2:Rat)/5 - (1:Rat)/20 - (39:Rat)/400 > 0 := by decide +kernel

/-- B*L(T) < 1 uniformly from ell=2 onward, after taking fifth powers. -/
theorem ordinary_base : ((8:Rat)/5)^5 < 2^4 := by decide +kernel
theorem ordinary_ell_two : ((8:Rat)/5)^10 < 2^7 := by decide +kernel

/-- Ell>=3 bound on the second normalizer. -/
theorem normalizer_ell_ge_three : ((5:Rat)/6)^3 + 1/4 < 1 := by decide +kernel

/-- Monotone ratio evaluated at p=1/9. -/
theorem ratio_endpoint : (1+8*((1:Rat)/9)/5)/(1+(1:Rat)/9)^2 = (477:Rat)/500 := by decide +kernel

/-- Upper bound on 2^(-7/5), using integer powers only. -/
theorem inverse_power : ((318:Rat)/125)^5 < 2^7 := by decide +kernel

theorem normalizer_ell_two : (9:Rat)/10*((5:Rat)/6)^2+(477:Rat)/500*(125:Rat)/318 = 1 := by decide +kernel

/-- Uniform cyclic geometric-moment bound for ell>=3. -/
theorem cyclic_large_ell : ((64:Rat)/37)^2 < 3 := by decide +kernel

#print axioms parameter_grid
#print axioms moment_grid
#print axioms chord_endpoint
#print axioms p_upper
#print axioms p_lower
#print axioms chord_poly_slack
#print axioms ordinary_base
#print axioms ordinary_ell_two
#print axioms normalizer_ell_ge_three
#print axioms ratio_endpoint
#print axioms inverse_power
#print axioms normalizer_ell_two
#print axioms cyclic_large_ell

end Frac75
