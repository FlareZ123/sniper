import Std
import Lean

/-! Independent algebraic core for the BLSS three-season review and cyclic
period/migration shape theorem. Real exponential, Perron-Frobenius and
calculus bridges are proved in the companion manuscript. -/
namespace PeriodShape57

structure Mat3 where
  a : Rat
  b : Rat
  c : Rat
  d : Rat
  e : Rat
  f : Rat
  g : Rat
  h : Rat
  i : Rat
  deriving DecidableEq

def mul (A B : Mat3) : Mat3 :=
  ⟨A.a*B.a+A.b*B.d+A.c*B.g, A.a*B.b+A.b*B.e+A.c*B.h, A.a*B.c+A.b*B.f+A.c*B.i,
   A.d*B.a+A.e*B.d+A.f*B.g, A.d*B.b+A.e*B.e+A.f*B.h, A.d*B.c+A.e*B.f+A.f*B.i,
   A.g*B.a+A.h*B.d+A.i*B.g, A.g*B.b+A.h*B.e+A.i*B.h, A.g*B.c+A.h*B.f+A.i*B.i⟩

def E1 (u v : Rat) : Mat3 := ⟨u,0,0,v,1,0,0,0,1⟩
def E2 (u v : Rat) : Mat3 := ⟨1,0,v,0,1,0,0,0,u⟩
def E3 (u v : Rat) : Mat3 := ⟨1,0,0,0,u,0,0,v,1⟩
def K (u v : Rat) : Mat3 := ⟨0,0,1,u,0,0,v,1,0⟩

def det (A : Mat3) : Rat :=
  A.a*(A.e*A.i-A.f*A.h)-A.b*(A.d*A.i-A.f*A.g)+A.c*(A.d*A.h-A.e*A.g)

def shifted (r : Rat) (A : Mat3) : Mat3 :=
  ⟨r-A.a,-A.b,-A.c,-A.d,r-A.e,-A.f,-A.g,-A.h,r-A.i⟩

-- Chronological product for source (39), not the reversed order (41).
theorem chronological_cube (u v : Rat) :
    mul (E3 u v) (mul (E2 u v) (E1 u v)) =
      mul (K u v) (mul (K u v) (K u v)) := by
  simp [mul,E1,E2,E3,K]
  grind

theorem characteristic_rotating (r u v : Rat) :
    det (shifted r (K u v)) = r^3-v*r-u := by
  simp [det,shifted,K]
  grind

theorem characteristic_monodromy (r u v : Rat) :
    det (shifted r (mul (E3 u v) (mul (E2 u v) (E1 u v)))) =
      (r-u)^3-v^3*r := by
  simp [det,shifted,mul,E1,E2,E3]
  grind

-- The scaled derivative of the level function has initial slope m(n-2l)s.
theorem derivative_initial (m k n l s : Rat) :
    m * ((k - l*s)*((n-l)*s) + l*s*((n-l)*s-k)) =
      k*m*(n-2*l)*s := by grind

-- The k=0 formula agrees with the same initial derivative.
theorem zero_k_initial (m n l s : Rat) :
    m*((n-l)*s-l*s) = m*(n-2*l)*s := by grind

-- The second-order expansion at the fast-switching value ns = Delta.
theorem initial_level (k m n s delta : Rat)
    (h : k+m=delta) (hs : n*s=delta) : k-n*s+m=0 := by grind

-- At the slow-switching level k=l*s with m=k, the level function
-- differs from 1 by the difference of two exponentials. With
-- A=e^(-l*s*t), B=e^(-(n-l)*s*t), the signs are exact.
theorem balanced_level (A B : Rat) : B + (1-A) - 1 = B-A := by grind

theorem balanced_level_lt (A B : Rat) (h : B<A) : B+(1-A)<1 := by grind

theorem balanced_level_gt (A B : Rat) (h : A<B) : 1<B+(1-A) := by grind

-- Relationship of the fast and slow exponents at the migration cutoff,
-- expressed without division.
theorem low_migration_slow_gt (n l delta m : Rat)
    (hn : 0<n) (hd : 0<delta) (h : 2*l<n) (hm : 2*m<=delta) :
    l*delta < n*(delta-m) := by
  have h1 : 0 < (n-2*l)*delta := by
    apply Rat.mul_pos <;> grind
  have h2 : 0 <= n*(delta-2*m) := by
    apply Rat.mul_nonneg <;> grind
  grind

theorem high_migration_slow_lt (n l delta m : Rat)
    (hn : 0<n) (hd : 0<delta) (h : n<2*l) (hm : delta<=2*m) :
    n*(delta-m) < l*delta := by
  have h1 : 0 < (2*l-n)*delta := by
    apply Rat.mul_pos <;> grind
  have h2 : 0 <= n*(2*m-delta) := by
    apply Rat.mul_nonneg <;> grind
  grind

-- Integrating by parts in the migration level comparison gives
-- e^(-ls t) [1+Delta*I-(1-e^(-(n-l)s t))*u].
-- This is the exact scalar identity after k*I=u-1.
theorem migration_level_identity (k m delta u I C : Rat)
    (hd : k+m=delta) (hi : k*I=u-1) :
    C*u+m*I=1+delta*I-(1-C)*u := by grind

-- An exact counterexample to the conjectured untruncated formula:
-- twice the conjectured long-period growth is a+b-m, whereas the
-- actual doubled limit is max(2b,a+b-m).
theorem c2_counterexample : max (2*(-1 : Int)) (1 + (-1) - 3) = -2 ∧
    (1+(-1 : Int)-3) = -3 := by decide

#print axioms chronological_cube
#print axioms characteristic_rotating
#print axioms characteristic_monodromy
#print axioms derivative_initial
#print axioms zero_k_initial
#print axioms initial_level
#print axioms balanced_level
#print axioms balanced_level_lt
#print axioms balanced_level_gt
#print axioms low_migration_slow_gt
#print axioms high_migration_slow_lt
#print axioms migration_level_identity
#print axioms c2_counterexample
end PeriodShape57
