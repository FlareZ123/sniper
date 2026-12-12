import Std
namespace SameDouble83

-- Scalar consequences of the exact count |Sigma| = 2^(r+1)-2^(2*r-m).
-- The binary code dimension theorem itself is not formalized.
theorem even_exponential (d : Nat) : d*(d+1)+2 <= 2^(d+1) := by
  induction d with
  | zero => decide
  | succ d ih =>
    rw [show d+1+1 = (d+1)+1 by rfl, Nat.pow_succ]
    have hd : d <= d*d := by
      cases d with
      | zero => simp
      | succ k => simp [Nat.succ_mul, Nat.mul_succ]
    grind

theorem odd_exponential (d : Nat) (hd : 1 <= d) : d*d+3 <= 2^(d+1) := by
  induction d with
  | zero => omega
  | succ d ih =>
    cases d with
    | zero => decide
    | succ k =>
      have hi := ih (by omega)
      rw [show k+1+1+1 = (k+1+1)+1 by rfl, Nat.pow_succ]
      have hk : 0 <= k*k := Nat.zero_le _
      grind

theorem rank_count_step (r e : Nat) (he : e < r) :
    2^(r+1) - 2^e <= 2^(r+2) - 2^(e+2) := by
  have h : e+2 <= r+1 := by omega
  have hp : 2^(e+2) <= 2^(r+1) := Nat.pow_le_pow_right (by decide) h
  have hp2 : 2^(r+2) = 2^(r+1) * 2 := by rw [show r+2 = (r+1)+1 by omega, Nat.pow_succ 2 (r+1)]
  calc
    2^(r+1) - 2^e <= 2^(r+1) := Nat.sub_le _ _
    _ <= 2^(r+2) - 2^(e+2) := by
      apply Nat.le_sub_of_add_le
      rw [hp2, Nat.mul_two]
      exact Nat.add_le_add_left hp _

theorem rank_min_bound (r m : Nat) (hm : m <= 2*r) (hr : r <= m) :
    2^((m+1)/2+1) - 2^(2*((m+1)/2)-m) <= 2^(r+1)-2^(2*r-m) := by
  induction r with
  | zero =>
    have hz : m = 0 := by omega
    subst m
    decide
  | succ r ih =>
    by_cases h : m <= 2*r
    · have hprev : r <= m := by omega
      have hp := ih h hprev
      have he : 2*r-m < r := by omega
      have hstep := rank_count_step r (2*r-m) he
      have heq : 2*(r+1)-m = (2*r-m)+2 := by omega
      rw [← heq] at hstep
      exact Nat.le_trans hp hstep
    · have hmin : (m+1)/2 = r+1 := by omega
      rw [hmin]
      exact Nat.le_refl _

theorem conjecture_bound_even (d r : Nat) (hd : d <= r) (hr : r <= 2*d) :
    (2*d)*(2*d+2)+4 <= 4*(2^(r+1)-2^(2*r-2*d)) := by
  have h := rank_min_bound r (2*d) (by omega) hr
  have hmin : (2*d+1)/2 = d := by omega
  rw [hmin] at h
  simp at h
  have hdexp := even_exponential d
  grind

theorem conjecture_bound_odd (d r : Nat) (hd : 1 <= d) (hdr : d <= r) (hr : r <= 2*d-1) :
    (2*d-1)*((2*d-1)+2)+4 <= 4*(2^(r+1)-2^(2*r-(2*d-1))) := by
  have h := rank_min_bound r (2*d-1) (by omega) hr
  have hmin : ((2*d-1)+1)/2 = d := by omega
  rw [hmin] at h
  have heq : 2*d-(2*d-1) = 1 := by omega
  rw [heq] at h
  simp at h
  have hdexp := odd_exponential d hd
  have hpoly : (2*d-1)*((2*d-1)+2)+4 <= 4*(d*d+1) := by
    clear h hmin heq hdexp hdr hr
    obtain ⟨k, rfl⟩ : ∃ k, d = k+1 := ⟨d-1, by omega⟩
    have heq : 2*(k+1)-1 = 2*k+1 := by omega
    rw [heq]
    grind
  omega

#print axioms even_exponential
#print axioms odd_exponential
#print axioms rank_count_step
#print axioms rank_min_bound
#print axioms conjecture_bound_even
#print axioms conjecture_bound_odd
end SameDouble83
