import Std

/-! Universal scalar identities for the fixed-rank Laguerre reduction.
The analytic interval, Sturm, complex-analytic and continued-fraction bridges
are given in the accompanying manuscript, not asserted as Lean axioms. -/
namespace FiskFixedRank77

-- Contiguous coefficient identity, after cancellation of the common
-- falling factorial and rising-factorial denominator.
theorem contiguous (N m j : Int) :
    N * (m+j) - m * (N-j) = j * (N+m) := by grind

-- The denominator-shift identity f(N,m)-f(N,m+1).
theorem denominatorShift (m j : Int) : (m+j)-m=j := by omega

-- Alternating CF coefficient normalization with nu=N+m/2,
-- written in doubled integer units to avoid division.
theorem evenCoefficient (N m r : Int) :
    (2*N+m)-(m+2*r)=2*(N-r) := by omega

theorem oddCoefficient (N m r : Int) :
    (2*N+m)+(m+2*r)=2*(N+m+r) := by omega

-- The moment identities, after clearing denominators and i factors.
-- eta=2u-1, so w_(d+1) is proportional to eta-1 and
-- w_(d+1)+w_(d+2) has one additional factor 2u.
theorem evenMoment (u : Int) : u*((2*u-1)-1)= -2*u*(1-u) := by grind

theorem oddMoment (u : Int) :
    u*((2*u-1)-1)*(1+(2*u-1))= -4*u*u*(1-u) := by grind

-- Coarse Chebyshev coefficient l1 bound: if previous terms are
-- at most 3^j, the next is at most 3^(j+2).
theorem chebStep (j : Nat) : 2*3^(j+1)+3^j <= 3^(j+2) := by
  have h1 : (3:Nat)^(j+1) = 3^j * 3 := Nat.pow_succ 3 j
  have h2 : (3:Nat)^(j+2) = 3^(j+1) * 3 := Nat.pow_succ 3 (j+1)
  rw [h2,h1]
  omega

-- Threshold T >=128*k^4 makes the first correction <=1/(32*k).
theorem endpointThreshold (k : Nat) : 32*k*(4*k^3)=128*k^4 := by grind

-- T >=48*k*3^(k-1)*R, with R^2>=B, makes the remaining
-- perturbation <=1/(32*k); this is the exact cleared inequality.
theorem residueThreshold (k B R : Nat) (h : B <= R^2) :
    32*k*(72*k*9^(k-1)*B) <= (48*k*3^(k-1)*R)^2 := by
  have hpow : 9^(k-1) = (3^(k-1))^2 := by
    rw [show (9:Nat)=3^2 by decide, ← Nat.pow_mul, Nat.mul_comm, Nat.pow_mul]
  rw [hpow]
  have heq : 32*k*(72*k*(3^(k-1))^2*R^2) = (48*k*3^(k-1)*R)^2 := by grind
  rw [← heq]
  exact Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ h)

-- A tail contraction product with positive integer factors.
-- c_j <=2, |zeta|<=5Y/3, and denominator squared >=d^2/2
-- give 20Y/3<7Y; clearing the denominator is exact.
theorem contractionScalar : (20:Nat)<3*7 := by decide

#print axioms contiguous
#print axioms denominatorShift
#print axioms evenCoefficient
#print axioms oddCoefficient
#print axioms evenMoment
#print axioms oddMoment
#print axioms chebStep
#print axioms endpointThreshold
#print axioms residueThreshold
#print axioms contractionScalar
end FiskFixedRank77
