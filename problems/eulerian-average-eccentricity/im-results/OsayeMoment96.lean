import Std
namespace OsayeMoment96

def G1 (x : Rat) : Rat := (x^2+3)/8
def G2 (x : Rat) : Rat := (-2*x^3+9*x^2+9)/48
def Rref (x : Rat) : Rat := (x^3+12*x^2+9*x+9)/48
def Cross (x : Rat) : Rat := 2*(x^3/3+x^2*G1 x+x*G2 x)
def T (x : Rat) : Rat := (3/4)^2*(1+x)^4/3

theorem refSlack (x : Rat) : T x - (x^4/3+Rref x+Cross x) =
    x*(3+2*x-5*x^2-5*x^3)/16 := by
  unfold T Rref Cross G1 G2
  grind

theorem coarseSlack (x : Rat) : T x-(x^4/3+1/3+Cross x)=
    (1-x)*(15*x^3+29*x^2+11*x-7)/48 := by
  unfold T Cross G1 G2
  grind

theorem small (x : Rat) (hx : 0<=x) (hx' : x<=1/2) :
    x^4/3+Rref x+Cross x <= T x := by
  have h2 := Rat.mul_le_mul_of_nonneg_right hx' hx
  have h3 := Rat.mul_le_mul_of_nonneg_right h2 hx
  have h4 := Rat.mul_le_mul_of_nonneg_right hx' (by grind : (0:Rat)<=1/2)
  have h5 := Rat.mul_le_mul_of_nonneg_right h4 (by grind : (0:Rat)<=1/2)
  have h6 : 0<=3+2*x-5*x^2-5*x^3 := by grind
  have hp := Rat.mul_nonneg hx h6
  have he := refSlack x
  grind

theorem large (x : Rat) (hx : 1/2<=x) (hx' : x<=1) :
    x^4/3+1/3+Cross x <= T x := by
  have h0 : 0<=x := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hx h0
  have h2 := Rat.mul_le_mul_of_nonneg_right hx (by grind : (0:Rat)<=1/2)
  have hx2 := Rat.mul_nonneg h0 h0
  have hx3 := Rat.mul_nonneg hx2 h0
  have h3 : 0<=15*x^3+29*x^2+11*x-7 := by grind
  have h4 : 0<=1-x := by grind
  have hp := Rat.mul_nonneg h4 h3
  have he := coarseSlack x
  grind

theorem quartic (x : Rat) (hx : 0<=x) (hx' : x<=1) :
    x^4/3+min (Rref x) (1/3)+Cross x <= T x := by
  by_cases hs : x<=1/2
  . have h := small x hx hs
    rw [Rat.min_def]; split <;> grind
  . have ht : 1/2<=x := by grind
    have h := large x ht hx'
    rw [Rat.min_def]; split <;> grind

theorem boundary (x : Rat) (hx : 0<=x) (hx' : x<=1) :
    x^3/3+G2 x <= (3/4)^2*(1+x)^3/3 := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hx' hx
  have h2 : 0<=27+18*x-5*x^2 := by grind
  have hp := Rat.mul_nonneg hx h2
  unfold G2
  grind

theorem totalMass (M B : Rat) (hM : 0<=M) (hB : 0<=B) :
  M^4/3+2*B*M^3/3+B^2*M^2 <= (M+B)^4/3 := by
  have hm2 := Rat.mul_nonneg hM hM
  have hm3 := Rat.mul_nonneg hm2 hM
  have hb2 := Rat.mul_nonneg hB hB
  have hb3 := Rat.mul_nonneg hb2 hB
  have hb4 := Rat.mul_nonneg hb3 hB
  have h1 := Rat.mul_nonneg hm3 hB
  have h2 := Rat.mul_nonneg hm2 hb2
  have h3 := Rat.mul_nonneg hM hb3
  grind

-- Normalize each quantile by c=1-h. This makes its pointwise
-- comparison in the h-parameter an elementary nonnegative product.
theorem ratioBound (h : Rat) (hh : 0<=h) (hh' : h<=1/4) :
    0<1-h /\ 0<=h /\ 3*h<=1-h := by grind

theorem normalizedCoarse (h y : Rat) (_hh : 0<=h) (hh' : h<=1/4) (hy : 0<=y) :
    3*y <= (1-h)*4*y := by
  have h0 : 0<=4*(1-h)-3 := by grind
  have hp := Rat.mul_nonneg hy h0
  grind

theorem normalizedRefined (h y k : Rat) (_hh : 0<=h) (hh' : h<=1/4) (hk : 0<=k) :
    3*((1-h)*y+h*k) <= (1-h)*(3*y+k) := by
  have h0 : 0<=1-h-3*h := by grind
  have hp := Rat.mul_nonneg hk h0
  grind

#print axioms refSlack
#print axioms coarseSlack
#print axioms small
#print axioms large
#print axioms quartic
#print axioms boundary
#print axioms totalMass
#print axioms ratioBound
#print axioms normalizedCoarse
#print axioms normalizedRefined
end OsayeMoment96
