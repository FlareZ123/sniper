import Std

namespace PrimePlane113

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def need (m : Nat) : Nat := (m+1)^2/4+1

-- The two inequalities underlying the sharp half-size threshold.
theorem half_small (p r a k : Nat) (hp : 1 <= p)
    (hr : r*(r+1) <= p-1) (ha : a <= r) (ht : a+k+r <= p) :
    (a+k)*(a+k+1)+2 <= (p+1)*(k+1) := by
  have hA : a*(a+1) <= r*(r+1) := Nat.mul_le_mul ha (by omega)
  have hB : 2*a+k <= p := by omega
  have hC : k*(2*a+k) <= k*p := Nat.mul_le_mul_left k hB
  simp only [Nat.mul_add,Nat.add_mul,Nat.mul_one,Nat.one_mul] at *
  rw [Nat.mul_comm a k] at *
  rw [Nat.mul_comm p k]
  rw [show k*(2*a) = 2*(k*a) by ac_rfl] at hC
  omega

theorem half_large (p r a k : Nat)
    (hr : p <= (r+1)*(r+2)) (ha : r+1 <= a) (ht : a+k+r <= p) :
    (a+k)*(a+k+1)+2 <= (k+1)*(a*(a+1)+2) := by
  have hs : (r+1)*(r+1) <= a*a := Nat.mul_le_mul ha ha
  have hbound : a+k <= a*a+1 := by
    simp only [Nat.mul_add,Nat.add_mul,Nat.mul_one,Nat.one_mul] at hr hs
    omega
  have hC : k*(a+k) <= k*(a*a+1) := Nat.mul_le_mul_left k hbound
  simp only [Nat.mul_add,Nat.add_mul,Nat.mul_one,Nat.one_mul] at *
  rw [Nat.mul_comm a k] at *
  omega

-- Integral triangle bound for two balanced halves.
theorem balanced (t : Nat) :
    2 * need (2*t) = 2*t*(t+1)+2 := by
  unfold need
  simp only [Nat.pow_two,Nat.add_mul,Nat.mul_add,Nat.mul_one,Nat.one_mul]
  have h : (2*t)*(2*t) = 4*(t*t) := by ac_rfl
  rw [h, show 2*t*t = 2*(t*t) by ac_rfl]
  omega

theorem balanced_odd (t : Nat) :
    2 * need (2*t+1) = t*(t+1)+(t+1)*(t+2)+2 := by
  unfold need
  simp only [Nat.pow_two,Nat.add_mul,Nat.mul_add,Nat.mul_one,Nat.one_mul]
  have h : (2*t)*(2*t) = 4*(t*t) := by ac_rfl
  rw [h, Nat.mul_comm t 2]
  omega

end PrimePlane113

#print axioms PrimePlane113.half_small
#print axioms PrimePlane113.half_large
#print axioms PrimePlane113.balanced
#print axioms PrimePlane113.balanced_odd
