import Std

namespace RecursiveCover109

/-- Weighted quotient averaging: the proper-projection multiplicities have
sum E+p', once their weighted nonzero mass is p'(B-1). -/
theorem quotientWeight (B E p c m : Int) (hB : B > 1)
    (hm : m = p*(B-1)) (havg : E*(B-1) = c*(B-1)-m) : c = E+p := by
  have h : (c-E-p)*(B-1)=0 := by grind
  have h' := Int.mul_eq_zero.mp h
  omega

/-- A nonzero residual cover forces the same rounded-square obstruction,
independently of its projection multiplicities. T is the next power of four
at least sqrt(B). If E<T then the largest original proper weight w<=T/4. -/
theorem roundedResidual (B E p w T : Int)
    (hp : p >= 1) (hw : w >= 1) (hwE : w <= E) (hTB : T <= B)
    (hT : T > E) (hfour : T*w <= B)
    (hmass : p*(B-w) <= E*(w-1)) : False := by
  have hB : B-w > 0 := by omega
  have h1 : B-w <= p*(B-w) := by
    have := Int.mul_nonneg (show 0 <= p-1 by omega) (show 0 <= B-w by omega)
    grind
  have h2 : E*(w-1) <= T*(w-1) := by
    have := Int.mul_nonneg (show 0 <= T-E by omega) (show 0 <= w-1 by omega)
    grind
  have h3 : T*(w-1) = T*w-T := by grind
  omega

/-- In the even-k regime below 2v, all projected weights <=v force p=1. -/
theorem evenMultiplicity (v e p : Int) (hv : v > 1) (hp : p >= 1)
    (he : e < 2*v) (hmass : p*(v*v-v) <= e*(v-1)) : p = 1 := by
  by_cases hn : p = 1
  · exact hn
  · exfalso
    have h1 : p >= 2 := by omega
    have h2 := Int.mul_nonneg (show 0 <= p-2 by omega) (show 0 <= v-1 by omega)
    have h3 : 0 < (2*v-e)*(v-1) := Int.mul_pos (by omega) (by omega)
    have h4 : 0 <= v*v-v := by
      have := Int.mul_nonneg (show 0 <= v by omega) (show 0 <= v-1 by omega)
      grind
    have h5 := Int.mul_nonneg (show 0 <= p-2 by omega) h4
    grind

/-- If all odd-k projected weights <=v/2, a cover below 5v/2 has
multiplicity one. Here v=2b. -/
theorem oddSmallMultiplicity (b e p : Int) (hb : b >= 16) (hp : p >= 1)
    (he : e <= 5*b) (hmass : p*(4*b*b-b) <= e*(b-1)) : p=1 := by
  by_cases hn : p = 1
  · exact hn
  · exfalso
    have h1 : p >= 2 := by omega
    have h2 : 0 <= 4*b*b-b := by
      have := Int.mul_nonneg (show 0 <= b by omega) (show 0 <= 4*b-1 by omega)
      grind
    have h3 := Int.mul_nonneg (show 0 <= p-2 by omega) h2
    have h4 := Int.mul_nonneg (show 0 <= 5*b-e by omega) (show 0 <= b-1 by omega)
    have h5 := Int.mul_nonneg (show 0 <= b by omega) (show 0 <= b-16 by omega)
    grind

/-- If the odd-k cover has a weight-4b member (v=2b), and e is close to
4b, then the number a of such members is at least the multiplicity p. -/
theorem manyLargest (b e p a : Int) (hb : b >= 16) (hp : p >= 1)
    (ha : a >= 1) (he : e <= 5*b)
    (hmass : p*(4*b*b-1) <= a*(4*b-1)+(e+p-a)*(b-1)) : a >= p := by
  by_cases hn : a >= p
  · exact hn
  · exfalso
    have h1 : p >= 2 := by omega
    have h2 := Int.mul_nonneg (show 0 <= p-1-a by omega) (show 0 <= 3*b by omega)
    have h3 : p*(4*b*b-4*b) <= (e+1)*(b-1)-(4*b-1) := by grind
    have h4 : 0 <= 4*b*b-4*b := by
      have := Int.mul_nonneg (show 0 <= 4*b by omega) (show 0 <= b-1 by omega)
      grind
    have h5 := Int.mul_nonneg (show 0 <= p-2 by omega) h4
    have h6 := Int.mul_nonneg (show 0 <= 5*b-e by omega) (show 0 <= b-1 by omega)
    have h7 := Int.mul_nonneg (show 0 <= b by omega) (show 0 <= b-16 by omega)
    grind

