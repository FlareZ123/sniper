import Std

namespace DenseSombor70

-- All parameters are integer here; the same algebra over reals is elementary.
-- h = number of S components minus one; R = 2 t_B + m_B.
theorem residual_bound (x s h m ms u v r : Int)
    (hS : 2*(m+v)+u+ms ≤ x+3*(h+1))
    (hB : m+u+2*v+r=s+h) : r ≥ s-x-3-2*h+m+ms := by omega

theorem parity_bound (x s h m mb ms u : Int)
    (hS : (u+ms)%2=(x-h-1)%2)
    (hB : (m+u+mb)%2=(s+h)%2) :
    (m+mb+ms)%2=(s-x-3)%2 := by omega

theorem pos_le_sum (d h r : Int) (hh : h ≥ 0) (hr : r ≥ 0) (hb : r ≥ d-2*h) :
    max 0 d ≤ r+2*h := by omega

theorem parity_low (x h u ms : Int) (hu : u ≥ 0) (hm : ms ≥ 0)
    (hh : h ≥ 0) (hp : (u+ms)%2=(x-h-1)%2) :
    (x-1)%2 ≤ 3*h+u+ms := by omega

-- A scaled integer version of the cost bound, valid for arbitrary nonnegative
-- coefficient sizes. No rational approximation of a real norm is assumed.
theorem cost_bound (a c delta b h r m mb ms u d x : Int)
    (ha : a ≥ 0) (hc : c ≥ 0) (hd : delta ≥ 0) (hb : b ≥ a+c)
    (hh : h ≥ 0) (hr : r ≥ 0) (hm : m ≥ 0) (hmb : mb ≥ 0)
    (hms : ms ≥ 0) (hu : u ≥ 0)
    (hR : r ≥ d-2*h)
    (hp1 : (m+mb+ms)%2=d%2)
    (hp2 : (u+ms)%2=(x-h-1)%2) :
    (3*c+2*delta)*h+delta*r+a*(m+mb)+c*u+b*ms ≥
      delta*(max 0 d)+a*(d%2)+c*((x-1)%2) := by
  have p1 : d%2 ≤ m+mb+ms := by omega
  have p2 := parity_low x h u ms hu hms hh hp2
  have p3 := pos_le_sum d h r hh hr hR
  have a1 := Int.mul_le_mul_of_nonneg_left p1 ha
  have a2 := Int.mul_le_mul_of_nonneg_left p2 hc
  have a3 := Int.mul_le_mul_of_nonneg_left p3 hd
  have a4 := Int.mul_le_mul_of_nonneg_right hb hms
  have c1 : c*(3*h)=3*c*h := by
    rw [← Int.mul_assoc, Int.mul_comm c 3]
  have c2 : delta*(2*h)=2*delta*h := by
    rw [← Int.mul_assoc, Int.mul_comm delta 2]
  simp only [Int.mul_add, Int.add_mul] at a1 a2 a3 a4 ⊢
  omega

theorem strict_component_cost (c h : Int) (hc : c > 0) (hh : h > 0) :
    3*c*h-c > 0 := by
  have h1 : 1 ≤ h := by omega
  have h2 := Int.mul_le_mul_of_nonneg_left h1 (show 0 ≤ 3*c by omega)
  omega

theorem offcycle_defect (d : Int) (hd : d ≥ 1) :
    (d-2)*(d-3)+2 ≥ 2 := by
  by_cases h : d ≤ 2
  · have h1 : 0 ≤ 2-d := by omega
    have h2 : 0 ≤ 3-d := by omega
    have h3 := Int.mul_nonneg h1 h2
    simp only [Int.sub_mul, Int.mul_sub] at h3 ⊢
    omega
  · have h1 : 0 ≤ d-2 := by omega
    have h2 : 0 ≤ d-3 := by omega
    have h3 := Int.mul_nonneg h1 h2
    omega

theorem shared_defect (u b : Int) :
    (2+2*u+b)*(1+2*u+b)-2*(1+u) = (2*u+b)*(2*u+b)+4*u+3*b := by
  simp only [Int.mul_add, Int.add_mul]
  omega

#print axioms residual_bound
#print axioms parity_bound
#print axioms pos_le_sum
#print axioms parity_low
#print axioms cost_bound
#print axioms strict_component_cost
#print axioms offcycle_defect
#print axioms shared_defect
end DenseSombor70
