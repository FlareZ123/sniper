import Std

namespace FourCorner67

theorem rank_gate (m x y : Nat) (hm : m <= 5) (h : x+y <= m) :
    x <= 2 ∨ y <= 2 := by omega

theorem singleton_gate (a b c : Nat) (ha : 0 < a) (hb : 0 < b)
    (hc : 0 < c) (h : a+b+c <= 5) : a = 1 ∨ b = 1 ∨ c = 1 := by omega

theorem squarefull_exponent (a : Nat) (h : 2 <= a) : a <= 3*(a/2) := by omega

theorem group_ratio (x x0 z s s0 : Int)
    (h : x*z=s) (h0 : x0*z=s0) : s0*x=s*x0 := by grind

theorem group_child_ratio (x y z s c : Int)
    (h : x*z=s) (hc : x*y=c) : s*y=c*z := by grind

theorem two_group_linear (D w h a b k l B1 B2 A g r p S e : Int)
    (hA : A=g*B1*B2) (hp : p*p=r*A+S) (harea : w*h=A+e)
    (hw : D*w=a*p+k*B1) (hh : D*h=b*p+l*B1)
    (hab : a*b*S=D*D*e) (hn : B1 ≠ 0) :
    (a*l+b*k)*p+k*l*B1=g*(D*D-a*b*r)*B2 := by
  have hm : D*D*(A+e)=(a*p+k*B1)*(b*p+l*B1) := by grind
  have hz : B1*((a*l+b*k)*p+k*l*B1-g*(D*D-a*b*r)*B2)=0 := by grind
  have hzero : (a*l+b*k)*p+k*l*B1-g*(D*D-a*b*r)*B2=0 := by
    exact (Int.mul_eq_zero.mp hz).resolve_left hn
  omega

theorem two_group_pell (N v u t B1 B2 p S : Int)
    (hp : p*p=N*B1*B2+S) (hl : u*p+v*B1=t*B2) :
    (2*N*v*B1+N*u*p)*(2*N*v*B1+N*u*p) -
      (N*N*u*u+4*N*v*t)*p*p = -4*N*v*t*S := by grind

theorem discriminant_scaled (r a b k l D : Int) :
    r*(a*l+b*k)*(a*l+b*k)+4*k*l*(D*D-a*b*r) =
      r*(a*l-b*k)*(a*l-b*k)+4*D*D*k*l := by grind

theorem square_nonnegative (x : Int) : 0 <= x*x := by
  rcases Int.le_total 0 x with h | h
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos h h

theorem discriminant_positive (r a b k l D : Int)
    (hr : 0 < r) (hD : 0 < D) (hab : D*D < a*b*r) (hkl : k*l ≠ 0) :
    0 < r*(a*l+b*k)*(a*l+b*k)+4*k*l*(D*D-a*b*r) := by
  by_cases hv : 0 < k*l
  · rw [discriminant_scaled]
    have hp : 0 < (4*D*D)*(k*l) :=
      Int.mul_pos (Int.mul_pos (Int.mul_pos (by decide : (0 : Int) < 4) hD) hD) hv
    have hs : 0 <= r*((a*l-b*k)*(a*l-b*k)) :=
      Int.mul_nonneg (Int.le_of_lt hr) (square_nonnegative _)
    have hh := Int.add_pos_of_nonneg_of_pos hs hp
    simpa only [Int.mul_assoc] using hh
  · have hn : k*l < 0 := by omega
    have hc : D*D-a*b*r < 0 := by omega
    have hp : 0 < 4*((k*l)*(D*D-a*b*r)) :=
      Int.mul_pos (by decide : (0 : Int) < 4) (Int.mul_pos_of_neg_of_neg hn hc)
    have hs : 0 <= r*((a*l+b*k)*(a*l+b*k)) :=
      Int.mul_nonneg (Int.le_of_lt hr) (square_nonnegative _)
    have hh := Int.add_pos_of_nonneg_of_pos hs hp
    simpa only [Int.mul_assoc] using hh

theorem crossed_strip_identity (u v p : Int) :
    (u+v-p)*(p*p*v+p*p*u-p*u*v)-p*p*u*v =
      -p*(u+v)*(u-p)*(v-p) := by grind

def equalFourPoints : List (Int × Int) :=
  [(24,6),(6,24),(12,12),(18,8),(8,18),(16,9),(9,16),
   (-24,-6),(-6,-24),(-12,-12),(-18,-8),(-8,-18),(-16,-9),(-9,-16)]

theorem equal_four_product : equalFourPoints.all (fun a => a.1*a.2 == 144) = true := by decide

theorem equal_four_distinct : equalFourPoints.Nodup := by decide

end FourCorner67

#print axioms FourCorner67.rank_gate
#print axioms FourCorner67.singleton_gate
#print axioms FourCorner67.squarefull_exponent
#print axioms FourCorner67.group_ratio
#print axioms FourCorner67.group_child_ratio
#print axioms FourCorner67.two_group_linear
#print axioms FourCorner67.two_group_pell
#print axioms FourCorner67.discriminant_scaled
#print axioms FourCorner67.square_nonnegative
#print axioms FourCorner67.discriminant_positive
#print axioms FourCorner67.crossed_strip_identity
#print axioms FourCorner67.equal_four_product
#print axioms FourCorner67.equal_four_distinct
