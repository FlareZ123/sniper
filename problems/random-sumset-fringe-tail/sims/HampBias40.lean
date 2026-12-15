import Std

namespace HampBias40

-- The actual two signed score functions in the Harris argument.
def f (x : Nat) : Int := (if x = 2 then 1 else 0) - (if x = 1 then 1 else 0)
def h (x : Nat) : Int := (if x = 1 then 1 else 0) - (if x = 0 then 1 else 0)
def z (x : Nat) : Int := if x = 0 then 1 else 0

theorem score_f (r t : Nat) :
    f (r+t) >= f r - (if r <= 2 ∧ 0 < t then 1 else 0) := by
  unfold f
  split <;> split <;> split <;> split <;> split <;> omega

theorem score_h (r t : Nat) :
    h (r+t) >= h r - (if r <= 1 ∧ 0 < t then 1 else 0) := by
  unfold h
  split <;> split <;> split <;> split <;> split <;> omega

theorem score_z (r t : Nat) :
    z (r+t) >= z r - (if r = 0 ∧ 0 < t then 1 else 0) := by
  unfold z
  split <;> split <;> split <;> omega

-- Homogeneous weighted differences for the three exact finite ties.
def d11 (a b : Int) : Int :=
  96*a^5*b^6 + 12*a^6*b^5 - 52*a^7*b^4 - 40*a^8*b^3 - 14*a^9*b^2 - 2*a^10*b

def d12 (a b : Int) : Int :=
  68*a^5*b^7 + 145*a^6*b^6 - 50*a^7*b^5 - 91*a^8*b^4 - 54*a^9*b^3 - 16*a^10*b^2 - 2*a^11*b

def d14 (a b : Int) : Int :=
  372*a^6*b^8 + 344*a^7*b^7 - 108*a^8*b^6 - 284*a^9*b^5 - 214*a^10*b^4 - 88*a^11*b^3 - 20*a^12*b^2 - 2*a^13*b

def q11 (a b : Int) : Int := 96*b^4+108*a*b^3+56*a^2*b^2+16*a^3*b+2*a^4

def q12 (a b : Int) : Int := 68*b^5+213*a*b^4+163*a^2*b^3+72*a^3*b^2+18*a^4*b+2*a^5

def q14 (a b : Int) : Int := 372*b^6+716*a*b^5+608*a^2*b^4+324*a^3*b^3+110*a^4*b^2+22*a^5*b+2*a^6

theorem factor11 (a b : Int) : d11 a b = a^5*b*(b-a)*q11 a b := by
  unfold d11 q11
  grind

theorem factor12 (a b : Int) : d12 a b = a^5*b*(b-a)*q12 a b := by
  unfold d12 q12
  grind

theorem factor14 (a b : Int) : d14 a b = a^6*b*(b-a)*q14 a b := by
  unfold d14 q14
  grind

-- Sign with the actual homogeneous polynomials; no floating-point comparison.
theorem positive_quotients (a b : Int) (ha : 0 < a) (hb : 0 < b) :
    0 < q11 a b ∧ 0 < q12 a b ∧ 0 < q14 a b := by
  unfold q11 q12 q14
  have p (k : Nat) : 0 < a^k := Int.pow_pos ha
  have q (k : Nat) : 0 < b^k := Int.pow_pos hb
  repeat' constructor
  all_goals
    repeat' first | apply Int.add_pos | apply Int.mul_pos | apply p | apply q | exact ha | exact hb | decide

theorem tie_sign (a b : Int) (ha : 0 < a) (hb : 0 < b) :
    (0 < d11 a b ↔ a < b) ∧ (0 < d12 a b ↔ a < b) ∧ (0 < d14 a b ↔ a < b) := by
  rw [factor11, factor12, factor14]
  obtain ⟨h11,h12,h14⟩ := positive_quotients a b ha hb
  have h5 : 0 < a^5*b := Int.mul_pos (Int.pow_pos ha) hb
  have h6 : 0 < a^6*b := Int.mul_pos (Int.pow_pos ha) hb
  have helper (A B : Int) (hA : 0 < A) (hB : 0 < B) :
      0 < A*(b-a)*B ↔ a < b := by
    constructor
    · intro h
      by_cases hh : a < b
      · exact hh
      · have hd : b-a <= 0 := by omega
        have hneg : A*(b-a)*B <= 0 := Int.mul_nonpos_of_nonpos_of_nonneg
          (Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt hA) hd) (Int.le_of_lt hB)
        omega
    · intro h
      exact Int.mul_pos (Int.mul_pos hA (Int.sub_pos_of_lt h)) hB
  exact ⟨helper _ _ h5 h11, helper _ _ h5 h12, helper _ _ h6 h14⟩

#print axioms score_f
#print axioms score_h
#print axioms score_z
#print axioms factor11
#print axioms factor12
#print axioms factor14
#print axioms positive_quotients
#print axioms tie_sign
end HampBias40
