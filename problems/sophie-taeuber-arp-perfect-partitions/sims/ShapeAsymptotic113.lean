import Std

/-! Discrete arithmetic checks for the exact-area asymptotic.
The Fourier/Weil estimates, Euler summation and real integral are in prose. -/
namespace ShapeAsymptotic113

theorem lower_clip_gate (a b c d K : Int)
    (h : K = 2*a*b-c*c-d*d) :
    K+c*c+d*d-2*a*a = 2*a*(b-a) := by grind

theorem upper_clip_gate (a b c d K : Int)
    (h : K = 2*a*b-c*c-d*d) :
    K+(a-c)^2+(a-d)^2-2*a*a = 2*a*(b-c-d) := by grind

theorem opposite_corner_compare (a c d : Int) :
    (a-c)^2+(a-d)^2-(c*c+d*d) = 2*a*(a-c-d) := by grind

theorem square_scale (x y K : Int) :
    (2*x)^2+(2*y)^2+4*K = 4*(x*x+y*y+K) := by grind

theorem even_from_square_sum (x y : Int) (h : (x*x+y*y)%4=0) :
    x%2=0 ∧ y%2=0 := by
  have sqmod (z : Int) : (z*z)%4=(z%2)*(z%2) := by
    have he : z=2*(z/2)+z%2 := by omega
    have he2 : z*z = 4*((z/2)*(z/2)+(z/2)*(z%2))+(z%2)*(z%2) := by grind
    rw [he2]
    have hb : z%2=0 ∨ z%2=1 := by omega
    rcases hb with hh|hh <;> rw [hh] <;> omega
  rw [Int.add_emod, sqmod x, sqmod y] at h
  have hx : x%2=0 ∨ x%2=1 := by omega
  have hy : y%2=0 ∨ y%2=1 := by omega
  rcases hx with hx|hx <;> rcases hy with hy|hy <;> simp_all

-- The exact local factor for split/inert primes, with x=1/p and z=(chi/p)^v.
-- Clearing the factor 1+x for the inert formula.
theorem inert_euler_factor (p z : Int) :
    (p+1)*p*p - p*(p-1)*(1-z) + (p+1)*z =
      (p*p+1)*(p+z) := by grind

theorem split_euler_factor (p z : Int) :
    p*p+p-p*z-z=(p+1)*(p-z) := by grind

-- For n=2p, the s=1 case has coefficient <= 17/24, and
-- s>=2 has coefficient <= 3/(2*s^2) <= 3/8.
theorem twice_prime_first_gap : (17:Nat) < 24 := by decide

theorem twice_prime_other_gap (s : Nat) (hs : 2 ≤ s) : 3 < 2*s*s := by
  have h : 2*2 ≤ s*s := Nat.mul_le_mul hs hs
  calc
    3 < 8 := by decide
    _ = 2*4 := by decide
    _ ≤ 2*(s*s) := Nat.mul_le_mul_left 2 h
    _ = 2*s*s := (Nat.mul_assoc 2 s s).symm

def countCircle (K q : Nat) : Nat :=
  ((List.range q).flatMap (fun x => (List.range q).filter
    (fun y => (x*x+y*y+K)%q == 0))).length

def count2 : Nat → Nat → Nat
  | 0, _ => 1
  | 1, _ => 2
  | e+2, K => if K%4==0 then 4*count2 e (K/4)
    else if K%2==1 then if K%4==3 then 2^(e+3) else 0
    else if e==0 then 4 else if K%8==6 then 2^(e+3) else 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem two_small :
    ((List.range 12).all (fun k => (List.range 5).all (fun e =>
      countCircle (k+1) (2^e) == count2 e (k+1)))) = true := by decide

#print axioms lower_clip_gate
#print axioms upper_clip_gate
#print axioms opposite_corner_compare
#print axioms square_scale
#print axioms even_from_square_sum
#print axioms inert_euler_factor
#print axioms split_euler_factor
#print axioms twice_prime_first_gap
#print axioms twice_prime_other_gap
#print axioms two_small
end ShapeAsymptotic113
