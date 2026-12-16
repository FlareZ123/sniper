import Std

namespace SpinFour96

-- The two degree-(m-1) monomials have identical r-weight but their
-- central exponents differ by m.  The latter is the order of x^2.
theorem monomial_weights (h : Int) (hh : 2 ≤ h) :
    let m := 2*h
    let k := m-1
    let a := h-1
    let b := h
    a ≥ 0 ∧ b ≥ 0 ∧ a+b=k ∧ a-b = -1 ∧ k-(-1)=m ∧
      k % m = (-1 : Int) % m := by
  dsimp
  have h1 : (2*h-1) % (2*h) = 2*h-1 := Int.emod_eq_of_lt (by omega) (by omega)
  have h2 : (-1 : Int) % (2*h) = (2*h-1) % (2*h) := by
    calc
      (-1 : Int) % (2*h) = (-1 + 2*h) % (2*h) := by simp
      _ = (2*h-1) % (2*h) := by congr 1 <;> omega
  rw [h2]
  omega

-- The chosen exponent has no shorter representative in the r-cycle.
theorem no_shorter_weight (n m d a : Int)
    (hm : 2 ≤ m) (hn : 2*m ≤ n)
    (hd : 0 ≤ d ∧ d < m-1) (ha : -d ≤ a ∧ a ≤ d) :
    a % n ≠ (m-1) % n := by
  have hn0 : 0 < n := by omega
  have htarget : (m-1) % n = m-1 := Int.emod_eq_of_lt (by omega) (by omega)
  rw [htarget]
  by_cases h : 0 ≤ a
  · rw [Int.emod_eq_of_lt h (by omega)]
    omega
  · have hadd : 0 ≤ a+n ∧ a+n < n := by omega
    have hmod : (a+n) % n = a % n := by simp
    rw [← hmod, Int.emod_eq_of_lt hadd.1 hadd.2]
    omega

-- A nonzero real ratio cannot equal its negative positive-magnitude multiple.
theorem opposite_sign_ratios (a b : Int) (ha : 0 < a) (hb : 0 < b) :
    a ≠ -b := by omega

-- An exponent m-1 is odd when m is even.
theorem k_odd (h : Nat) : (2*h+1) % 2 = 1 := by omega

#print axioms monomial_weights
#print axioms no_shorter_weight
#print axioms opposite_sign_ratios
#print axioms k_odd

end SpinFour96
