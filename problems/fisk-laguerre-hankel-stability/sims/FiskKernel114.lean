import Std

namespace FiskKernel114

/-- Integer-coordinate version of the two-factor quadrant lemma. -/
theorem product_real_positive_of_mixed (a b c d : Int)
    (ha : 0 < a) (hc : 0 < c) (hbd : b*d ≤ 0) :
    0 < a*c - b*d := by
  have h := Int.mul_pos ha hc
  omega

theorem product_imag_positive_of_upper (a b c d : Int)
    (ha : 0 < a) (hc : 0 < c) (hb : 0 ≤ b) (hd : 0 ≤ d)
    (h : 0 < b ∨ 0 < d) : 0 < a*d + b*c := by
  cases h with
  | inl hp =>
    have hp' := Int.mul_pos hp hc
    have hz := Int.mul_nonneg (Int.le_of_lt ha) hd
    omega
  | inr hp =>
    have hp' := Int.mul_pos ha hp
    have hz := Int.mul_nonneg hb (Int.le_of_lt hc)
    omega

theorem product_imag_negative_of_lower (a b c d : Int)
    (ha : 0 < a) (hc : 0 < c) (hb : b ≤ 0) (hd : d ≤ 0)
    (h : b < 0 ∨ d < 0) : a*d + b*c < 0 := by
  have hp := product_imag_positive_of_upper a (-b) c (-d) ha hc
    (by omega) (by omega) (by omega)
  rw [Int.mul_neg, Int.neg_mul] at hp
  omega

/-- A two-column content-product shift for every finite list of row lengths. -/
def rising (b : Int) : Nat → Int
  | 0 => 1
  | n+1 => b * rising (b+1) n

def poch (b : Int) : List Nat → Int
  | [] => 1
  | l::ls => rising b l * poch (b-1) ls

def cols (b : Int) : Nat → Int
  | 0 => 1
  | m+1 => b*(b+1)*cols (b-1) m

theorem fullTwoColumnShift (b : Int) (ls : List Nat) :
    poch b (ls.map (· + 2)) = cols b ls.length * poch (b+2) ls := by
  induction ls generalizing b with
  | nil => simp [poch, cols]
  | cons l ls ih =>
    simp only [List.map_cons, List.length_cons, poch, cols]
    rw [ih (b-1)]
    change b * ((b+1)*rising (b+1+1) l) *
      (cols (b-1) ls.length * poch (b-1+2) ls) =
      b*(b+1)*cols (b-1) ls.length *
      (rising (b+2) l * poch (b+2-1) ls)
    rw [show b+1+1=b+2 by omega, show b-1+2=b+2-1 by omega]
    ac_rfl

/-- Exact cubic Routh inequality after clearing positive denominators for m=3,n=1.
    b = p/q. No analytic Routh criterion is claimed here. -/
theorem cubic_threshold (p q : Int) :
    0 < 9*(p-2*q)-p ↔ 9*q < 4*p := by omega

#print axioms product_real_positive_of_mixed
#print axioms product_imag_positive_of_upper
#print axioms product_imag_negative_of_lower
#print axioms fullTwoColumnShift
#print axioms cubic_threshold
end FiskKernel114
