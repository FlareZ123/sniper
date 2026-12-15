import Lean
set_option maxHeartbeats 4000000
namespace AffineConicClosure55

theorem dependent_odd_factor (r d : Int) :
    (1-r^8)*d^2+5*(r^2-1) = (1-r^2)*((1+r^2+r^4+r^6)*d^2-5) := by grind

theorem fourth_sum_mod5 : ∀ u v : Fin 5,
    u.val ≠ 0 ∨ v.val ≠ 0 →
    (u.val^4+v.val^4) % 5 ≠ 0 := by decide

theorem odd_fourth_mod16 : ∀ u : Fin 16,
    u.val % 2 = 1 → u.val^4 % 16 = 1 := by decide

theorem difference_from_double (u v : Int) :
    (u^4+v^4)^2 - 4*(u*v)^4 = (u^4-v^4)^2 := by grind

theorem symmetric_norm (l c : Int) :
    ((l+c)^2-5)^2+((l-c)^2-5)^2 =
    2*(l^2+3*c^2-5)^2+8*c^2*(5-2*c^2) := by grind

theorem h_s_compare (p q : Int) :
    25*(p-q)^2-24*(p^2+q^2) = p^2-50*p*q+q^2 := by grind

theorem h_s_discriminant (p q : Int) :
    (p-25*q)^2-624*q^2 = p^2-50*p*q+q^2 := by grind

theorem s_s_min_compare (C D : Int) :
    C*(5-2*C)-D*(5-2*D) = (C-D)*(5-2*(C+D)) := by grind

-- Eight times f((L+m)/2)+f((L-m)/2), in squared coordinates s=L^2, t=m^2.
def eightF (s t : Int) : Int := s^2+6*s*t+t^2-40*(s+t)

theorem c_split (s b : Int) :
    eightF s (s+b) = 8*s^2+8*(b-10)*s+b^2-40*b := by grind [eightF]

theorem c_nonsplit (s b : Int) :
    eightF s (-7*s+b) = 8*s^2+8*(30-b)*s+b^2-40*b := by grind [eightF]

theorem conjugate_poly (l m : Int) :
    (l+m)^4-10*(l+m)^2+(l-m)^4-10*(l-m)^2 =
    2*(l^4+6*l^2*m^2+m^4-10*(l^2+m^2)) := by grind

theorem constant_factor (b C : Int) :
    b^2-10*b-(C^2-10*C) = (b-C)*(b+C-10) := by grind

theorem branch1 (P C : Int) :
    let G := -(3*C-5)*(P-1)
    (P^2-1)*(C-5)^2+6*P*G*(C-5)+G^2 =
    -4*(P-1)*((2*C^2-20*C+25)*P+2*C^2-5*C) := by grind

theorem branch2 (P C : Int) :
    let G := -(3*C*P+3*C-25*P-5)
    (P^2-1)*(C-5)^2+6*P*G*(C-5)+G^2 =
    -4*(P-1)*((2*C^2-20*C+25)*P+2*C^2-5*C) := by grind

theorem branch2_P1 (s C : Int) (hs : 0 ≤ s) (h : 25 ≤ s+C) :
    10-C-6*s < 0 := by omega

theorem denominator_form (C : Int) :
    2*C^2-20*C+25 = 2*(C-5)^2-25 := by grind

theorem denominator_large (C : Int) (h : 9 ≤ C) :
    0 < 2*C^2-20*C+25 := by
  have hh : 0 ≤ (C-9)*(C-9) := Int.mul_nonneg (by omega) (by omega)
  have he : 2*C^2-20*C+25 = 2*((C-9)*(C-9))+16*(C-9)+7 := by grind
  omega

theorem p_at_one : (1: Int)*(5-2*1)=3 ∧ 2*(1:Int)^2-20*1+25=7 := by decide
theorem p_at_four : (4: Int)*(5-2*4) = -12 ∧ 2*(4:Int)^2-20*4+25 = -23 := by decide

#print axioms dependent_odd_factor
#print axioms fourth_sum_mod5
#print axioms odd_fourth_mod16
#print axioms difference_from_double
#print axioms symmetric_norm
#print axioms h_s_compare
#print axioms h_s_discriminant
#print axioms s_s_min_compare
#print axioms c_split
#print axioms c_nonsplit
#print axioms conjugate_poly
#print axioms constant_factor
#print axioms branch1
#print axioms branch2
#print axioms branch2_P1
#print axioms denominator_form
#print axioms denominator_large
#print axioms p_at_one
#print axioms p_at_four
end AffineConicClosure55