/-- In the no-large-original case, p>=5 is incompatible with e<=17v/8. -/
theorem fiveDefectsImpossible (v e p : Int) (hv : v >= 32) (he0 : e >= 0)
    (he : 8*e <= 17*v) (hp : p >= 5)
    (hmass : p*(v*v-e)+3 <= (e-3)*(e-1)) : False := by
  have h1 := Int.mul_nonneg (show 0 <= v by omega) (show 0 <= v-32 by omega)
  have h2 : 0 <= v*v-e := by grind
  have h3 := Int.mul_nonneg (show 0 <= p-5 by omega) h2
  have h4 : 5*v*v <= e*e+e := by grind
  have h5 := Int.mul_nonneg (show 0 <= 17*v-8*e by omega) (show 0 <= 17*v+8*e by omega)
  grind

/-- At p=4, the incidence budget gives a<=2v+1. A small part excludes
exact equality by the mass identity. -/
theorem largestLowCount (v a : Int) (hv : v >= 2)
    (_hinc : (a-1)*(v*v-1) <= 2*v*(v*v-1))
    (hmass : a*(2*v-1) < 4*v*v-1) : a <= 2*v := by
  by_cases hn : a <= 2*v
  · exact hn
  · exfalso
    have h1 : a >= 2*v+1 := by omega
    have h2 := Int.mul_nonneg (show 0 <= a-(2*v+1) by omega) (show 0 <= 2*v-1 by omega)
    grind

/-- Once every other low weight is at most E, their mass forces E^2>=2v. -/
theorem lowResidualMass (v E a : Int) (_hv : v >= 2) (ha : a <= 2*v)
    (he : E < 2*v)
    (hmass : 4*v*v-1 <= a*(2*v-1)+(2*v+E+1-a)*(E-1)) : E*E >= 2*v := by
  have h1 := Int.mul_nonneg (show 0 <= 2*v-a by omega) (show 0 <= 2*v-E by omega)
  grind

/-- The semibent contribution sharpens the weighted residual estimate. -/
theorem weightedSemi (B E p s : Int) (hp : p >= 1) (hEB : E < B)
    (hmass : p*(B-1) <= (E+p)*(E-1)-s*(E-4)) :
    B <= E*E-s*(E-4) := by
  have h := Int.mul_nonneg (show 0 <= p-1 by omega) (show 0 <= B-E by omega)
  grind

/-- Small residual weights in a quotient of size 16 force E>=16 once
at least 19 semibent members are present. -/
theorem smallResidual (E p s : Int) (hs : s >= 19) (hc : s <= E+p)
    (hmass : 15*p <= 3*(E+p)) : E >= 16 := by omega

/-- For k=5, the sharper semibent packing bound excludes p>=5 below e=80. -/
theorem dim22Defects (e p s : Int) (he : 64 <= e ∧ e <= 76) (hp : p >= 5)
    (hs : s >= 23) (hmass : p*(1024-e)+3 <= (e-3)*(e-1)-s*(e-4)) : False := by
  have h1 := Int.mul_nonneg (show 0 <= p-5 by omega) (show 0 <= 1024-e by omega)
  have h2 := Int.mul_nonneg (show 0 <= s-23 by omega) (show 0 <= e-4 by omega)
  have h3 := Int.mul_nonneg (show 0 <= 76-e by omega) (show 0 <= e+76-22 by omega)
  grind

/-- Defect four in the no-large-original case, retaining semibent weights. -/
theorem lowResidualSemi (v E a s : Int) (ha : a <= 2*v) (he : E < 2*v)
    (hmass : 4*v*v-1 <= a*(2*v-1)+(2*v+E+1-a)*(E-1)-s*(E-4)) :
    2*v <= E*E-s*(E-4) := by
  have h1 := Int.mul_nonneg (show 0 <= 2*v-a by omega) (show 0 <= 2*v-E by omega)
  grind

/-- Small-dimension strictness tests for residual power-four thresholds. -/
theorem smallStrict :
    (64 : Int) > 16*16-27*(16-4) ∧
    (64 : Int) > 16*16-31*(16-4) ∧
    (64 : Int) > 4*4-23*(4-4) ∧
    (64 : Int) > 8*8-23*(8-4) ∧
    (64 : Int) > 12*12-23*(12-4) := by decide

#print axioms quotientWeight
#print axioms roundedResidual
#print axioms evenMultiplicity
#print axioms oddSmallMultiplicity
#print axioms manyLargest
#print axioms fiveDefectsImpossible
#print axioms largestLowCount
#print axioms lowResidualMass
#print axioms weightedSemi
#print axioms smallResidual
#print axioms dim22Defects
#print axioms lowResidualSemi
#print axioms smallStrict
end RecursiveCover109
