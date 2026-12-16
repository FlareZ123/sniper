import Lean

namespace ReverseShear39

-- Exact recurrence with c=p-1 and F=c+P, after writing F=p^v*u.
theorem recurrence (p v u P c : Nat) (_hc : c = p-1)
    (hF : c+P = p^v*u) :
    c+P*(1+c*p^v) = p^v*(u+c*P) := by
  rw [Nat.mul_add, Nat.mul_one, ← Nat.add_assoc, hF]
  rw [Nat.mul_add, Nat.mul_comm P, ← Nat.mul_assoc]
  congr 1
  ac_rfl

-- The first two critical steps have valuations 2 and 3.
theorem first_step (p : Nat) (hp : 0 < p) :
    (p-1)+(1+(p-1)*p) = p^2 := by
  have h : p-1+1=p := by omega
  calc
    (p-1)+(1+(p-1)*p) = p+(p-1)*p := by omega
    _ = (1+(p-1))*p := by rw [Nat.add_mul, Nat.one_mul]
    _ = p^2 := by rw [Nat.add_comm 1, h, Nat.pow_two]

theorem second_step_factor (p c : Int) (hc : c=p-1) :
    c+(1+c*p)*(1+c*p^2) = p^3*(p^2-2*p+2) := by
  subst c
  simp only [Int.sub_mul, Int.mul_sub, Int.one_mul, Int.mul_one, Int.mul_add, Int.add_mul, Int.pow_succ, Int.pow_zero]
  simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
  have h3 : p * (p * (p * 2)) = 2 * (p * (p * p)) := by ac_rfl
  have h4 : p * (p * (p * (p * 2))) = 2 * (p * (p * (p * p))) := by ac_rfl
  have h4' : p * (2 * (p * (p * p))) = 2 * (p * (p * (p * p))) := by ac_rfl
  omega

-- A small step increases the shifted length budget by at most 3/2.
theorem small_step (s b C : Nat) (h : 2*b <= s+C) :
    2*(s+b+C) <= 3*(s+C) := by omega

-- A large step, followed by any continuing step, increases it by at most 3.
theorem large_pair (s b b' C : Nat) (h1 : b<=s+C) (h2 : b'<=s+C) :
    s+b+b'+C <= 3*(s+C) := by omega

-- A single small step is also bounded by sqrt(3), after squaring.
theorem small_square (a b : Nat) (h : 2*b<=3*a) : b^2<=3*a^2 := by
  have h1 := Nat.pow_le_pow_left h 2
  simp only [Nat.mul_pow] at h1
  simp only [show (2 : Nat)^2 = 4 by decide, show (3 : Nat)^2 = 9 by decide] at h1
  omega

-- Unmatched last step costs at most a factor two.
theorem terminal (s b C : Nat) (h : b<=s+C) : s+b+C<=2*(s+C) := by omega

#print axioms recurrence
#print axioms first_step
#print axioms second_step_factor
#print axioms small_step
#print axioms large_pair
#print axioms small_square
#print axioms terminal
end ReverseShear39
