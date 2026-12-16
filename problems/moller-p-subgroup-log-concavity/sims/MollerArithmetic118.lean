import Std

namespace Moller118

-- The actual midpoint rounding used in the geometric-event proof.
theorem midpoint_floor (a b c d k : Int)
    (h : c + d ≤ a + b + 2*k) :
    (c+d)/2 ≤ (a+b)/2 + k := by omega

theorem midpoint_ceil (a b c d k : Int)
    (h : c+d ≤ a+b+2*k) :
    (c+d+1)/2 ≤ (a+b+1)/2+k := by omega

theorem midpoint_mass (a b : Int) :
    (a+b)/2 + (a+b+1)/2 = a+b := by omega

-- Cleared-denominator scalar transfer in the low-d regime.
theorem collision_linear (N d : Nat) (h : d*(d-1)*(d+1) ≤ N) :
    N*d + d*(d-1)*(d+1) ≤ N*(d+1) := by
  calc
    N*d + d*(d-1)*(d+1) ≤ N*d+N := Nat.add_le_add_left h _
    _ = N*(d+1) := by rw [Nat.mul_add, Nat.mul_one]

-- The high-d sufficient condition propagates upwards for every q >= 2.
theorem high_propagates (q m d : Nat) (hq : 2 ≤ q)
    (h : 2*(m-1)*(d+1) ≤ q^d) :
    2*(m-1)*(d+1+1) ≤ q^(d+1) := by
  rw [Nat.pow_succ]
  calc
    2*(m-1)*(d+1+1) ≤ 2*(m-1)*((d+1)*2) :=
      Nat.mul_le_mul_left _ (by omega)
    _ = (2*(m-1)*(d+1))*2 := by ac_rfl
    _ ≤ q^d*2 := Nat.mul_le_mul_right _ h
    _ ≤ q^d*q := Nat.mul_le_mul_left _ hq

-- Compact inductive bounds used to cover all m >= 5.
theorem cubic_power (n : Nat) (hn : 5 ≤ n) :
    n*(n-1)*(n+1) ≤ 4^n := by
  induction n with
  | zero => omega
  | succ n ih =>
      by_cases h : 5 ≤ n
      · have old := ih h
        have hs : n+2 ≤ (n-1)*4 := by omega
        rw [Nat.pow_succ]
        calc
          (n+1)*(n+1-1)*(n+1+1) = (n*(n+1))*(n+2) := by
            rw [show n+1-1 = n by omega, show n+1+1 = n+2 by omega]
            ac_rfl
          _ ≤ (n*(n+1))*((n-1)*4) := Nat.mul_le_mul_left _ hs
          _ = (n*(n-1)*(n+1))*4 := by ac_rfl
          _ ≤ 4^n*4 := Nat.mul_le_mul_right _ old
      · have e : n = 4 := by omega
        subst n
        decide

theorem high_base (n : Nat) (hn : 5 ≤ n) :
    2*(n-1)*(n+2) ≤ 2^(n+1) := by
  induction n with
  | zero => omega
  | succ n ih =>
      by_cases h : 5 ≤ n
      · have old := ih h
        have a : n*(n+3) ≤ (n+1)*(n+2) := by
          rw [Nat.mul_add, Nat.add_mul, Nat.mul_add]
          omega
        have b : n+1 ≤ 2*(n-1) := by omega
        rw [Nat.pow_succ]
        calc
          2*(n+1-1)*(n+1+2) = 2*(n*(n+3)) := by simp [Nat.mul_assoc]
          _ ≤ 2*((n+1)*(n+2)) := Nat.mul_le_mul_left _ a
          _ ≤ 2*((2*(n-1))*(n+2)) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ b)
          _ = (2*(n-1)*(n+2))*2 := by ac_rfl
          _ ≤ 2^(n+1)*2 := Nat.mul_le_mul_right _ old
      · have e : n = 4 := by omega
        subst n
        decide

-- Multiplicative exact binomial evaluator on finite n,d. The analytic text
-- supplies its elementary binomial identity. Natural subtraction gives zero
-- after the first k > n.
def binom (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => binom n k * (n-k) / (k+1)

def s3 (d : Nat) : Int :=
  21*(binom 8 d : Int)-28*(binom 4 d : Int)+8*(binom 1 d : Int)

def s4 (d : Nat) : Int :=
  315*(binom 64 d : Int)-630*(binom 32 d : Int)+140*(binom 16 d : Int)
    +240*(binom 8 d : Int)-64*(binom 1 d : Int)

theorem exact_3_2 :
    s3 2 = 420 ∧ s3 3 = 1064 ∧ s3 4 = 1442 ∧ s3 5 = 1176 ∧
    s3 3*s3 3-s3 2*s3 4 = 526456 ∧
    s3 4*s3 4-s3 3*s3 5 = 828100 := by decide

theorem exact_4_2 :
    s4 4 = 177760240 ∧ s4 5 = 2275479360 ∧ s4 6 = 23047152800 ∧
    s4 5*s4 5-s4 4*s4 6 = 1080938904741337600 := by decide

theorem small_thresholds :
    2*1*3 ≤ 2^3 ∧ 3*2*4 ≤ 3^3 ∧ 4*3*5 ≤ 2^6 ∧
    2*2*6 ≤ 2^5 ∧ 2*3*7 ≤ 2^6 ∧
    2*2*5 ≤ 3^4 ∧ 2*3*6 ≤ 3^5 ∧
    6*6*binom 32 5 < binom 64 5 := by decide

#print axioms midpoint_floor
#print axioms midpoint_ceil
#print axioms midpoint_mass
#print axioms collision_linear
#print axioms high_propagates
#print axioms cubic_power
#print axioms high_base
#print axioms exact_3_2
#print axioms exact_4_2
#print axioms small_thresholds
end Moller118
