import Std

namespace RadiusTwoShift23

-- Exact four-step propagation of the integer dominance threshold.
theorem threshold_step (n k : Nat) (hn : 16 ≤ n)
    (h : 2*n*4^k < 5^k) : 2*(n+4)*4^(k+1) < 5^(k+1) := by
  have hlin : 2*(n+4)*4 ≤ 5*(2*n) := by omega
  calc
    2*(n+4)*4^(k+1) = (2*(n+4)*4)*4^k := by
      rw [Nat.pow_succ]; ac_rfl
    _ ≤ (5*(2*n))*4^k := Nat.mul_le_mul_right _ hlin
    _ = 5*(2*n*4^k) := by ac_rfl
    _ < 5*(5^k) := Nat.mul_lt_mul_of_pos_left h (by decide)
    _ = 5^(k+1) := by rw [Nat.pow_succ]; ac_rfl

theorem threshold_base (r : Nat) (hr : r < 4) :
    2*(104+r)*4^25 < 5^25 := by
  have h : r = 0 ∨ r = 1 ∨ r = 2 ∨ r = 3 := by omega
  rcases h with h | h | h | h <;> subst r <;> decide

theorem threshold_all (q r : Nat) (hr : r < 4) :
    2*(104+r+4*q)*4^(25+q) < 5^(25+q) := by
  induction q with
  | zero => simpa using threshold_base r hr
  | succ q ih =>
    have h := threshold_step (104+r+4*q) (25+q) (by omega) ih
    have e₁ : 104+r+4*(q+1) = 104+r+4*q+4 := by omega
    have e₂ : 25+(q+1) = 25+q+1 := by omega
    simpa [e₁,e₂] using h

-- The variance-free Newton bound uses j(n-j) <= n^2/4.
theorem product_bound (n j : Nat) (hj : j ≤ n) :
    4*j*(n-j) ≤ n*n := by
  have he : n = j + (n-j) := by omega
  have aux (a b : Nat) : 4*a*b ≤ (a+b)*(a+b) := by
    rcases Nat.le_total a b with hab | hba
    · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hab
      have e : (a+(a+d))*(a+(a+d)) = 4*a*(a+d)+d*d := by grind
      omega
    · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hba
      have e : ((b+d)+b)*((b+d)+b) = 4*(b+d)*b+d*d := by grind
      omega
  simpa only [← he] using aux j (n-j)

#print axioms threshold_step
#print axioms threshold_base
#print axioms threshold_all
#print axioms product_bound

end RadiusTwoShift23
