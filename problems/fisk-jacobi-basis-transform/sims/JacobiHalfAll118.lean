import Std

namespace JacobiHalfAll118

-- The regular adjacent-Bessel pair in normalized coordinates. These are
-- exact denominator-cleared identities; the differential equations are
-- supplied by the analytic proof.
theorem sum_difference_system (s p x y xp yp : Rat)
    (hx : s*xp = p*x-s*y) (hy : s*yp=s*x-p*y) :
    s*(xp+yp)=(s+p)*(x-y) ∧
    s*(xp-yp)=(p-s)*(x+y) := by grind

-- F=((s-p)f^2+(s+p)g^2)/2. Its derivative is positive by this cancellation.
theorem energy (s p f g fp gp : Rat)
    (hf : s*fp=(s+p)*g) (hg : s*gp=(p-s)*f) :
    s*(f*f+g*g+2*(s-p)*f*fp+2*(s+p)*g*gp) = s*(f*f+g*g) := by grind

-- Wstar = s^2 [r u^2+(r+1)v^2-2suv], p=r+1/2.
-- In the f,g coordinates the form has the exact indicated coefficients.
theorem quadratic (s r u v : Rat) :
    (r+1/2-s)*(u+v)^2+(r+1/2+s)*(u-v)^2-(u+v)*(u-v)
      = 2*(r*u*u+(r+1)*v*v-2*s*u*v) := by grind

-- The original eigenvalue discriminant and the normalized matrix identity.
theorem original_discriminant (r s : Rat) :
    (r+1/2)^2-(r*(r+1)-s*s)=s*s+1/4 := by grind

theorem normalized_discriminant (s h : Rat) :
    (s*s+h*h) = -((-s)*s-(-h)*(-h)) := by grind

-- At the rational threshold s=p+1/4, the derivative of the squared
-- spectral radius is strictly positive on the whole tail.
theorem threshold (p t : Rat) (hp : 0<=p) (ht : 0<=t) :
    p/2 < (p+1/4+t)^2-p^2 := by
  have h1 := Rat.mul_nonneg hp ht
  have h2 := Rat.mul_nonneg ht ht
  grind

-- Reduction of the scaled Riccati equation, avoiding division.
theorem riccati_barrier (y a e H : Rat)
    (h : (2-e*y)*H*H=y+a) : y-(2-e*y)*H*H = -a := by grind

-- The endpoint bound H_y <= a/(1-e*y) follows from this exact constant
-- comparison after monotonicity of (1-k)/(2-k)^(3/2).
theorem barrier_constant : (2+2/3:Rat)^2 < 32*(2/3)^3 := by grind

theorem cubic_comparison (k : Rat) (hk : 0<=k) (hk1 : k<=1) :
    8*(1-k)^2 <= (2-k)^3 := by
  have h := Rat.mul_nonneg hk (show 0<=4-k*k-2*k by
    have h1 := Rat.mul_nonneg hk (show 0<=1-k by grind)
    grind)
  -- Difference is k*(4-2*k-k^2).
  grind

-- Uniform early-loss and first-crossing bounds for p>=64.
theorem constants :
    (1/16:Rat)*(1/16)+(1/6)*(1/4) < 3/10-1/4 ∧
    (1/2:Rat) - (3/5)*(1/4) - 1/4 > 0 ∧
    (3/10:Rat)*16>1 ∧
    (7/6:Rat)^2>4/3 ∧
    (162/137:Rat)>7/6 ∧
    (9/8:Rat)^3<3/2 ∧
    (4/13:Rat)>3/10 := by grind

-- The strict initial positive-record estimate uses sqrt(1-beta)+beta^2/2<=1.
-- State it polynomially for any nonnegative square root w.
theorem record_bound (beta w : Rat) (hb : 0<=beta) (hb1 : beta<=1)
    (hw : 0<=w) (hs : w*w=1-beta) : w+beta*beta/2<=1 := by
  have hbb := Rat.mul_nonneg hb (show 0<=1-beta by grind)
  have hb2 := Rat.mul_nonneg hb hb
  have hq : (1-beta/2)*(1-beta/2)>=w*w := by grind
  have hpos : 0<1-beta/2+w := by grind
  by_cases h : w <= 1-beta/2
  · grind
  · have hh := Rat.mul_pos (show 0<w-(1-beta/2) by grind) hpos
    grind

#print axioms sum_difference_system
#print axioms energy
#print axioms quadratic
#print axioms original_discriminant
#print axioms normalized_discriminant
#print axioms threshold
#print axioms riccati_barrier
#print axioms barrier_constant
#print axioms cubic_comparison
#print axioms constants
#print axioms record_bound
end JacobiHalfAll118
