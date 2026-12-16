import Std
namespace OsayeCubic96

def G1 (x h : Rat) : Rat := (1/2-3*h/2)*x+(1/2-2*h)*x^2-3*h*x^3/2
def G2 (x h : Rat) : Rat := -h/2+(1-h)*x/2+(1/2-3*h/2)*x^2-3*h*x^3/2

theorem g1End (x : Rat) : G1 x (1/4) = x*(1-3*x^2)/8 := by
  unfold G1
  grind

theorem g2End (x : Rat) : G2 x (1/4) = (1-x^2)*(3*x-1)/8 := by
  unfold G2
  grind

theorem g1Monotone (x h : Rat) (hx : 0<=x) (hh : h<=1/4) : G1 x (1/4)<=G1 x h := by
  have hd : 0<=1/4-h := by grind
  have hx2 := Rat.mul_nonneg hx hx
  have hx3 := Rat.mul_nonneg hx2 hx
  have h0 : 0<=3*x/2+2*x^2+3*x^3/2 := by grind
  have hp := Rat.mul_nonneg hd h0
  unfold G1
  grind

theorem g2Monotone (x h : Rat) (hx : 0<=x) (hh : h<=1/4) : G2 x (1/4)<=G2 x h := by
  have hd : 0<=1/4-h := by grind
  have hx2 := Rat.mul_nonneg hx hx
  have hx3 := Rat.mul_nonneg hx2 hx
  have h0 : 0<=1/2+x/2+3*x^2/2+3*x^3/2 := by grind
  have hp := Rat.mul_nonneg hd h0
  unfold G2
  grind

theorem g1Positive (x h : Rat) (hx : 0<=x) (hx' : x<=1/3) (hh : h<=1/4) : 0<=G1 x h := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hx' hx
  have h2 : 0<=1-3*x^2 := by grind
  have hp := Rat.mul_nonneg hx h2
  have hm := g1Monotone x h hx hh
  rw [g1End] at hm
  grind

theorem g2Positive (x h : Rat) (hx : 1/3<=x) (hx' : x<=1) (hh : h<=1/4) : 0<=G2 x h := by
  have h0 : 0<=x := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hx' h0
  have h2 : 0<=1-x^2 := by grind
  have h3 : 0<=3*x-1 := by grind
  have hp := Rat.mul_nonneg h2 h3
  have hm := g2Monotone x h h0 hh
  rw [g2End] at hm
  grind

theorem cubic (x h : Rat) (hx : 0<=x) (hx' : x<=1) (hh : h<=1/4) :
  min ((1-h)/2+x+(1+h/2)*x^2+(1/2+h)*x^3)
      (1/2+(1-h)*x+x^2+(1/2+h)*x^3)
    <= (1-h)*(1+x)^3/2 := by
  by_cases hs : x<=1/3
  . have hp := g1Positive x h hx hs hh
    unfold G1 at hp
    have hb : (1-h)/2+x+(1+h/2)*x^2+(1/2+h)*x^3 <= (1-h)*(1+x)^3/2 := by grind
    rw [Rat.min_def]; split <;> grind
  . have ht : 1/3<=x := by grind
    have hp := g2Positive x h ht hx' hh
    unfold G2 at hp
    have hb : 1/2+(1-h)*x+x^2+(1/2+h)*x^3 <= (1-h)*(1+x)^3/2 := by grind
    rw [Rat.min_def]; split <;> grind

theorem boundaryMass (a b h : Rat) (ha : 0<=a) (hab : a<=b) (_hh : 0<=h) (hh' : h<=1/4) :
  (1+h)*a^2+(1-h)*b^2 <= (1-h)*(a+b)^2 := by
  have hb : 0<=b := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hab ha
  have h2 : 0<=1-h := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_left h1 h2
  have h4 : 0<=1-2*h := by grind
  have hs := Rat.mul_nonneg ha ha
  have h5 := Rat.mul_nonneg h4 hs
  grind

theorem totalMass (M B : Rat) (hM : 0<=M) (hB : 0<=B) :
  M^3/2+B*M^2+B^2*M <= (M+B)^3/2 := by
  have hM2 := Rat.mul_nonneg hM hM
  have hB2 := Rat.mul_nonneg hB hB
  have hB3 := Rat.mul_nonneg hB2 hB
  have h1 := Rat.mul_nonneg hM2 hB
  have h2 := Rat.mul_nonneg hB2 hM
  grind

#print axioms g1End
#print axioms g2End
#print axioms g1Monotone
#print axioms g2Monotone
#print axioms g1Positive
#print axioms g2Positive
#print axioms cubic
#print axioms boundaryMass
#print axioms totalMass
end OsayeCubic96
