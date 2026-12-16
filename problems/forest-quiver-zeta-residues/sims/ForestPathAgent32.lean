import Std

theorem twoPoleNumerator (z d B C : Int) :
    z * (1-d*B) * (1-d*C) - d * (1-z*B) * (1-z*C)
      = (z-d) * (1-z*d*B*C) := by
  grind

theorem nextPoleDegree (s P w j v : Int) (hw : 0 < w) (hj : 0 < j) :
    v + j * P - s < v + (j+1) * (P+w) - (s+P) := by
  have hpos : 0 < (j+1)*w := Int.mul_pos (by omega) hw
  have heq : v + (j+1) * (P+w) - (s+P) = v + j*P - s + (j+1)*w := by grind
  omega

theorem tiedCase (a b w A S : Nat) (hab : b <= a) (hwa : a <= w)
    (hS : a+A+w <= S) (htie : S = a+b+A) : a = b ∧ w = b := by
  omega

theorem exceptionalExponent (M A e : Int) :
    A-(2*e+A)-(M-e)-2*M+(M+e+A)+(M-e-A)+(M+e) = 0 := by
  omega

#print axioms twoPoleNumerator
#print axioms nextPoleDegree
#print axioms tiedCase
#print axioms exceptionalExponent
