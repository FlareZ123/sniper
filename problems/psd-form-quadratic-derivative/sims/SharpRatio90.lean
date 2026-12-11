import Std

/- Rational core for the sharp arbitrary-weight ratio theorem. The manuscript
   proves all real normalization, moment-cone, and extremality arguments. -/
namespace SharpRatio90
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedVariables false

-- Clearing the normalization at the algebraic uniform extremal point gives
-- exactly the rare-row numerator f from Agent35's original transition.
theorem rare_identity (x v : Rat) :
    (32+6*x+(7*x-8)*v)*(15*x-8)*v-(x+(7*x-8)*v)^2 =
      -x^2+(76*x^2+448*x-256)*v+8*x*(7*x-8)*v^2 := by grind

-- The rational polynomial coefficients of the single-exceptional threshold.
def p (x : Rat) : Rat := 2625*x^5+20680*x^4-450176*x^3+537600*x^2-315392*x+163840
def n (x : Rat) : Rat := x^2*(16-7*x)
def den (x : Rat) : Rat := 1024-896*x+2480*x^2-266*x^3

theorem elimination (x : Rat) :
    -x^2*(den x)^2+(76*x^2+448*x-256)*n x*den x+8*x*(7*x-8)*(n x)^2 =
      4*x^2*(7*x-8)*p x := by unfold p n den; grind

theorem stationary (x : Rat) :
    -4*x^2*(den x)^2+(228*x^2+448*x+256)*n x*den x+112*x^2*(n x)^2 =
      56*x^3*p x := by unfold p n den; grind

-- Algebraic s bounds from the root bracket; denominator 8+x is positive.
theorem s_interval (x : Rat) (hx0 : 9063/10000 ≤ x) (hx1 : x ≤ 9064/10000) :
    37/200*(8+x) < 8-7*x ∧ 8-7*x < 3/16*(8+x) := by grind

-- The quadratic residual is increasing in h on the whole admissible range.
-- Here A=rho*(4*r+6)+2*s, B=s*(1-s), and at the extremal h0 its value is 0.
theorem rare_increasing (A B h0 h : Rat) (ha : 25 ≤ A)
    (hb : 0 ≤ B) (hb1 : B ≤ 1/4)
    (hh0 : 0 ≤ h0) (hh : h0 < h) (hh1 : h ≤ 2) :
    A*h0-B*h0*h0-1 < A*h-B*h*h-1 := by
  have hsum : 0 ≤ h+h0 := by grind
  have hsum1 : h+h0 ≤ 4 := by grind
  have hprod := Rat.mul_le_mul_of_nonneg_right hb1 hsum
  have hB : B*(h+h0) ≤ 1 := by grind
  have hdiff : 0 < h-h0 := by grind
  have hcoef : 0 < A-B*(h+h0) := by grind
  have hmul := Rat.mul_pos hdiff hcoef
  grind

-- Capped main-only coupling: all signs have a uniform > k*W_main reserve.
theorem capped_margin (r G F j : Rat) (hr : 1437/163 ≤ r)
    (hG : 77 ≤ G) (hF : 0 ≤ F) (hF1 : F ≤ G/308)
    (hj : 0 ≤ j) (hj1 : j ≤ G/100) :
    (14+r)*G+14*F - ((87/4)*G+29*F+j) > G := by
  have hGn : 0 ≤ G := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_right hr hGn
  grind

theorem product_le (a b A B : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hA : a ≤ A) (hB : b ≤ B) : a*b ≤ A*B := by
  have hAn : 0 ≤ A := Rat.le_trans ha hA
  exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hA hb)
    (Rat.mul_le_mul_of_nonneg_left hB hAn)

theorem square_le (a A : Rat) (ha : 0 ≤ a) (hA : a ≤ A) :
    a*a ≤ A*A := product_le a a A A ha ha hA hA

-- Heavy main column: star transfer and singleton realization.
theorem heavy_margin (d u g e c : Rat) (hd : 13/2 ≤ d)
    (hu : 0 ≤ u) (hu1 : u ≤ 1) (hR : 13/2 ≤ u*d)
    (hg : 0 ≤ g) (hg1 : g ≤ 21/20)
    (he : 0 ≤ e) (he1 : e ≤ 81/16) (hc : c = 1/2+e*(1-u)) :
    11*g+(81/4)*u+2*c*c-14-8*d < -4 := by
  have h1 : 0 ≤ 1-u := by grind
  have hprod0 := Rat.mul_nonneg he h1
  have hcn : 0 ≤ c := by grind
  by_cases hsmall : u ≤ 1/2
  · have hdn : 0 ≤ d := by grind
    have hmul := Rat.mul_le_mul_of_nonneg_right hsmall hdn
    have hd1 : 13 ≤ d := by grind
    have hprod := product_le e (1-u) (81/16) 1 he h1 he1 (by grind)
    have hc1 : c ≤ 6 := by grind
    have hsq := square_le c 6 hcn hc1
    grind
  · have hprod := product_le e (1-u) (81/16) (1/2) he h1 he1 (by grind)
    have hc1 : c ≤ 13/4 := by grind
    have hsq := square_le c (13/4) hcn hc1
    grind

-- All exact rational comparisons used to convert the algebraic root bounds
-- to conservative real inequalities, and to bound the moment costs.
theorem constants :
    ((95/100 : Rat)*(193/50000)>1/273) ∧
    ((49/5-1 : Rat)*(9064/10000)<8) ∧
    ((193/50000 : Rat)*(49/5)>3/80) ∧
    ((50/819 : Rat)>3/50) ∧
    ((49/4 : Rat)-3/2*(63/200)>11) ∧
    ((2 : Rat)*(63/200)/7=9/100) ∧
    ((5/8 : Rat)*(1437/163)>4) ∧
    ((1437/163 : Rat)^2>77) ∧
    ((8659/1304 : Rat)>13/2) ∧
    ((163/8822 : Rat)<1/54) ∧
    ((4 : Rat)*13*(5/8-1/54)*(3/80)>1) ∧
    ((12/13 : Rat)*11>10) ∧
    ((4 : Rat)*10*(3/50)>1) ∧
    ((163/1600 : Rat)<1/9) ∧
    ((5 : Rat)+1/36<81/16) ∧
    ((81/16 : Rat)^2/(2*(1437/163))<3/2) ∧
    ((36 : Rat)/(1437/163)<5) ∧
    ((1/144 : Rat)<1/100) ∧
    ((1+1/52 : Rat)<21/20) ∧
    ((81/16 : Rat)^2/(13/2)<4) ∧
    ((4/13 : Rat)<1/3) ∧
    ((36/13 : Rat)<3) ∧
    ((1 : Rat)/(32*(13/2)^2)<1/1000) ∧
    ((1/288 : Rat)<1/100) ∧
    ((1/3+13/1000+1/100 : Rat)<1/2) ∧
    ((97/4+1/3-14 : Rat)<11) ∧
    ((26/27 : Rat)*(105/2)*(1/2)>1/4) ∧
    ((5/8 : Rat)*(4*(1437/163)+6)>25) ∧
    (p (9063/10000)>0) ∧ (p (9064/10000)<0) := by decide +kernel

#print axioms rare_identity
#print axioms elimination
#print axioms stationary
#print axioms s_interval
#print axioms rare_increasing
#print axioms capped_margin
#print axioms heavy_margin
#print axioms constants
end SharpRatio90
