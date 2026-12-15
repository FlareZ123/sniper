import Std

namespace LineLayers27

-- The even-size field automorphism raises primitive 2*l-th roots to l-1.
theorem evenReflectionCoprime (l : Nat) (hl : 2 ≤ l) (he : l%2=0) :
    Nat.Coprime (l-1) (2*l) := by
  apply Nat.Coprime.mul_right
  · change Nat.gcd (l-1) 2=1
    rw [Nat.gcd_comm, Nat.gcd_rec]
    have hm : (l-1)%2=1 := by omega
    rw [hm]
    decide
  · change Nat.gcd (l-1) l=1
    rw [Nat.gcd_comm]
    have h := Nat.gcd_sub_self_left (m:=l-1) (n:=l) (by omega)
    rw [← h]
    have hs : l-(l-1)=1 := by omega
    rw [hs]
    simp

-- Integer audit of the purely multiplicative two-moment cancellation;
-- the analytic proof applies the same cancellation over the reals.
theorem twoPointMoments (a b x y : Int) (ha : a ≠ 0) (hx : x ≠ 0)
    (h1 : a*x=b*y) (h2 : (a*x)*x=(b*y)*y) : x=y := by
  have hz : a*x ≠ 0 := Int.mul_ne_zero ha hx
  apply Int.eq_of_mul_eq_mul_left hz
  calc
    (a*x)*x = (b*y)*y := h2
    _ = (a*x)*y := by rw [h1]

-- Seidel trace identity after clearing the nonzero multiplicity denominator.
theorem endpointRank (m t : Int) (hm : 2 ≤ m)
    (h : m*t=m*((m-1)*(m-t))) : t=m-1 := by
  have hm0 : m ≠ 0 := by omega
  have ht := Int.eq_of_mul_eq_mul_left hm0 h
  rw [Int.mul_sub, Int.sub_mul, Int.sub_mul] at ht
  have ht' : m*t=m*(m-1) := by
    rw [Int.mul_sub]
    omega
  exact Int.eq_of_mul_eq_mul_left hm0 ht'

theorem oddCenter (l : Nat) (hl : 3 ≤ l) (ho : l%2=1) :
    let r := (l-1)/2
    1 ≤ r ∧ l-r=r+1 ∧ r+2 ≤ l := by omega

#print axioms evenReflectionCoprime
#print axioms twoPointMoments
#print axioms endpointRank
#print axioms oddCenter
end LineLayers27
