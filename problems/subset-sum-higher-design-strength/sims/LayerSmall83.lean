import Std

namespace LayerSmall83

-- The forbidden sets for the last element have total size strictly below m.
theorem oddWitnessTwoForbidden (m j : Nat) (h : 2*j+3 ≤ m) :
    2*j < m := by omega

theorem oddWitnessUnitThree (m j : Nat) (h : 2*j+3 ≤ m) :
    2*j+1 < m := by omega

theorem oddWitnessInitialChoice (m j : Nat) (h : 2*j+3 ≤ m) (hj : 2 ≤ j) :
    m-(j-1) > m/3 := by omega

theorem oddWitnessSingle (m : Nat) (h : 5 ≤ m) :
    2 + m/3 < m := by omega

-- In the low even band all prime corrections have a single numerator term.
theorem smallBand (p q k : Nat) (h1 : p ≤ q) (h2 : q ≤ k)
    (h3 : k < 2*p) : k-q < p ∧ k < 2*q := by omega

theorem negativeTargetNoWrap (p q j h : Nat) (h1 : p ≤ q)
    (h2 : j < p) (h3 : 1 ≤ h) (h4 : h ≤ 2*j-q) : h+1 < q := by omega

-- An active rank >=2 has contribution too large for either permitted target gap.
theorem activeRankTooLarge (p q j c : Nat) (h1 : j < p) (h2 : p ≤ q)
    (h3 : q < 2*j) (h4 : q ≤ c) : j < c*(2*j-q) := by
  have hpos : 1 ≤ 2*j-q := by omega
  have hm := Nat.mul_le_mul_left c hpos
  omega

-- The single active prime can survive the scalar comparison only at this edge.
theorem singleActivePrime (p q j : Nat) (h1 : j < p) (h2 : p ≤ q)
    (h3 : q < 2*j) (h4 : 2*j-q = j ∨ 2*j-q = j-1) :
    q = p ∧ p = j+1 ∧ 2*j = 2*p-2 := by omega

theorem singleActiveGap (p k : Nat) (h : k = 2*p-2) (hp : 3 ≤ p) :
    0 < 2*(k-p) := by omega

-- Two distinct active primes yield distinct partial-target values.
theorem distinctPrimeLoss (p q k : Nat) (hpq : p < q) (hq : q < k) :
    2*(k-q) < 2*(k-p) := by omega

-- Mixed zero-sum supports with two primes cannot have the required cross balance.
theorem mixedSupportObstruction (p q k c : Nat) (hpq : p < q)
    (hq : q < k) (hc : 1 ≤ c) : k-q+1 < c*(k-p)*(k-p+1) := by
  have hkp : 1 ≤ k-p := by omega
  have h1 : k-p ≤ c*(k-p) := by
    simpa using Nat.mul_le_mul_right (k-p) hc
  have h2 := Nat.mul_le_mul_right (k-p+1) h1
  have h3 : k-p+1 ≤ (k-p)*(k-p+1) := by
    simpa using Nat.mul_le_mul_right (k-p+1) hkp
  omega

-- The sole single-primary low-band cancellation has rank one and k=p+1.
theorem soleCancellation (c d : Nat) (hc : 1 ≤ c) (hd : 1 ≤ d)
    (h : c*d = 1) : c=1 ∧ d=1 := by
  have h1 := Nat.mul_le_mul_left c hd
  have h2 := Nat.mul_le_mul_right d hc
  omega

#print axioms oddWitnessTwoForbidden
#print axioms oddWitnessUnitThree
#print axioms oddWitnessInitialChoice
#print axioms oddWitnessSingle
#print axioms smallBand
#print axioms negativeTargetNoWrap
#print axioms activeRankTooLarge
#print axioms singleActivePrime
#print axioms singleActiveGap
#print axioms distinctPrimeLoss
#print axioms mixedSupportObstruction
#print axioms soleCancellation
end LayerSmall83
