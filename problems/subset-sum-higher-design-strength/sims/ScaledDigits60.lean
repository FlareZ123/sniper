import Std.Tactic

-- A periodization shift by a multiple of the modulus changes the
-- squared-mass numerator by a multiple of p times the modulus.
theorem squareShift (U d p L : Int) :
    (U+p*d*L)^2-U^2 = p*d*L*(2*U+p*d*L) := by grind

-- When s = p*q+r, p odd, the two signs (-1)^s and (-1)^q
-- are related by (-1)^r, since s+q+r is even.
theorem lucasParity (p q r : Nat) (hp : p%2=1) :
    (p*q+r+q+r)%2=0 := by
  simp [Nat.add_mod, Nat.mul_mod, hp]
  omega

-- A sum of integer multiples of p^a is p-integral after the
-- valuation-normalization; this checks the cancellation scalar.
theorem contrastScalar (p d g a : Int) :
    p*d*(g+a)-d*g = d*((p-1)*g+p*a) := by grind

-- H>=3, p>=23: m>=69 and the s=2,3 lower bound m^2/3
-- exceeds 6*p*(s+1)*sqrt(H) (s<=3). Square without real arithmetic.
theorem smallOuterMargin (p H : Nat) (hp : 23≤p) (hH : 3≤H) :
    72^2 < p^2*H^3 := by
  have hp2 := Nat.pow_le_pow_left hp 2
  have hH3 := Nat.pow_le_pow_left hH 3
  have hh := Nat.mul_le_mul hp2 hH3
  omega

-- s=4, m^3/48 > 30*p*sqrt(H).
theorem middleOuterMargin (p H : Nat) (hp : 23≤p) (hH : 3≤H) :
    1440^2 < p^4*H^5 := by
  have hp4 := Nat.pow_le_pow_left hp 4
  have hH5 := Nat.pow_le_pow_left hH 5
  have hh := Nat.mul_le_mul hp4 hH5
  omega

-- For s>=5 use m^4/384 > 6*p*(s+1)*sqrt(H)
-- from m>=69 and H>=3; 6*p*(s+1)*sqrt(H) <= 3*m*(m+1).
theorem largeOuterMargin (m : Nat) (hm : 69≤m) :
    1152*(m+1) < m^3 := by
  have h1 := Nat.pow_le_pow_left hm 2
  have h2 := Nat.mul_le_mul_right m h1
  have h3 : m^3 = m^2*m := by grind
  rw [← h3] at h2
  omega

-- Foreign higher digits have r^2 < p, n/q >= p^2.
theorem foreignMass (p r : Nat) (hp : 23≤p) (hr : r^2≤p) :
    1600*r^4 ≤ p^6 := by
  have h1 := Nat.pow_le_pow_left hr 2
  have h2 := Nat.pow_le_pow_left hp 4
  have h3 : (r^2)^2 = r^4 := by grind
  rw [h3] at h1
  have h4 : 1600≤p^4 := by omega
  calc
    1600*r^4 ≤ 1600*p^2 := Nat.mul_le_mul_left _ h1
    _ ≤ p^4*p^2 := Nat.mul_le_mul_right _ h4
    _ = p^6 := by grind

-- Earlier p-primary lifts: m>=3*p^2.
theorem earlyMass (p : Nat) (hp : 23≤p) :
    1600*p^4 ≤ (3*p^2)^3 := by
  have h1 := Nat.pow_le_pow_left hp 2
  have h2 : 1600 ≤ 27*p^2 := by omega
  have h3 := Nat.mul_le_mul_right (p^4) h2
  have h4 : 27*p^2*p^4 = (3*p^2)^3 := by grind
  rw [h4] at h3
  exact h3

#print axioms squareShift
#print axioms lucasParity
#print axioms contrastScalar
#print axioms smallOuterMargin
#print axioms middleOuterMargin
#print axioms largeOuterMargin
#print axioms foreignMass
#print axioms earlyMass
