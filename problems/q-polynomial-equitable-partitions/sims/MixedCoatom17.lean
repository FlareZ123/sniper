import Std.Tactic

namespace MixedCoatom17

-- A convex combination of two signed digits stays in the digit interval.
theorem convexDigit (t w u v : Int)
    (ht : 1 <= t) (hu : -16 <= u ∧ u <= 16)
    (hv : -16 <= v ∧ v <= 16)
    (he : t * w = (t - 1) * v + u) : -16 <= w ∧ w <= 16 := by
  have ht0 : 0 <= t - 1 := by omega
  have h₁ : t * w <= t * 16 := calc
    t * w = (t - 1) * v + u := he
    _ <= (t - 1) * 16 + 16 := Int.add_le_add (Int.mul_le_mul_of_nonneg_left hv.2 ht0) hu.2
    _ = t * 16 := by rw [Int.sub_mul]; omega
  have h₂ : t * (-16) <= t * w := calc
    t * (-16) = (t - 1) * (-16) + (-16) := by rw [Int.sub_mul]; omega
    _ <= (t - 1) * v + u := Int.add_le_add (Int.mul_le_mul_of_nonneg_left hv.1 ht0) hu.1
    _ = t * w := he.symm
  exact ⟨Int.le_of_mul_le_mul_left h₂ (by omega : 0 < t),
    Int.le_of_mul_le_mul_left h₁ (by omega : 0 < t)⟩

-- If the quotient of X is divisible by a further p, it is at least 45.
-- The preceding Z jump bounds p*|Z/p^b| by 32, so |X/p^b| cannot be 45 or more.
theorem bridgeAbsorbing (p x z : Int) (hp : 3 <= p)
    (hz : -32 <= p * z ∧ p * z <= 32)
    (hd : -32 <= x - z ∧ x - z <= 32)
    : -44 <= x ∧ x <= 44 := by
  have hzlo : -10 <= z := by
    by_cases h : -10 <= z
    · exact h
    · have hneg : z <= -11 := by omega
      have h₁ := Int.mul_le_mul_of_nonneg_left hneg (by omega : 0 <= p)
      have h₂ := Int.mul_le_mul_of_nonneg_right hp (by decide : 0 <= (11 : Int))
      omega
  have hzhi : z <= 10 := by
    by_cases h : z <= 10
    · exact h
    · have hpos : 11 <= z := by omega
      have h₁ := Int.mul_le_mul_of_nonneg_left hpos (by omega : 0 <= p)
      have h₂ := Int.mul_le_mul_of_nonneg_right hp (by decide : 0 <= (11 : Int))
      omega
  omega

-- A four-singleton cover has a coatom alien product at least 3*5*7.
theorem threeAlienBound (p q r : Nat) (hp : 3 <= p) (hq : 5 <= q)
    (hr : 7 <= r) : 105 <= p*q*r := by
  have h₁ : 15 <= p*q := Nat.mul_le_mul hp hq
  exact Nat.mul_le_mul h₁ hr

-- If two distinct odd primes have product at most 16, they must be 3 and 5.
-- The sorted numerical version only needs their lower bounds and oddness.
theorem smallAlienPair (p q : Nat) (hp : 3 <= p) (hpOdd : p % 2 = 1)
    (hqOdd : q % 2 = 1) (hlt : p < q) (hb : p*q <= 16) : p = 3 ∧ q = 5 := by
  have hq : 5 <= q := by omega
  have hq' : 3*q <= p*q := Nat.mul_le_mul_right q hp
  have hp' : p*5 <= p*q := Nat.mul_le_mul_left p hq
  omega

-- A nonzero integer digit in [-3,3] cannot acquire a factor of 5
-- by multiplication by an integer coprime to 5.
theorem finalDigit (m q : Int) (hm : -3 <= m ∧ m <= 3)
    (hq : q % 5 ≠ 0) (hd : (q * m) % 5 = 0) : m = 0 := by
  have hc : m = -3 ∨ m = -2 ∨ m = -1 ∨ m = 0 ∨ m = 1 ∨ m = 2 ∨ m = 3 := by omega
  rcases hc with h|h|h|h|h|h|h <;> subst m <;> omega

-- The high coatom pair CD or CC can match only a low BB/BC pair.
-- The residue constraints here are the exact multiset-cancellation core.
theorem cdTransport (b c d : Int) (h : (b = c ∧ b = d) ∨ (b = d)) : b = d := by
  rcases h with h|h
  · exact h.2
  · exact h

theorem ccTransport (b c : Int) (h : (b = c ∧ b = c) ∨ (b = c)) : b = c := by
  rcases h with h|h
  · exact h.1
  · exact h

-- A third lower digit cannot connect a zero shifted determinant to a
-- product of two 3-units after factoring 3^2.
theorem noThirdDet (x y : Int) (hx : x % 3 ≠ 0) (hy : y % 3 ≠ 0)
    (h : (x * y) % 3 = 0) : False := by
  rw [Int.mul_emod] at h
  have hx' : x % 3 = 1 ∨ x % 3 = 2 := by omega
  have hy' : y % 3 = 1 ∨ y % 3 = 2 := by omega
  rcases hx' with hx'|hx' <;> rcases hy' with hy'|hy' <;> rw [hx', hy'] at h <;> omega

end MixedCoatom17

#print axioms MixedCoatom17.convexDigit
#print axioms MixedCoatom17.bridgeAbsorbing
#print axioms MixedCoatom17.threeAlienBound
#print axioms MixedCoatom17.smallAlienPair

#print axioms MixedCoatom17.finalDigit
#print axioms MixedCoatom17.cdTransport
#print axioms MixedCoatom17.ccTransport
#print axioms MixedCoatom17.noThirdDet
