import Std

namespace StarStability113

-- Integer arithmetic in the private-row wrap/nonwrap construction.
theorem nonwrap_weight (d e c g u : Int) (h : e*c = d*u+g) :
    (d-e)*c+g = d*(c-u) := by
  simp only [Int.sub_mul, Int.mul_sub]
  omega

theorem wrap_private (d e a c g b u : Int)
    (ha : e*a = d*b) (hc : e*c = d*u+g) :
    e*(a-c)+g = d*(b-u) := by
  simp only [Int.mul_sub]
  omega

theorem wrap_shared (d e a c g b u : Int)
    (ha : e*a = d*b) (hc : e*c = d*u+g) :
    (d-e)*(a-c) = d*((a-b)-(c-u))+g := by
  simp only [Int.sub_mul, Int.mul_sub]
  omega

-- For coprime normalized exponents, the middle inverse is unavailable
-- unless a=2. The two sides of the half-bound are purely integral.
theorem below_half (a c : Nat) (h : 2*c < a) : 2*c <= a-1 := by omega
theorem above_half (a c : Nat) (hc : c < a) (h : a < 2*c) :
    2*(a-c) <= a-1 := by omega
theorem charge_shared (a c u v M : Nat) (hcv : c=u+v) (hm : M<=v)
    (h : 2*c < a) : 2*(u+M) <= a-1 := by omega

-- In the identical-exponent family the bound holds with no rounding loss
-- for t>=2. The hypothesis on the inverse is the elementary gcd fact.
theorem clone_half (a c u t : Nat) (ha : 2 <= a) (hc : 0<c)
    (hca : c<a) (hu : u<c) (ht : 2<=t)
    (hmid : 2*c=a -> a=2) :
    2 * min (t*(a-c)) (c+(t-1)*u) <= t*(a-1) := by
  by_cases h : 2*c<a
  · have h1 : 2*c<=a-1 := by omega
    have h2 : c+(t-1)*u <= t*c := by
      have hm := Nat.mul_le_mul_left (t-1) (show u<=c by omega)
      have ht' : 1+(t-1) = t := by omega
      calc
        c+(t-1)*u <= c+(t-1)*c := by omega
        _ = (1+(t-1))*c := by rw [Nat.add_mul, Nat.one_mul]
        _ = t*c := by rw [ht']
    calc
      2 * min (t*(a-c)) (c+(t-1)*u) <= 2*(c+(t-1)*u) := Nat.mul_le_mul_left 2 (Nat.min_le_right ..)
      _ <= 2*(t*c) := Nat.mul_le_mul_left 2 h2
      _ = t*(2*c) := by rw [Nat.mul_left_comm]
      _ <= t*(a-1) := Nat.mul_le_mul_left t h1
  · by_cases h' : a<2*c
    · have h1 : 2*(a-c)<=a-1 := by omega
      calc
        2 * min (t*(a-c)) (c+(t-1)*u) <= 2*(t*(a-c)) := Nat.mul_le_mul_left 2 (Nat.min_le_left ..)
        _ = t*(2*(a-c)) := by rw [Nat.mul_left_comm]
        _ <= t*(a-1) := Nat.mul_le_mul_left t h1
    · have ha2 := hmid (by omega)
      have hc1 : c=1 := by omega
      have hu0 : u=0 := by omega
      simp [ha2,hc1,hu0]
      omega

-- Accounting for order-two private rows: at most one unit of shared cost
-- survives, and it fits the ceiling half-bound whenever such a row exists.
theorem half_rounding (R r B K : Nat) (hR : r<=R)
    (hB : 2*B <= R-r) (hK : K<=B+(if r=0 then 0 else 1)) :
    2*K <= R+1 := by
  split at hK <;> omega

example : min (2*(8-5)) (5+(2-1)*3) = 6 := by decide
example : min (2*(7-3)) (3+(2-1)*2) = 5 := by decide

end StarStability113

#print axioms StarStability113.nonwrap_weight
#print axioms StarStability113.wrap_private
#print axioms StarStability113.wrap_shared
#print axioms StarStability113.below_half
#print axioms StarStability113.above_half
#print axioms StarStability113.charge_shared
#print axioms StarStability113.clone_half
#print axioms StarStability113.half_rounding
