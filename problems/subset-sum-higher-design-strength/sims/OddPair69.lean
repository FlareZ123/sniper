import Std

theorem highLowProductGap (p J k : Nat) (hp : 3 <= p) (hJ : 2 <= J)
    (hk : k <= p * (J+1)+1) : k < p*p*(J-1)+2*p := by
  have h : p * (J-1) + 1 < p*p*(J-1) := by
    have h1 : 1 <= J-1 := by omega
    have h2 : p + 1 < p*p := by
      have hh := Nat.mul_le_mul_left p (by omega : 2 <= p)
      simp [Nat.mul_comm p 2] at hh
      omega
    have h3 := Nat.mul_lt_mul_of_pos_right h2 (by omega : 0 < J-1)
    simp [Nat.add_mul] at h3
    omega
  have h4 : p * (J+1) = p*(J-1)+2*p := by
    have : J+1 = (J-1)+2 := by omega
    rw [this, Nat.mul_add]; omega
  omega

theorem highComparatorGap (p J k : Nat) (hp : 3 <= p) (hJ : 1 <= J)
    (hk : k <= p * (J+1)+1) : k < p*p*J+2 := by
  have h1 : J+1 <= p*J := by
    have hh := Nat.mul_le_mul_right J (by omega : 2 <= p)
    simp [Nat.two_mul] at hh
    omega
  have h2 := Nat.mul_le_mul_left p h1
  rw [<- Nat.mul_assoc p p J] at h2; omega

theorem highBlockGap (p J k : Nat) (_hp : 3 <= p)
    (hk : k <= p * (J+1)+1) : k < (p+2)*(J+1) := by
  rw [Nat.add_mul, Nat.two_mul]; omega

theorem resonanceIdentity (r q : Int) :
  r*(r+1)*q*q - (q*q+4*q*r+3*q+r*r+r)*(r+1)*q
      + q*(q-1)*(r+1)*(r+1) = -(r+1)*(q+r+1)*(q+r+1)*q := by
  grind

theorem rZeroMargin (p : Int) :
    p*(p+1)-2 - (p-1)*(p-2) = 4*(p-1) := by grind

theorem coordinateMeanHigh (m : Int) (hm : 1 <= m) :
    2*m*m < m*(2*m+1) := by
  have h : m*(2*m+1) = 2*m*m + m := by grind
  omega

theorem coordinateMeanLow (m : Int) (hm : 1 <= m) :
    (m-1)*(2*m+1) < 2*m*m := by
  have h : (m-1)*(2*m+1) = 2*m*m - m - 1 := by grind
  omega

#print axioms highLowProductGap
#print axioms highComparatorGap
#print axioms highBlockGap
#print axioms resonanceIdentity
#print axioms rZeroMargin
#print axioms coordinateMeanHigh
#print axioms coordinateMeanLow
