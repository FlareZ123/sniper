import Std

namespace Boole81

-- A truncated formal power series over Q; these checks establish universal
-- coefficient identities, not the analytic transfer-operator estimates.
abbrev Series := Nat → Rat

def sumTo (f : Nat → Rat) : Nat → Rat
  | 0 => f 0
  | n+1 => sumTo f n + f (n+1)

def mul (f g : Series) : Series := fun n =>
  sumTo (fun i => f i * g (n-i)) n

def add (f g : Series) : Series := fun n => f n + g n

def scale (c : Rat) (f : Series) : Series := fun n => c * f n

def one : Series := fun n => if n = 0 then 1 else 0

def shift (f : Series) : Series := fun n => match n with
  | 0 => 0
  | n+1 => f n

def fourth (A B C D E : Rat) : Series := fun n => match n with
  | 1 => 1
  | 2 => A
  | 3 => A^2+B-C
  | 4 => A^3+3*A*B+D-2*C*A-E
  | _ => 0

def weight (C E : Rat) : Series := fun n => match n with
  | 0 => 1
  | 2 => -C
  | 3 => -E
  | _ => 0

def rhs (A B C D E : Rat) : Series :=
  let e := fourth A B C D E
  let expz := add one (add (scale A e)
    (add (scale B (mul e e)) (scale D (mul (mul e e) e))))
  shift (mul expz (weight C E))

-- The displayed e-series solves the exact truncated scalar equation
-- e = t*(1+A*e+B*e^2+D*e^3)*(1-C*t^2-E*t^3) modulo t^5.
theorem fourth_order (A B C D E : Rat) (n : Nat) (hn : n ≤ 4) :
    fourth A B C D E n = rhs A B C D E n := by
  have h : n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 := by omega
  rcases h with h | h | h | h | h <;> subst n <;>
    simp [fourth, rhs, shift, mul, add, scale, one, weight, sumTo] <;> grind

-- Algebra behind the speed-ratio comparison for a monotone inverse run.
theorem speed_ratio_cleared (a u v : Rat) :
    u * (a * v + 1) - v * (a * u + 1) = u - v := by grind

-- Cleared-denominator identity g(v)/g(u) = 1+1/(uv) when
-- u-v=a+1/u and g(x)=a+1/x. This is the exact step used in the
-- negative inverse excursion speed estimate.
theorem inverse_speed_step (a u v : Rat) (h : u*u - u*v = a*u + 1) :
    u*u * (a*v+1) = (a*u+1)*(u*v+1) := by grind

-- Entropy division: if a leading equation is a = theta*(H-L*a*log(1/a))
-- then theta = a/H+L*a^2*log(1/a)/H^2 up to next order. The cancellation
-- after replacing H^-1 by an arbitrary reciprocal h is exact.
theorem entropy_log_cancellation (H h L : Rat) (hh : H*h = 1) :
    H*(L*h*h) - L*h = 0 := by grind

#print axioms fourth_order
#print axioms speed_ratio_cleared
#print axioms inverse_speed_step
#print axioms entropy_log_cancellation
end Boole81
