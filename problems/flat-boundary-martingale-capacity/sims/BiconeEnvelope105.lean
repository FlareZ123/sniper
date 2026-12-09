import Std
namespace BiconeEnvelope105

-- The two profiles have the same first relative boundary-layer term.
theorem densityLinearGap (m n : Rat) :
    (m-1+n/2)-(m-1+(n-1)/2)=1/2 := by grind

theorem densityQuadraticGap (m n : Rat) :
    ((m-1)*(m-2)/2+(m-1)*n/2+n*(n-1)/6) -
      ((m-1)*(m-2)/2+(m-1)*(n-1)/2+(n-1)*(n-2)/6)
      = (m-1)/2+(n-1)/3 := by grind

-- The leading terms in the tail normal-equation determinant.
theorem momentLeadingS (s w : Rat) :
    (w*w/2)*(s*w*w/2)-(w*w*w/6)*(s*w)=s*w^4/12 := by grind
theorem momentLeadingW (a b w : Rat) (hab : a-b=1/2) :
    (-b/24-a/18+b/18+a/24)*w^6= -(w^6)/144 := by grind

-- In the capacity ratio the cutoff's second-order movement cancels.
theorem boundaryStationarity (a : Rat) (ha : a*a=12) : a/4*a=3 := by grind

theorem boundaryCoefficient (m n : Rat) :
    (2*m+n-1)+(36/10)*((m-1)/2+(n-1)/3)+3/2-3*(m-1+(n-1)/2)
      = (8*m+7*n+20)/10 := by grind

-- Cross-multiplied flatness coefficient and mean ratio.
theorem flatCoeff (m n : Rat) :
    ((m+n)*(m+n+2)-m)*(n+1)-(m+n+1)*n*(m+n+2)=m*(m+1) := by grind
theorem meanRatio (D : Rat) : (D+1)*(D+1)=D*(D+2)+1 := by grind

-- Exact barycentric decomposition of the fixed-minimum-share simplex.
theorem simplexCoordinate (s q l D : Rat) (h : q-s=l*(1-D*s)) :
    q=s+l*(1-D*s) := by grind
theorem harmonicMixCross (a b l : Rat) (hb : a ≤ b)
    (hl : 0 ≤ l) (hl1 : l ≤ 1) :
    a ≤ (1-l)*a+l*b ∧ (1-l)*a+l*b ≤ b := by
  have p := Rat.mul_nonneg hl (show 0 ≤ b-a by grind)
  have q := Rat.mul_nonneg (show 0 ≤ 1-l by grind) (show 0 ≤ b-a by grind)
  grind
theorem harmonicGapIdentity (a b c : Rat) (h : a+b=2*c) :
    c*c-a*b=(a-b)*(a-b)/4 := by grind

#print axioms densityLinearGap
#print axioms densityQuadraticGap
#print axioms momentLeadingS
#print axioms momentLeadingW
#print axioms boundaryStationarity
#print axioms boundaryCoefficient
#print axioms flatCoeff
#print axioms meanRatio
#print axioms simplexCoordinate
#print axioms harmonicMixCross
#print axioms harmonicGapIdentity
end BiconeEnvelope105
