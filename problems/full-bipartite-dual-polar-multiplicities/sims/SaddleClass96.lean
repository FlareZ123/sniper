import Std

/- Scalar algebra underlying exact radial nullspace and saddle-limit transfer.
   Infinite products, analytic growth, Cauchy estimates, convolution inversion,
   and the gluing argument are proved analytically in the manuscript. -/
namespace SaddleClass96

-- Reflection gives the exponent-preserving involution for the bilateral
-- signed residue series at every integral Laurent moment.
theorem residueReflection (k m : Int) :
    let l := 2*m+1-k
    l*(l-1)-2*m*l = k*(k-1)-2*m*k := by
  dsimp
  grind

theorem residueReflectionOppositeParity (k m : Int) :
    (2*m+1-k) % 2 = 1 - k % 2 := by omega

-- All exponents are written with a common denominator of four.
theorem radialModeSquare (k j d : Rat) :
    2*k*(k-1)-4*j*k-(k-d)^2+(2*j+1-d)^2+d^2
      = (k-2*j-1+d)^2 := by grind

theorem cauchySquare (s n d : Rat) :
    4*(n^2+d*n-s*n) = (2*n-s+d)^2-(s-d)^2 := by grind

theorem coefficientSquare (s j d : Rat) :
    s^2+2*(d-1)*s-4*j*s-d^2 =
      (s-(2*j+1-d))^2-(2*j+1-d)^2-d^2 := by grind

theorem seriesSquare (s j d : Rat) :
    4*s*j-(2*j+1-d)^2-d^2 =
      -(2*j+1-d-s)^2+s^2+2*(d-1)*s-d^2 := by grind

theorem productRadius (m : Rat) :
    2*(m+1)*(m+1/2)-m*(m+1)=(m+1)^2 := by grind

theorem mixtureExponent (s n e : Rat) :
    (n+s+e)*(n+s+e-1)/2+(-n+s)*(-n+s-1)/2 =
      (2*n+e)^2/4+(s+(e-1)/2)^2-1/4 := by grind

theorem shiftEnvelope (k d : Rat) :
    4*(k+1)+(k-d)^2-(k+2-d)^2=4*d := by grind

theorem sourceTailConstant (b E q t r L : Rat)
    (ht : t*(b+q)=b-E) (hr : r*b=E)
    (hL : (1-r)*L=t) (hb : E<b) :
    L*(b+q)=b := by
  have h1 := congrArg (fun x : Rat => x*b) hL
  have h2 := congrArg (fun x : Rat => x*(b+q)) h1
  have h3 := congrArg (fun x : Rat => x*b) ht
  have h4 := congrArg (fun x : Rat => x*L*(b+q)) hr
  grind

-- A positive base mixed with a nonnegative target preserves an explicit reserve.
theorem reserve (H target lam e chi : Rat)
    (hH : lam ≤ H) (hl : 0 ≤ lam) (ht : 0 ≤ target)
    (he : 0 ≤ e) (he1 : e ≤ 1) (hc : 0 ≤ chi) (hc1 : chi ≤ 1) :
    e*lam ≤ H + (1-e)*chi*(target-H) := by
  have h1 : 0 ≤ (1-e)*chi := Rat.mul_nonneg (by grind) hc
  have h2 : (1-e)*chi ≤ 1-e := by
    have := Rat.mul_le_mul_of_nonneg_left hc1 (show 0 ≤ 1-e by grind)
    grind
  have h3 : 0 ≤ (1-(1-e)*chi)*(H-lam) := by
    apply Rat.mul_nonneg <;> grind
  have h4 : 0 ≤ ((1-e)*chi)*target := Rat.mul_nonneg h1 ht
  have h5 : 0 ≤ (1-(1-e)*chi-e)*lam := by
    apply Rat.mul_nonneg <;> grind
  grind

theorem parityGeneratorEven (i d : Rat) :
    (2*i-1+d)^2=(2*i+d-1)^2 := by grind

theorem parityGeneratorOdd (i d : Rat) :
    (2*i+1-1+d)^2=(2*i+d)^2 := by grind

theorem saddleSquare (k n d : Rat) :
    -(k-d)^2+4*n*k-4*n^2-4*n*d=-(k-d-2*n)^2 := by grind

#print axioms residueReflection
#print axioms residueReflectionOppositeParity
#print axioms radialModeSquare
#print axioms cauchySquare
#print axioms coefficientSquare
#print axioms seriesSquare
#print axioms productRadius
#print axioms mixtureExponent
#print axioms shiftEnvelope
#print axioms sourceTailConstant
#print axioms reserve
#print axioms parityGeneratorEven
#print axioms parityGeneratorOdd
#print axioms saddleSquare
end SaddleClass96
