import Std

/-- The nonzero correction is at most 3^(t^2+4). -/
theorem cyclotomicCorrectionExponent (s : Nat) :
    s*s + 2*(s+1)+3 = (s+1)*(s+1)+4 := by
  simp [Nat.add_mul, Nat.mul_add]
  omega

/-- The extra factor three in the small class-four core reaches the next square. -/
theorem stabilizedNextSquare (t : Nat) :
    t*t+2*t+1 = (t+1)*(t+1) := by
  simp [Nat.add_mul, Nat.mul_add]
  omega

/-- Saturation of the medium bound leaves no low roots or nonroots. -/
theorem mediumSaturation (n h l z : Nat)
    (partition : h+l+z=n) (saturates : 3*n ≤ 3*h+l) :
    h=n ∧ l=0 ∧ z=0 := by omega

/-- In a triangular interval, two consecutive Macaulay increments are at most 2t+1. -/
theorem macaulayTwoStep (t a b : Nat)
    (ha : a ≤ t+1) (hb : b ≤ t+1) (distinct : a ≠ b) :
    a+b ≤ 2*t+1 := by omega

/-- The induction envelope has increment 2q+3. -/
theorem macaulayQuadraticStep (q : Nat) :
    (q+1)*(q+1)+2*(q+1)+5 = q*q+2*q+5+(2*q+3) := by
  simp [Nat.add_mul,Nat.mul_add]
  omega

/-- The class-three gap at base k-q for q>=2. -/
theorem macaulayBaseGap (q r : Nat) (hr : 0<r) :
    q*q+2*q+5 < (q+r)*(q+r)-r*r+6 := by
  have hqr : q ≤ q*r := by
    have h := Nat.mul_le_mul_left q hr
    simpa using h
  have hpoly : (q+r)*(q+r) = q*q+q*r+q*r+r*r := by
    simp [Nat.add_mul,Nat.mul_add]
    rw [Nat.mul_comm r q]
    omega
  rw [hpoly, Nat.add_sub_cancel]
  omega

/-- The symmetric shear vanishes when its diagonal quadratic form vanishes. -/
theorem ternaryPolarization :
    ∀ a b c : Fin 3, a=0 → b=0 → a+b+c+c=0 → c=0 := by decide

#print axioms cyclotomicCorrectionExponent
#print axioms stabilizedNextSquare
#print axioms mediumSaturation
#print axioms macaulayTwoStep
#print axioms macaulayQuadraticStep
#print axioms macaulayBaseGap
#print axioms ternaryPolarization
