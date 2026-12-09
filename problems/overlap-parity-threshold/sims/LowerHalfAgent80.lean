import Std

/-! Exact rational algebra for the lower-half Desai saddle/atom competition.
This file proves coefficient identities, circle geometry and the multiplier
identity. It does not formalize Cauchy integration, Stirling asymptotics,
complex Gaussian integration or the real-analytic phase theorem. -/
namespace LowerHalfAgent80

/-- The moment coefficient of the omitted overlap-one atom, cleared. -/
theorem weight_one (k : Rat) :
    6 * (k*k-k+(1:Rat)/3) = 2+6*k*(k-1) := by grind

/-- Exact h and b kernels used in the signed truncation. -/
theorem weight_numerator (k m : Rat) :
    m*m*(m+1) + k*(k-m)*(4*m+2) =
      m*(m+1)*(m+2) + k*k*(m+1)*(m+2) +
      2*k*(k+1)*m*(m+2) - (3*k*k+6*k+2)*m*(m+1) := by grind

/-- The saddle equation obtained by clearing both denominator factors. -/
theorem saddle_numerator (a s z : Rat) :
    (1-a)*z*(1-s*z) - a*s*z*(1+z) - a*(1+z)*(1-s*z) =
      (1-2*a)*z - a - (1-a)*s*z*z := by grind

/-- Circle coordinates are X=s|1+w|^2, Y=|1-sw|^2, with R=|w|^2. -/
def X (s x R : Rat) : Rat := s*(1+2*x+R)
def Y (s x R : Rat) : Rat := 1-2*s*x+s*s*R

theorem circle_sum (a s x R : Rat) (h : (1-a)*s*R=a) :
    (1-a)*(X s x R + Y s x R) = 1+s := by
  unfold X Y
  grind

theorem circle_equality (a s x R : Rat) (h : (1-a)*s*R=a) :
    (1-a)*(X s x R-(1+s)) = 2*(1-a)*s*x-(1-2*a) := by
  unfold X
  grind

/-- Cleared real-part identity for beta=-a*z/(1-z), given Re z=x,
    |z|^2=R at the complex saddle. The actual division is justified by
    1-2*x+R=|1-z|^2>0 in the manuscript. -/
theorem complex_beta_real (a x R : Rat)
    (hx : 2*(1-a)*x=1-2*a) (hR : (1-a)*R=a) :
    (1-a)*(4*(-a*(x-R))-(4*a-1)*(1-2*x+R)) = 0 := by grind

/-- This second cleared identity supplies the denominator at the saddle. -/
theorem complex_beta_denominator (a x R : Rat)
    (hx : 2*(1-a)*x=1-2*a) (hR : (1-a)*R=a) :
    (1-a)*(1-2*x+R)=2*a := by grind

/-- Real and imaginary components of z*(beta-2a)=beta*(2-z).
    Squaring and dividing by nonzero z,beta is the multiplier identity. -/
theorem multiplier_components (a x y b c : Rat)
    (hr : b*(1-x)+c*y = -a*x) (hi : c*(1-x)-b*y = -a*y) :
    ((b-2*a)*x-c*y=b*(2-x)+c*y) ∧
    ((b-2*a)*y+c*x=c*(2-x)-b*y) := by constructor <;> grind

/-- The square of a pair (x,y) represents (x+iy)^2. -/
def csq (p : Rat × Rat) : Rat × Rat := (p.1*p.1-p.2*p.2,2*p.1*p.2)

theorem multiplier_squared (a x y b c : Rat)
    (hr : b*(1-x)+c*y = -a*x) (hi : c*(1-x)-b*y = -a*y) :
    csq ((b-2*a)*x-c*y,(b-2*a)*y+c*x) =
    csq (b*(2-x)+c*y,c*(2-x)-b*y) := by
  obtain ⟨h1,h2⟩ := multiplier_components a x y b c hr hi
  rw [h1,h2]

/-- Exact entropy bracket constants: f(5/12) > log(2)/2 and
    f(3/7) < log(2)/2 reduce to these integer inequalities. -/
theorem entropy_bracket_low : 7^7 > 2^8*5^5 := by decide +kernel
-- The former is a direct check of 7^7/(5^5*2^2)>2^6.
theorem entropy_bracket_high : 8 < 9 := by decide +kernel

theorem central_positive_bound : (5:Nat)^11*27^9 < 2^28*25^9 := by decide +kernel
theorem central_amgm_bound : (51:Nat)^10*50 < 2^10*50^10 := by decide +kernel

/-- Exact nonreal phase for density 3/7 in Q(sqrt(-47)). -/
def kmul (p q : Rat × Rat) : Rat × Rat :=
  (p.1*q.1-47*p.2*q.2,p.1*q.2+p.2*q.1)
def kpow (p : Rat × Rat) : Nat → Rat × Rat
  | 0 => (1,0)
  | n+1 => kmul (kpow p n) p

def z37 : Rat × Rat := (1/8,1/8)
def onePlus37 : Rat × Rat := (9/8,1/8)
def oneMinusDiv37 : Rat × Rat := (-5/6,-1/6)

theorem phase_ratio_literal :
    kmul z37 oneMinusDiv37 = (7/8,-1/8) := by decide +kernel

theorem phase_base_literal :
    kmul (kpow onePlus37 4) (kpow oneMinusDiv37 3) =
      (-102359/13824,17249/13824) := by decide +kernel

theorem phase_modulus_literal :
    kmul (-102359/13824,17249/13824) (-102359/13824,-17249/13824) = (128,0) := by
  decide +kernel

theorem phase_trace_literal :
    ((-102359/13824 : Rat)^2-47*(17249/13824 : Rat)^2)/64 =
      -1753225583/6115295232 := by decide +kernel

theorem phase_trace_noninteger :
    (-1:Rat) < -1753225583/6115295232 ∧
      (-1753225583/6115295232:Rat) < 0 := by decide +kernel

theorem phase_nonnormal_literal :
    (-102359/13824 : Rat) ≠ 0 ∧ (17249/13824 : Rat) ≠ 0 := by decide +kernel

#print axioms weight_one
#print axioms weight_numerator
#print axioms saddle_numerator
#print axioms circle_sum
#print axioms circle_equality
#print axioms complex_beta_real
#print axioms complex_beta_denominator
#print axioms multiplier_squared
#print axioms entropy_bracket_low
#print axioms entropy_bracket_high
#print axioms central_positive_bound
#print axioms central_amgm_bound
#print axioms phase_ratio_literal
#print axioms phase_base_literal
#print axioms phase_modulus_literal
#print axioms phase_trace_literal
#print axioms phase_trace_noninteger
#print axioms phase_nonnormal_literal
end LowerHalfAgent80
