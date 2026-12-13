import Std

namespace CenteredCubic40

def ps (d : Nat) : Nat → Int
  | 0 => 0
  | m+1 => ps d m + ((m+1 : Nat):Int)^d

theorem sum_sq (m : Nat) : 6*ps 2 m = (m:Int)*(m+1)*(2*m+1) := by
  induction m with
  | zero => simp [ps]
  | succ m ih =>
    simp only [ps, Int.natCast_succ]
    calc
      6 * (ps 2 m + ((m:Int)+1)^2) = 6*ps 2 m + 6*((m:Int)+1)^2 := by grind
      _ = ((m:Int)+1)*((m:Int)+1+1)*(2*((m:Int)+1)+1) := by rw [ih]; grind

theorem sum_fourth (m : Nat) : 30*ps 4 m = (m:Int)*(m+1)*(2*m+1)*(3*(m:Int)^2+3*m-1) := by
  induction m with
  | zero => simp [ps]
  | succ m ih =>
    simp only [ps, Int.natCast_succ]
    calc
      30 * (ps 4 m + ((m:Int)+1)^4) = 30*ps 4 m + 30*((m:Int)+1)^4 := by grind
      _ = ((m:Int)+1)*((m:Int)+1+1)*(2*((m:Int)+1)+1)*(3*((m:Int)+1)^2+3*((m:Int)+1)-1) := by rw [ih]; grind

theorem sum_sixth (m : Nat) : 42*ps 6 m = (m:Int)*(m+1)*(2*m+1)*(3*(m:Int)^4+6*(m:Int)^3-3*m+1) := by
  induction m with
  | zero => simp [ps]
  | succ m ih =>
    simp only [ps, Int.natCast_succ]
    calc
      42 * (ps 6 m + ((m:Int)+1)^6) = 42*ps 6 m + 42*((m:Int)+1)^6 := by grind
      _ = ((m:Int)+1)*((m:Int)+1+1)*(2*((m:Int)+1)+1)*(3*((m:Int)+1)^4+6*((m:Int)+1)^3-3*((m:Int)+1)+1) := by rw [ih]; grind

-- Clear denominators in the two normalized derivative remainders.
-- k is four times the square of a nonzero root of the normalized cubic.
theorem fifth_remainder_numerator (n : Int) :
    3*(n+1)^2-10*(n+1)^2+(n+1)*(5*n+7) = -2*n*(n+1) := by grind

theorem seventh_remainder_numerator (n : Int) :
    9*(n+1)^3-63*(n+1)^3+21*(n+1)^2*(5*n+7)-(n+1)*(35*n^2+112*n+93) = 16*n*(n+1)*(n+2) := by grind

theorem fifth_nonzero (n : Int) (hn : 0 < n) :
    3*(n+1)^2-10*(n+1)^2+(n+1)*(5*n+7) < 0 := by
  rw [fifth_remainder_numerator]
  have hp := Int.mul_pos hn (by omega : 0 < n+1)
  calc
    -2*n*(n+1) = -2*(n*(n+1)) := by grind
    _ < 0 := by omega

theorem seventh_nonzero (n : Int) (hn : 0 < n) :
    0 < 9*(n+1)^3-63*(n+1)^3+21*(n+1)^2*(5*n+7)-(n+1)*(35*n^2+112*n+93) := by
  rw [seventh_remainder_numerator]
  have hp := Int.mul_pos (Int.mul_pos (by decide : (0:Int)<16) hn) (by omega : 0<n+1)
  exact Int.mul_pos hp (by omega)

-- Polynomial division identities for the odd fifth and seventh derivatives.
theorem fifth_division (x k a b : Int) :
    x^5-a*x^3+b*x = (x^3-k*x)*(x^2+k-a)+(k^2-a*k+b)*x := by grind

theorem seventh_division (x k a b c : Int) :
    x^7-a*x^5+b*x^3-c*x =
      (x^3-k*x)*(x^4+(k-a)*x^2+(k^2-a*k+b))+(k^3-a*k^2+b*k-c)*x := by grind

-- The elementary symmetric power-sum conversion is checked without division.
theorem elementary_two (a b c d : Int) :
    (a+b+c+d)^2-(a^2+b^2+c^2+d^2) = 2*(a*b+a*c+a*d+b*c+b*d+c*d) := by grind

theorem elementary_three (a b c d : Int) :
    (a+b+c+d)^3-3*(a+b+c+d)*(a^2+b^2+c^2+d^2)+2*(a^3+b^3+c^3+d^3) = 6*(a*b*c+a*b*d+a*c*d+b*c*d) := by grind

-- Scalar jet cancellation at a root. Product-rule cross terms vanish by prior jets.
theorem jet_cancel (p moment factor cofactor : Rat) (hf : factor=0)
    (hp : p≠0) (h : p*moment=factor*cofactor) : moment=0 := by
  rw [hf, Rat.zero_mul] at h
  exact (Rat.mul_eq_zero.mp h).resolve_left hp

#print axioms sum_sq
#print axioms sum_fourth
#print axioms sum_sixth
#print axioms fifth_remainder_numerator
#print axioms seventh_remainder_numerator
#print axioms fifth_nonzero
#print axioms seventh_nonzero
#print axioms fifth_division
#print axioms seventh_division
#print axioms elementary_two
#print axioms elementary_three
#print axioms jet_cancel
end CenteredCubic40
