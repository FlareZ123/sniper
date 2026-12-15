import Std

namespace ChainDouble67

-- (r+1)(r+2)...(r+j), i.e. (r+j)_j.
def asc (r : Nat) : Nat → Nat
  | 0 => 1
  | j+1 => asc r j * (r+j+1)

theorem asc_pos (r j : Nat) : 0 < asc r j := by
  induction j with
  | zero => simp [asc]
  | succ j ih =>
    rw [asc]
    exact Nat.mul_pos ih (by omega)

theorem asc_two_lower (r j : Nat) (hr : 1 ≤ r) : 2^j ≤ asc r j := by
  induction j with
  | zero => simp [asc]
  | succ j ih =>
    rw [Nat.pow_succ, asc]
    exact Nat.mul_le_mul ih (by omega)

-- Local coefficient debit after at most s+1 runs remain.
theorem local_debit (e s : Nat) (hs : s ≤ e) :
    2^(e-s) ≤ asc (e-s) s * 2^(e-2*s) := by
  by_cases h : s = e
  · subst e
    have hp := asc_pos 0 s
    simp only [Nat.sub_self, Nat.pow_zero]
    have hz : s-2*s = 0 := by omega
    rw [hz, Nat.pow_zero, Nat.mul_one]
    omega
  · have hr : 1 ≤ e-s := by omega
    calc
      2^(e-s) ≤ 2^(s+(e-2*s)) := Nat.pow_le_pow_right (by decide) (by omega)
      _ = 2^s * 2^(e-2*s) := Nat.pow_add ..
      _ ≤ asc (e-s) s * 2^(e-2*s) := Nat.mul_le_mul_right _ (asc_two_lower _ _ hr)

theorem asc_shift (r j : Nat) :
    (r+1) * asc (r+1) j = (r+j+1) * asc r j := by
  induction j with
  | zero => simp [asc]
  | succ j ih =>
    simp only [asc]
    have he : r+1+j+1 = r+(j+1)+1 := by omega
    rw [he, ← Nat.mul_assoc, ih]
    ac_rfl

theorem rising_step (r j : Nat) (h : r+1 ≤ j) :
    2 * asc r j ≤ asc (r+1) j := by
  apply Nat.le_of_mul_le_mul_left (c := r+1) _ (by omega)
  rw [asc_shift, ← Nat.mul_assoc]
  exact Nat.mul_le_mul_right _ (by omega)

theorem falling_step (r j : Nat) (h : j ≤ r+1) :
    asc (r+1) j ≤ 2 * asc r j := by
  apply Nat.le_of_mul_le_mul_left (c := r+1) _ (by omega)
  rw [asc_shift, ← Nat.mul_assoc]
  exact Nat.mul_le_mul_right _ (by omega)

theorem rising_interval (r j d : Nat) (h : r+d ≤ j) :
    asc r j * 2^d ≤ asc (r+d) j := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [Nat.pow_succ, ← Nat.mul_assoc]
    have ha := Nat.mul_le_mul_right 2 (ih (by omega))
    have hb := rising_step (r+d) j (by omega)
    rw [Nat.mul_comm 2] at hb
    exact Nat.le_trans ha hb

theorem falling_interval (j d : Nat) :
    asc (j+d) j ≤ asc j j * 2^d := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [Nat.pow_succ, ← Nat.mul_assoc]
    have ha := falling_step (j+d) j (by omega)
    rw [Nat.mul_comm 2] at ha
    exact Nat.le_trans ha (Nat.mul_le_mul_right 2 ih)

-- Cross-multiplied maximum of (E)_J / 2^(E-J), E=J+r.
theorem global_peak (j r : Nat) :
    asc r j * 2^j ≤ asc j j * 2^r := by
  by_cases h : r ≤ j
  · have hh := rising_interval r j (j-r) (by omega)
    have he : r+(j-r)=j := by omega
    rw [he] at hh
    have ha := Nat.mul_le_mul_right (2^r) hh
    rw [Nat.mul_assoc, ← Nat.pow_add] at ha
    have hb : j-r+r=j := by omega
    simpa only [hb] using ha
  · have hh := falling_interval j (r-j)
    have he : j+(r-j)=r := by omega
    rw [he] at hh
    have ha := Nat.mul_le_mul_right (2^j) hh
    rw [Nat.mul_assoc, ← Nat.pow_add] at ha
    have hb : r-j+j=r := by omega
    simpa only [hb] using ha

#print axioms local_debit
#print axioms asc_shift
#print axioms rising_step
#print axioms falling_step
#print axioms rising_interval
#print axioms falling_interval
#print axioms global_peak

end ChainDouble67
