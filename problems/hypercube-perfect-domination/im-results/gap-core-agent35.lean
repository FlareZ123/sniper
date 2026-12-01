import Std

namespace PDSGap

/-- Integer Fourier products have nonpositive cross sign at consecutive roots. -/
theorem adjacent_sign (s j a b : Int)
    (h : (s-j)*a + (s+1-j)*b = 0) : a*b ≤ 0 := by
  by_cases ha0 : a = 0
  · simp [ha0]
  by_cases hb0 : b = 0
  · simp [hb0]
  by_cases ha : 0 < a
  · by_cases hb : b < 0
    · exact Int.le_of_lt (Int.mul_neg_of_pos_of_neg ha hb)
    · have hb' : 0 < b := by omega
      by_cases hj : j ≤ s
      · have p := Int.mul_nonneg (show 0 ≤ s-j by omega) (Int.le_of_lt ha)
        have q := Int.mul_pos (show 0 < s+1-j by omega) hb'
        omega
      · have p := Int.mul_neg_of_neg_of_pos (show s-j < 0 by omega) ha
        have q := Int.mul_nonpos_of_nonpos_of_nonneg (show s+1-j ≤ 0 by omega) (Int.le_of_lt hb')
        omega
  · have ha' : a < 0 := by omega
    by_cases hb : 0 < b
    · exact Int.le_of_lt (Int.mul_neg_of_neg_of_pos ha' hb)
    · have hb' : b < 0 := by omega
      by_cases hj : j ≤ s
      · have p := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ s-j by omega) (Int.le_of_lt ha')
        have q := Int.mul_neg_of_pos_of_neg (show 0 < s+1-j by omega) hb'
        omega
      · have p := Int.mul_pos_of_neg_of_neg (show s-j < 0 by omega) ha'
        have q := Int.mul_nonneg_of_nonpos_of_nonpos (show s+1-j ≤ 0 by omega) (Int.le_of_lt hb')
        omega

structure Term where
  j : Int
  a : Int
  b : Int

def Good (s : Int) (x : Term) : Prop :=
  0 < x.j ∧ (s-x.j)*x.a + (s+1-x.j)*x.b = 0

def moment (xs : List Term) : Int := (xs.map (fun x => x.j*(x.a*x.b))).sum

def cross (xs : List Term) : Int := (xs.map (fun x => x.a*x.b)).sum

theorem moment_nonpos (s : Int) (xs : List Term)
    (h : ∀ x ∈ xs, Good s x) : moment xs ≤ 0 := by
  induction xs with
  | nil => simp [moment]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hh := ih (fun y hy => h y (by simp [hy]))
    have p := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt hx.1) (adjacent_sign s x.j x.a x.b hx.2)
    simp [moment] at hh ⊢
    omega

/-- The nonconstant cross sum vanishes if its first moment vanishes. -/
theorem cross_zero (s : Int) (xs : List Term)
    (h : ∀ x ∈ xs, Good s x) (hm : moment xs = 0) : cross xs = 0 := by
  induction xs with
  | nil => simp [cross]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hh : ∀ y ∈ xs, Good s y := fun y hy => h y (by simp [hy])
    have mt := moment_nonpos s xs hh
    have p := adjacent_sign s x.j x.a x.b hx.2
    have q := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt hx.1) p
    have H : x.j*(x.a*x.b) + moment xs = 0 := by simpa [moment] using hm
    have hz : x.j*(x.a*x.b) = 0 := by omega
    have ht : moment xs = 0 := by omega
    have hp : x.a*x.b = 0 := by
      rcases Int.mul_eq_zero.mp hz with hj | hab
      · have hjpos := hx.1
        omega
      · exact hab
    have hr := ih hh ht
    simp [cross] at hr ⊢
    omega

#print axioms adjacent_sign
#print axioms cross_zero
end PDSGap
