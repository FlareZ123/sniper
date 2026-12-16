import Std
namespace PrimaryZero18
set_option maxHeartbeats 0

def Z (p M a r : Int) : Int :=
  (M-1)*((2*M-1)*r*(r-1)-2*a*(p-1)*r)-(p-1)*p*a*(M-a)

theorem factor_given_linear (p M a r : Int)
    (hl : (p-1)*a=(M-1)*(r-1)) :
    Z p M a r=(M-1)*(r-1)*(r-p*(M-a)) := by
  simp [Z]; grind

theorem simultaneous_zero_middle (p M a b r w e : Int)
    (hp : 3 ≤ p) (hM : 3 ≤ M)
    (ha : 1 ≤ a ∧ a ≤ M-1) (hr : 1 ≤ r ∧ r ≤ p)
    (hb : 0 ≤ b ∧ 2*b ≤ M-1) (hw : 0 ≤ w ∧ w < p)
    (he : e=0 ∨ e=1) (h1 : a=2*b+e) (h2 : 2*w=p*e+r-1)
    (hL : (M-1)*w=(p-1)*b) (hZ : Z p M a r=0) :
    a=M-1 ∧ r=p := by
  have hW : 2*w ≤ p-1 := by
    by_cases h : 2*w ≤ p-1
    · exact h
    have H : 0 < (M-1)*(2*w-(p-1)) := Int.mul_pos (by omega) (by omega)
    have J : 0 ≤ (p-1)*(M-1-2*b) := Int.mul_nonneg (by omega) (by omega)
    grind
  have he0 : e=0 := by
    rcases he with h|h
    · exact h
    · subst e; simp at h2; omega
  subst e
  simp at h1 h2
  have hl : (p-1)*a=(M-1)*(r-1) := by grind
  have hr1 : 0 < r-1 := by
    by_cases h : 0 < r-1
    · exact h
    have H : 0 < (p-1)*a := Int.mul_pos (by omega) (by omega)
    have hr' : r=1 := by omega
    subst r; simp at hl; omega
  have H := factor_given_linear p M a r hl
  rw [hZ] at H
  have hpos : 0 < (M-1)*(r-1) := Int.mul_pos (by omega) hr1
  have hzero : (M-1)*(r-1)*(r-p*(M-a))=0 := H.symm
  have eq := (Int.mul_eq_zero.mp hzero).resolve_left (Int.ne_of_gt hpos)
  have heq : r=p*(M-a) := by omega
  have hma : M-a=1 := by
    by_cases h : M-a=1
    · exact h
    have H : 0 < p*(M-a-1) := Int.mul_pos (by omega) (by omega)
    grind
  constructor
  · omega
  · grind

theorem binomial_error_bound (d : Int) (hd : 4 ≤ d) : 3*d^2+4*d ≤ 4*d^2 := by
  have H : 0 ≤ d*(d-4) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem ratio25_monotone (M : Int) (hM : 51 ≤ M) :
  (M+1)^3*(M-24) < M^4 := by
  have H0 : 0 < M*M := Int.mul_pos (show 0<M by omega) (show 0<M by omega)
  have H : 0 < M^2 := by grind
  have J : 0 < M^3 := by
    have := Int.mul_pos H (show 0<M by omega)
    grind
  grind

theorem ratio16_monotone (n : Int) (hn : 34 ≤ n) :
  (n+1)^2*(n-15) < n^3 := by
  have H0 : 0 < n*n := Int.mul_pos (show 0<n by omega) (show 0<n by omega)
  have H : 0 < n^2 := by grind
  grind

theorem thresholds :
    (17:Nat)^12 > 16*9^9 ∧ 17^23 > 48*16^16 ∧ 17^8 > 6*14^7 ∧
    247959266474052 > 16*13^2*51^2 ∧
    247959266474052 > 48*13*51^4 ∧
    2203961430 > 6*102^3 ∧
    53^4 > 16*4^4 ∧ 53^8 > 48*7^7 ∧ 53>24 := by decide

#print axioms factor_given_linear
#print axioms simultaneous_zero_middle
#print axioms binomial_error_bound
#print axioms ratio25_monotone
#print axioms ratio16_monotone
#print axioms thresholds
end PrimaryZero18
