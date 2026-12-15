import Std
namespace StrideWindow65

/-- The combined 3/5 slice is a first difference of a single sequence. -/
def F (H : Nat → Int) (b : Nat) : Int :=
  H (3 ^ b) + H (5 * 3 ^ b)

def G3 (H : Nat → Int) (b : Nat) : Int :=
  H (3 ^ b) - H (3 ^ (b - 1))

def G5 (H : Nat → Int) (b : Nat) : Int :=
  H (5 * 3 ^ b) - H (5 * 3 ^ (b - 1)) - H (3 ^ b) + H (3 ^ (b - 1))

def D (H : Nat → Int) (b : Nat) : Int :=
  F H b - F H (b - 1)

def C (H : Nat → Int) (a : Nat) : Int :=
  (2 * G3 H (a + 1) + G5 H (a + 1)) +
  (2 * G3 H (a + 3) + G5 H (a + 3)) +
  (2 * G3 H (a + 5) + G5 H (a + 5)) +
  (2 * G3 H (a + 7) + G5 H (a + 7))

theorem combined_slice_is_first_difference (H : Nat → Int) (b : Nat) :
    2 * G3 H b + G5 H b = D H b := by
  simp [G3, G5, D, F]
  omega

theorem combined_window_is_stride_sum (H : Nat → Int) (a : Nat) :
    C H a = D H (a + 1) + D H (a + 3) + D H (a + 5) + D H (a + 7) := by
  simp [C, combined_slice_is_first_difference]

theorem window_shift_difference (H : Nat → Int) (a : Nat) :
    (D H (a + 1) + D H (a + 3) + D H (a + 5) + D H (a + 7)) -
      (D H (a + 3) + D H (a + 5) + D H (a + 7) + D H (a + 9)) =
      D H (a + 1) - D H (a + 9) := by
  omega

theorem eventual_zero_forces_period8 (H : Nat → Int) (N : Nat)
    (h : ∀ a, N ≤ a → C H a = 0) :
    ∀ a, N ≤ a → D H (a + 1) = D H (a + 9) := by
  intro a ha
  have h0 := h a ha
  have h2 := h (a + 2) (by omega)
  have h0' := combined_window_is_stride_sum H a
  have h2' := combined_window_is_stride_sum H (a + 2)
  rw [h0'] at h0
  rw [h2'] at h2
  have hz :
      (D H (a + 1) + D H (a + 3) + D H (a + 5) + D H (a + 7)) -
      (D H (a + 3) + D H (a + 5) + D H (a + 7) + D H (a + 9)) = 0 := by omega
  rw [window_shift_difference] at hz
  exact sub_eq_zero.mp hz


theorem adjacent_windows_sum (H : Nat → Int) (a : Nat) :
    C H a + C H (a + 1) = F H (a + 8) - F H a := by
  rw [combined_window_is_stride_sum, combined_window_is_stride_sum]
  simp [D, F]
  omega

theorem eventual_zero_forces_F_period8 (H : Nat → Int) (N : Nat)
    (h : ∀ a, N ≤ a → C H a = 0) :
    ∀ a, N ≤ a → F H (a + 8) = F H a := by
  intro a ha
  have h0 := h a ha
  have h1 := h (a + 1) (by omega)
  have hsum := adjacent_windows_sum H a
  rw [h0, h1] at hsum
  have hz : F H (a + 8) - F H a = 0 := by omega
  exact sub_eq_zero.mp hz

theorem period8_makes_window_2periodic (H : Nat → Int) (N : Nat)
    (h : ∀ a, N ≤ a → D H (a + 1) = D H (a + 9)) :
    ∀ a, N ≤ a → C H (a + 2) = C H a := by
  intro a ha
  rw [combined_window_is_stride_sum, combined_window_is_stride_sum]
  have hD := h a ha
  omega


theorem eventual_F_period8_forces_D_period8 (H : Nat → Int) (N : Nat)
    (hF : ∀ a, N ≤ a → F H (a + 8) = F H a) :
    ∀ a, N ≤ a → D H (a + 1) = D H (a + 9) := by
  intro a ha
  have h1 := hF (a + 1) (by omega)
  have h2 := hF (a + 2) (by omega)
  simp [D]
  omega

theorem eventual_F_period8_forces_C_2periodic (H : Nat → Int) (N : Nat)
    (hF : ∀ a, N ≤ a → F H (a + 8) = F H a) :
    ∀ a, N ≤ a → C H (a + 2) = C H a := by
  intro a ha
  have hD := eventual_F_period8_forces_D_period8 H N hF
  exact period8_makes_window_2periodic H N hD a ha

theorem eventual_F_period8_forces_adjacent_negation (H : Nat → Int) (N : Nat)
    (hF : ∀ a, N ≤ a → F H (a + 8) = F H a) :
    ∀ a, N ≤ a → C H (a + 1) = - C H a := by
  intro a ha
  have hsum := adjacent_windows_sum H a
  have h0 := hF a ha
  rw [h0] at hsum
  omega

#print axioms StrideWindow65.combined_slice_is_first_difference
#print axioms StrideWindow65.combined_window_is_stride_sum
#print axioms StrideWindow65.eventual_zero_forces_period8
#print axioms StrideWindow65.eventual_zero_forces_F_period8
#print axioms StrideWindow65.period8_makes_window_2periodic
#print axioms StrideWindow65.eventual_F_period8_forces_C_2periodic
#print axioms StrideWindow65.eventual_F_period8_forces_adjacent_negation

end StrideWindow65