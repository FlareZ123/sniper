import Std
/-! Exact scalar certificates for the improved n>=800 threshold.
The graph/real-analysis bridge is proved in the accompanying manuscript. -/
namespace GeodesicThreshold34

-- rho=3^(1/3), q=25/36, w=rho*2^(-1/26).
theorem scalar_comparisons :
    36^3 < 3*25^3 ∧ 3*20^3 < 29^3 ∧
    2^19 < 3^12 ∧ 2^3 < 3^2 ∧
    8*701^78 < 3^26*500^78 ∧
    11*500^2 < 6*701^2 ∧
    11*500^3 < 4*701^3 ∧
    27*500^4 < 7*701^4 ∧
    15*500 < 11*701 ∧
    7*29 < 11*20 ∧ 4*29^2 < 11*20^2 := by decide

theorem leading_constants :
    10*36 < 3*121 ∧
    10*108*29 < 3*529*20 ∧
    10*36*29^2 < 3*253*20^2 := by decide

-- Exact numerator for the 21 degree checks. If 2<=d<=22,
-- L=22-d, t=1/8192, q=25/36, this certifies
-- C(d,2)*(t*L*(L+1)/2+q^25*36*(11*L+36)/121)<39/50.
theorem degree_table (d : Fin 23) (hd : 2 ≤ d.val) :
    25*d.val*(d.val-1)*
      (121*36^25*(22-d.val)*(23-d.val)
        +16384*25^25*36*(11*(22-d.val)+36))
       < 39*16384*121*36^25 := by
  exact (show ∀ x : Fin 23, 2 ≤ x.val →
    25*x.val*(x.val-1)*
      (121*36^25*(22-x.val)*(23-x.val)
       +16384*25^25*36*(11*(22-x.val)+36))
      < 39*16384*121*36^25 from by decide) d hd

theorem degree_tail (d : Nat) (hd : 22 ≤ d) :
    25*(d+1) < 36*(d-1) := by omega

def potential (T p : Nat) : Nat := 4*T-p
def stepTotal (a T p : Nat) : Nat := a*T-p
def stepSpecial (T p : Nat) : Nat := T-p

/-- Aligned-chain recurrence keeps the special coordinate below the mean. -/
theorem special_le (a T p : Nat) (ha : 1 ≤ a) (_hp : p ≤ T) :
    a*stepSpecial T p ≤ stepTotal a T p := by
  unfold stepSpecial stepTotal
  rw [Nat.mul_sub_left_distrib]
  have h := Nat.mul_le_mul_right p ha
  simp at h
  omega

theorem potential_one (T p : Nat) (_hp : p ≤ T) :
    4*potential (stepTotal 1 T p) (stepSpecial T p) ≤ 3*potential T p := by
  simp [potential,stepTotal,stepSpecial]
  omega

theorem potential_two (T p : Nat) (hp : p ≤ T) :
    4*potential (stepTotal 2 T p) (stepSpecial T p) ≤ 7*potential T p := by
  simp [potential,stepTotal,stepSpecial]
  omega

theorem potential_three (T p : Nat) (hp : p ≤ T) :
    4*potential (stepTotal 3 T p) (stepSpecial T p) ≤ 11*potential T p := by
  simp [potential,stepTotal,stepSpecial]
  omega

theorem potential_four (T p : Nat) (hp : 2*p ≤ T) :
    7*potential (stepTotal 4 T p) (stepSpecial T p) ≤ 27*potential T p := by
  simp [potential,stepTotal,stepSpecial]
  omega

theorem potential_from_one (a T : Nat) (_ha : 1 ≤ a) :
    potential (stepTotal a T T) (stepSpecial T T) = 4*((a-1)*T) := by
  simp [potential,stepTotal,stepSpecial,Nat.mul_sub_right_distrib]

theorem final_two (T p : Nat) (hp : p ≤ T) :
    2*stepTotal 2 T p ≤ potential T p := by
  simp [potential,stepTotal]
  omega

theorem irregular_large_charge (a o : Nat) (ha : 5 ≤ a) :
    16*(a+o+3) ≤ 26*a+208*o := by omega

theorem irregular_small_charge (a o : Nat) (ha : a ≤ 4) (ho : 1 ≤ o) :
    a+o+3 ≤ 13*o := by omega

-- 26*13+3 = the full mass of a no-complete-cut block.
theorem block_mass : 26*13+3 = 341 := by decide

theorem short_dyadic (j : Nat) (hj : 10 ≤ j) :
    36*(2*j+4) ≤ 2^j := by
  obtain ⟨i,hi⟩ : ∃ i, j=10+i := ⟨j-10,by omega⟩
  subst j
  induction i with
  | zero => decide
  | succ i ih =>
    rw [show 10+(i+1)=(10+i)+1 by omega,Nat.pow_succ]
    omega

theorem error_dyadic (j : Nat) (hj : 10 ≤ j) :
    16*(2*j+13) ≤ 2^j := by
  obtain ⟨i,hi⟩ : ∃ i, j=10+i := ⟨j-10,by omega⟩
  subst j
  induction i with
  | zero => decide
  | succ i ih =>
    rw [show 10+(i+1)=(10+i)+1 by omega,Nat.pow_succ]
    omega

theorem threshold_arithmetic :
    22*36 < 800 ∧ 800/2-341=59 ∧ 31*36 < 19*59 ∧
    8*341 ≤ 3*1024 ∧
    39*2400 < 50*1881 ∧
    15*(1000+8) < 2*(8*1000) ∧
    400*(5*2^9+1) < 3*2^20 := by decide

#print axioms scalar_comparisons
#print axioms leading_constants
#print axioms degree_table
#print axioms degree_tail
#print axioms special_le
#print axioms potential_one
#print axioms potential_two
#print axioms potential_three
#print axioms potential_four
#print axioms potential_from_one
#print axioms final_two
#print axioms irregular_large_charge
#print axioms irregular_small_charge
#print axioms block_mass
#print axioms short_dyadic
#print axioms error_dyadic
#print axioms threshold_arithmetic

end GeodesicThreshold34
