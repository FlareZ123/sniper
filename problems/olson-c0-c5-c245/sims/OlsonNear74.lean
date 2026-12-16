import Std

set_option autoImplicit false
namespace OlsonNear74

-- If an integer represents x modulo n, its absolute value is at least
-- the circular distance of x from zero. The span proof uses max j (-j).
theorem residueCost (n x j k : Int) (hn : 0 < n)
    (hx0 : 0 <= x) (hx1 : x < n) (hj : j = x + n*k) :
    min x (n-x) <= max j (-j) := by
  by_cases hk : 0 <= k
  . have hm : 0 <= n*k := Int.mul_nonneg (by omega) hk
    omega
  . have hk' : k <= -1 := by omega
    have hm : n*k <= n*(-1) := Int.mul_le_mul_of_nonneg_left hk' (by omega)
    rw [Int.mul_neg, Int.mul_one] at hm
    omega

-- A middle term costing two uses the entire one-unit slack. Hence an
-- arbitrary initial reserve has zero span potential.
theorem exceptionalSaturation (p t s total : Nat)
    (hUpper : total <= p*(t+1))
    (hLower : s+p*t+p <= total) : s = 0 := by
  rw [Nat.mul_add, Nat.mul_one] at hUpper
  omega

theorem equalitySaturation (p t s total : Nat)
    (hUpper : total <= p*t) (hLower : s+p*t <= total) : s = 0 := by
  omega

-- A torsion shift cannot be hidden by at most p unit-weight terms.
theorem torsionSeparation (p n r span : Nat)
    (hp : 5 <= p) (hn : p*p <= n) (hr : r+p <= p*p)
    (hspan : span+2*p <= r+3) : span+p < n := by omega

theorem oneShort (p r s span : Nat) (hp : 5 <= p)
    (hl : r+s <= span+2*p-2)
    (hu : span+2*p <= r+3) : s <= 1 := by omega

theorem twoShortResidues (p a b : Nat) (hp : 5 <= p)
    (ha : p-2 <= a) (ha' : a < p) (hb : p-2 <= b) (hb' : b < p)
    (hne : Not (a = b)) : a+1 = b \/ b+1 = a := by omega

theorem uniqueShortCount (p a : Nat) (hp : 5 <= p) (ha : a < p) :
    (a+p <= 2*p-3) <-> a <= p-3 := by omega

theorem majorityExceedsCap (p r : Nat) (hp : 5 <= p)
    (hr : 2*p-1 <= r) : p-1 < r-2 := by omega

theorem commonRemainderMajority (p x y : Nat) (hp : 5 <= p)
    (hx : p-3 <= x) (hy : p-3 <= y) : p-2 < x+y := by omega

-- All cyclic start gaps are multiples of p. If the extremal maximum is
-- not attained, a gap is already too short to create even a deletion hole.
theorem gapJump (p a k M : Nat) (hp : 5 <= p)
    (hA : a+2 = p*M) (hLe : p*k <= a+2) (hNe : Not (p*k = a+2)) :
    p*k < a := by
  have hlt : p*k < p*M := by omega
  have hk : k < M := by
    by_cases h : k < M
    . exact h
    . have hge : M <= k := by omega
      have hm := Nat.mul_le_mul_left p hge
      omega
  have hm := Nat.mul_le_mul_left p (show k+1 <= M by omega)
  rw [Nat.mul_add, Nat.mul_one] at hm
  omega

-- The two-term-below structural bound forces e <= 1 once the analytic
-- width theorem applies at r >= 2p-1.
theorem excessCase (p r d e : Nat) (hp : 5 <= p) (hd : 1 <= d)
    (hgap : d+2*p+e <= r+4) (he : 2 <= e) :
    2*p-1 <= r /\ d+2*p <= r+2 := by omega

#print axioms residueCost
#print axioms exceptionalSaturation
#print axioms equalitySaturation
#print axioms torsionSeparation
#print axioms oneShort
#print axioms twoShortResidues
#print axioms uniqueShortCount
#print axioms majorityExceedsCap
#print axioms commonRemainderMajority
#print axioms gapJump
#print axioms excessCase
end OlsonNear74
