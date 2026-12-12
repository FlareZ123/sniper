import Std

/-! Rational algebra behind the complex support-root construction.
The analytic inverse, contour residue and geometry are proved in prose. -/
namespace AnalyticPlank27

theorem normalGap (b c s t u : Rat) (h : c*c+s*s=1) :
    b - ((b-t)*c-u*s)*c - ((b-t)*s+u*c)*s = t := by
  have h1 : (b-t)*(c*c+s*s) = b-t := by rw [h]; grind
  grind

theorem tangentCancellation (b c s t u : Rat) (h : c*c+s*s=1) :
    -((b-t)*c-u*s)*s + ((b-t)*s+u*c)*c = u := by
  have h1 : u*(c*c+s*s)=u := by rw [h]; grind
  grind

theorem constantWidth (a v : Rat) : (1+a*v)+(1-a*v)=2 := by grind

theorem curvaturePositive (a v : Rat) (ha : 0 <= a) (ha' : 8*a < 1)
    (hv : v <= 1) : 0 < 1-8*a*v := by
  have h : 0 <= a*(1-v) := Rat.mul_nonneg ha (by grind)
  grind

theorem curvaturePositiveSigned (a v : Rat) (ha : -1/8 < a) (ha' : a < 1/8)
    (hv : -1 <= v) (hv' : v <= 1) : 0 < 1-8*a*v := by
  by_cases h : 0 <= a
  · exact curvaturePositive a v h (by grind) hv'
  · have hh : 0 <= (-a)*(v+1) := Rat.mul_nonneg (by grind) (by grind)
    grind

theorem tailLength (a b h x : Rat) : (x-a)+(b-x-h) = b-a-h := by grind

theorem capMass (g a b h x : Rat) (hg : g*(b-a-h)=1) :
    g*(x-a)+g*(b-x-h)=1 := by grind

theorem capDepth (a b h x : Rat) (hx : a <= x) (hx' : x+h <= b) :
    0 <= x-a ∧ 0 <= b-x-h ∧ x-a <= b-a-h ∧ b-x-h <= b-a-h := by grind

theorem nearDiskCap (h e b0 s : Rat) (he : e < (h-1)/2)
    (hb : b0 <= 1+e) (hs : h-b0 <= s) : (h-1)/2 < s := by grind

#print axioms normalGap
#print axioms tangentCancellation
#print axioms constantWidth
#print axioms curvaturePositive
#print axioms curvaturePositiveSigned
#print axioms tailLength
#print axioms capMass
#print axioms capDepth
#print axioms nearDiskCap
end AnalyticPlank27
