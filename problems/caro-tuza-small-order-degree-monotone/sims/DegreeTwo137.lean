import Std
set_option warningAsError true
namespace DegreeTwo137

def base (p q d P : Int) : Int := d*(q-p+d+1)+P

theorem baseFour (p q d P : Int) (hq : q >= p-5) (hd : d >= 4) (hP : P >= 0) :
    base p q d P >= 0 := by
  have h := Int.mul_nonneg (a := d) (b := q-p+d+1) (by omega) (by omega)
  unfold base
  omega

theorem baseRelaxed (p q d P : Int) (hq : q >= p-1) (hd : d >= 0) (hP : P >= 0) :
    base p q d P >= 0 := by
  have h := Int.mul_nonneg (a := d) (b := q-p+d+1) (by omega) (by omega)
  unfold base
  omega

theorem baseSmall (p q d P : Int) (hq : q >= p-3) (hd : d >= 2) (hP : P >= 0) :
    base p q d P >= 0 := by
  have h := Int.mul_nonneg (a := d) (b := q-p+d+1) (by omega) (by omega)
  unfold base
  omega

theorem wrapNonneg (p d w z : Int) (hd : d <= p) (hw : w >= 0) (hz : z <= 2*w) :
    2*w*(p+1-d)-z >= 0 := by
  have h : 0 <= 2*w*(p-d) := Int.mul_nonneg (by omega) (by omega)
  have he : 2*w*(p+1-d) = 2*w*(p-d)+2*w := by grind
  omega

theorem wrapAtFront (p : Int) (hp : p >= 6) :
    -6 + 2*(p-1)-2 >= 0 ∧
    -5 + 4*(p-2)-3 >= 0 ∧
    -2 + 6*(p-3)-4 >= 0 := by omega

theorem baseFiveAtFront (p q d P : Int) (hq : q >= p-6) (hd : d >= 5) (hP : P >= 0) :
    base p q d P >= 0 := by
  have h := Int.mul_nonneg (a := d) (b := q-p+d+1) (by omega) (by omega)
  unfold base
  omega

def deltaTwo (p q t : Int) : Int :=
  if t <= p-2 then 2*q-2*p+8+4*(p-2-t)
  else 2*q-2*p+8+2*(p-1)

theorem twoAfter (p q t : Int) (hp : p >= 6) (_ht : t < p)
    (hq : q >= p-5) (hc : ¬ (q = p-5 ∧ t = p-2)) : deltaTwo p q t >= 0 := by
  unfold deltaTwo
  split <;> omega

theorem twoCritical (p : Int) : deltaTwo p (p-5) (p-2) = -2 := by
  unfold deltaTwo
  split <;> omega

def deltaThree (p q t : Int) : Int :=
  if t <= p-3 then 3*(q-p+4)+1+6*(p-3-t)
  else if t = p-2 then 3*(q-p+4)+1+2*(p-2)-2
  else 3*(q-p+4)+1+4*(p-2)-3

theorem threeAfter (p q t : Int) (hp : p >= 6) (_ht : t < p)
    (hq : q >= p-5) (hc : ¬ (q = p-5 ∧ t = p-3)) : deltaThree p q t >= 0 := by
  unfold deltaThree
  split <;> (try split) <;> omega

theorem threeCritical (p : Int) : deltaThree p (p-5) (p-3) = -2 := by
  unfold deltaThree
  split <;> omega

theorem parityGap (z : Int) (h : z >= -1) (he : z % 2 = 0) : z >= 0 := by omega

theorem exceptionalQuotient (p N : Int) (hp : p >= 6)
    (hN : 2*N >= 3*p*p-9*p-2) :
    2*(N-3) >= (p-2)*(p-1)+2*(p-2)*(p-3) := by
  have he : (p-2)*(p-1)+2*(p-2)*(p-3) = 3*p*p-13*p+14 := by grind
  omega

theorem exceptionalNumerator (x : Int) (hx : x >= 0) :
    15*(x+6)^4-135*(x+6)^3+278*(x+6)^2+56*(x+6)+8 > 0 := by
  have he : 15*(x+6)^4-135*(x+6)^3+278*(x+6)^2+56*(x+6)+8 =
      15*x^4+225*x^3+1088*x^2+1772*x+632 := by grind
  have h2 : x^2 >= 0 := Int.pow_nonneg hx
  have h3 : x^3 >= 0 := Int.pow_nonneg hx
  have h4 : x^4 >= 0 := Int.pow_nonneg hx
  omega

theorem largeD (p d N : Int) (hp : p >= 1) (hd : d >= p+1)
    (hN : 2*N >= p*(p+1)) : 4*d*N > p*p*(2*p+3) := by
  have h1 := Int.mul_le_mul_of_nonneg_right hN (show d >= 0 by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right hd (show p*(p+1) >= 0 by exact Int.mul_nonneg (by omega) (by omega))
  have he1 : 2*d*(p*(p+1)) <= 4*d*N := by grind
  have he2 : 2*(p+1)*(p*(p+1)) <= 2*d*(p*(p+1)) := by grind
  have he3 : 2*(p+1)*(p*(p+1))-p*p*(2*p+3)=p*p+2*p := by grind
  have hh : p*p >= 0 := Int.mul_nonneg (by omega) (by omega)
  omega

#print axioms baseFour
#print axioms baseRelaxed
#print axioms baseSmall
#print axioms wrapNonneg
#print axioms wrapAtFront
#print axioms baseFiveAtFront
#print axioms twoAfter
#print axioms twoCritical
#print axioms threeAfter
#print axioms threeCritical
#print axioms parityGap
#print axioms exceptionalQuotient
#print axioms exceptionalNumerator
#print axioms largeD
end DegreeTwo137
