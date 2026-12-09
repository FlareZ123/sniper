import Lean

open Lean.Grind

namespace MixedThree53

variable {F : Type} [Field F]

-- Common root of the two defining polynomials forces the quadratic determinant.
theorem commonRoot (c u v l mu z : F)
    (hp : (c+u)*z+v=0) (hq : c+l*z+mu=0) :
    (c+u)*(c+mu)-l*v=0 := by
  grind

-- The fractional-linear root of P-YQ modulo X^a-c cannot be constant.
theorem constantRoot (c u v l mu r y₁ y₂ : F)
    (hy : y₁ ≠ y₂)
    (h₁ : (c+u-l*y₁)*r+v-(c+mu)*y₁=0)
    (h₂ : (c+u-l*y₂)*r+v-(c+mu)*y₂=0) :
    (c+u)*(c+mu)-l*v=0 := by
  have hz : (l*r+(c+mu))*(y₁-y₂)=0 := by grind
  have hdiff : y₁-y₂ ≠ 0 := by grind
  rcases Field.of_mul_eq_zero hz with h | h
  · have hq : c+l*r+mu=0 := by grind
    have hp : (c+u)*r+v=0 := by grind
    exact commonRoot c u v l mu r hp hq
  · contradiction

-- Geometric series identity used to read the leading coefficient of the inverse.
def geom (x r : F) : Nat → F
  | 0 => 0
  | n+1 => x * geom x r n + r^n

theorem geomIdentity (x r : F) (n : Nat) :
    (x-r)*geom x r n = x^n-r^n := by
  induction n with
  | zero => simp [geom, Semiring.pow_zero, Semiring.mul_zero, AddCommGroup.sub_self]
  | succ n ih =>
    rw [geom, Semiring.pow_succ, Semiring.pow_succ]
    calc
      (x-r)*(x*geom x r n+r^n) = x*((x-r)*geom x r n)+(x-r)*r^n := by grind
      _ = x*(x^n-r^n)+(x-r)*r^n := by rw [ih]
      _ = x^n*x-r^n*r := by grind

-- Equality of two values theta+1/(theta+c) forces norm one.
theorem sublineCollision (t s c z : F)
    (hne : t ≠ s)
    (ht : (z-t)*(t+c)=1) (hs : (z-s)*(s+c)=1) :
    (t+c)*(s+c)=1 := by
  have h : (t-s)*((t+c)*(s+c)-1)=0 := by grind
  rcases Field.of_mul_eq_zero h with h | h
  · have : t=s := by grind
    contradiction
  · grind

-- Quadratic equation proving the subfield index is at most two.
theorem degreeTwo (t c z : F) (h : (z-t)*(t+c)=1) :
    t*t+(c-z)*t+1-c*z=0 := by grind

-- Degree cutoff: d(b-1)+2a-1 < db+a-1 when d=a+1.
theorem degreeCutoff (a b : Nat) (ha : 2 ≤ a) (hb : 1 ≤ b) :
    (a+1)*(b-1)+(2*a-1) < (a+1)*b+a-1 := by
  have h : b = (b-1)+1 := by omega
  conv => rhs; rw [h, Nat.mul_add]
  omega

#print axioms commonRoot
#print axioms constantRoot
#print axioms geomIdentity
#print axioms sublineCollision
#print axioms degreeTwo
#print axioms degreeCutoff
end MixedThree53
