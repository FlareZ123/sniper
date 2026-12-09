import Std

namespace WeightedGrowth51

/-- The selected zero carries are precisely those in [j,h]. -/
def carry (c m : Nat) : Nat := c+m-1

theorem birth_iff (c j i : Nat) :
    (c=0 ∧ carry c (if j≤i then 2 else 0)>0) ↔ (c=0 ∧ j≤i) := by
  by_cases hj : j≤i <;> simp [carry,hj] <;> omega

theorem noBirthPositiveStep (c j i : Nat) (hc : 0<c) :
    (if j≤i then carry c 2=c+1 else carry c 0+1=c) := by
  split <;> unfold carry <;> omega

/-- Normalization: P(1-v) plus the quadratic loss is the telescoping increment.
    Here P=Q*v; (Q-P)*(1-v)=(Q-P)^2/Q. -/
theorem lossStep (P Q v : Rat) (h : Q*v=P) :
    P*(1-v)+(Q-P)*(1-v)=Q-P := by grind

/-- A nonbirth probability-times-potential term telescopes, with A=1/P,
    B=1/Q and v=P/Q. -/
theorem nonbirthTerm (P Q A B v : Rat)
    (hA : P*A=1) (hB : Q*B=1) (hv : Q*v=P) :
    (1-v)*A=A-B := by
  have h : v*A=B := by
    have h' : (Q*B)*(v*A)=B*(P*A) := by grind
    grind
  grind

/-- If all ordinary no-birth rows equal lambda, adding the birth row
    bounded by 2/(d+1) costs only a relative 2/(d+1). -/
theorem birthStep (b c t A : Rat)
    (hb : b≤2*A) (ht0 : 0≤t) (ht : t≤1/2) (hA : 0≤A) (hc : c≤A) :
    c+t*b≤2*A := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hb ht0
  have h2 := Rat.mul_le_mul_of_nonneg_right ht (Rat.mul_nonneg (by decide : (0:Rat)≤2) hA)
  grind

/-- Recursion for the sum over newly-positive intervals. -/
def birthRows (cs ts : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => cs n + ts n * birthRows cs ts n

theorem birthRowsBound (cs ts : Nat → Rat) (A : Rat) (hA : 0≤A)
    (hc : ∀ i, cs i ≤ A) (ht : ∀ i, 0≤ts i ∧ ts i≤1/2) (n : Nat) :
    birthRows cs ts n ≤ 2*A := by
  induction n with
  | zero => simp [birthRows]; grind
  | succ n ih =>
    simp only [birthRows]
    exact birthStep _ _ _ _ ih (ht n).1 (ht n).2 hA (hc n)

/-- The exact rational inequality (1-v_i)*theta_i <= 1/(d+1)
    reduces, after clearing positive denominators, to this polynomial. -/
theorem thetaNumerator (i : Nat) : (2*i+1)*i ≤ 2*(i+1)*(i+1) := by
  have h : 2*(i+1)*(i+1)=(2*i+1)*i+3*i+2 := by grind
  omega

/-- Each quadratic loss has numerator at most 4*(i+1)^2. -/
theorem lossNumerator (i : Nat) : (2*i+1)*(2*i+1) ≤ 4*(i+1)*(i+1) := by
  have h : 4*(i+1)*(i+1)=(2*i+1)*(2*i+1)+4*i+3 := by grind
  omega

/-- The total quadratic loss is at most 4/(d+1). -/
theorem lossTotalNumerator (d : Nat) : 1+4*d≤4*(d+1) := by omega

/-- The product factor for a block with its own c crossing endpoints. -/
theorem patternFactor (i c : Nat) (hi : 1≤i) :
    (2*i+c-1)*i ≤ (2*i-1)*(i+c) := by
  have he : 2*i+c-1=(2*i-1)+c := by omega
  rw [he,Nat.add_mul,Nat.mul_add]
  have h := Nat.mul_le_mul_right c (show i≤2*i-1 by omega)
  rw [Nat.mul_comm i c] at h
  omega

/-- Removing crossing and long excursions and the final unfinished excursion. -/
theorem birthBudget (e k q l : Nat) (h : e≤k+q+l+1) : e-(q+l+1)≤k := by omega

#print axioms birth_iff
#print axioms noBirthPositiveStep
#print axioms lossStep
#print axioms nonbirthTerm
#print axioms birthStep
#print axioms birthRowsBound
#print axioms thetaNumerator
#print axioms lossNumerator
#print axioms lossTotalNumerator
#print axioms patternFactor
#print axioms birthBudget
end WeightedGrowth51
