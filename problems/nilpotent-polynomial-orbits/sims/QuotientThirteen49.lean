import Lean

namespace QuotientThirteen49

def R12 (a : Int) : Int := 1+a+a^2+a^3+a^4+a^5+a^6+a^7+a^8+a^9+a^10+a^11
def R13 (a : Int) : Int := 1+a+a^2+a^3+a^4+a^5+a^6+a^7+a^8+a^9+a^10+a^11+a^12

theorem repunit_step (a : Int) : R13 a = 1+a*R12 a := by
  unfold R12 R13
  grind

theorem split_roots (k : Int) : k*k-k-12=(k-4)*(k+3) := by grind

theorem exact_norm_elimination (a k m : Int) (h : (a-1)*m=k*k-k-12) :
  a^2*(a-1)^3*m+12*a^2*(a-1)^2-a*(a-1)-1 =
  (1+a*(a-1)*k)*(1+a*(a-1)*k-2-a*(a-1)) := by
  calc
    _ = (a*(a-1))^2*((a-1)*m+12)-a*(a-1)-1 := by grind
    _ = _ := by rw [h]; grind

theorem canonical_B (a : Int) : 1+a*(a-1)*(-(a*a+a+1)) = 1+a-a^4 := by grind

theorem canonical_bezout (a : Int) :
  (-35*a^3+51*a^2-54*a+55)*R13 a +
  (-35*a^11+16*a^10-38*a^9-18*a^8-2*a^7-5*a^6-39*a^5-3*a^4+10*a^3-27*a^2-25*a+24)*(1+a-a^4) = 79 := by
  unfold R13
  grind

theorem square_B (a : Int) : 1+a*(a-1)*4=(2*a-1)^2 := by grind

theorem mersenne_identity (a : Int) : 4096*R13 a-8191 =
  (2*a-1)*(2048*a^11+3072*a^10+3584*a^9+3840*a^8+3968*a^7+4032*a^6+4064*a^5+4080*a^4+4088*a^3+4092*a^2+4094*a+4095) := by
  unfold R13
  grind

theorem exact_factor (a k c : Int) :
  let q := a-1
  let B := 1+a*q*k
  1+q*B+(k-1)*B*(B-1)+c*B*(B-1)*(B-a)-1 =
    q*B*(1+a*k*(k-1)+c*q*a*k*(a*k-1)) := by
  dsimp
  grind

theorem adjacent_factor (a k c : Int) :
  let q := a-1
  let B := 1+a*q*k
  B*(1+a*k*(k-1)+c*q*a*k*(a*k-1))-1 =
    a*k*(a*k-1)*(1+q*(k-1+c*B)) := by
  dsimp
  grind

theorem finite_mersenne_checks :
  R13 (4096:Int) % ((2*4096-1)^2) = 66895897 ∧
  R13 (-4095:Int) % ((2*(-4095)-1)^2) = 229348 := by decide

#print axioms repunit_step
#print axioms split_roots
#print axioms exact_norm_elimination
#print axioms canonical_B
#print axioms canonical_bezout
#print axioms square_B
#print axioms mersenne_identity
#print axioms exact_factor
#print axioms adjacent_factor
#print axioms finite_mersenne_checks
end QuotientThirteen49
