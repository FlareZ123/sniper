import Lean

/-- The sum of the squares of the L consecutive integers starting at s. -/
def sumSq (s : Nat) : Nat → Nat
  | 0 => 0
  | d+1 => sumSq s d + (s+d)^2

/-- Closed form, written without truncated subtraction. -/
theorem sumSq_formula (s d : Nat) :
    12 * sumSq s (d+1) = (d+1) * (3*(2*s+d)^2 + d*(d+2)) := by
  induction d with
  | zero => grind [sumSq]
  | succ d ih =>
    simp [sumSq] at *
    grind

/-- Centered form for a positive interval length. -/
theorem sumSq_center_formula (s L : Nat) (hL : 1 ≤ L) :
    12 * sumSq s L = L * (3*(2*s+L-1)^2 + L^2 - 1) := by
  cases L with
  | zero => omega
  | succ d =>
    have hf := sumSq_formula s d
    grind

/-- The center m of a positive interval has m >= L+1 and m+L odd. -/
def CenterOK (L m : Nat) : Prop :=
  L + 1 ≤ m ∧ ∃ k, m + L = 2*k + 1

theorem center_eq (L m : Nat) (hL : 1 ≤ L) :
    CenterOK L m ↔ ∃ s, 1 ≤ s ∧ m = 2*s + L - 1 := by
  unfold CenterOK
  constructor
  · rintro ⟨hm, k, hk⟩
    refine ⟨k + 1 - L, ?_, ?_⟩ <;> omega
  · rintro ⟨s, hs, hcenter⟩
    refine ⟨?_, s + L - 1, ?_⟩ <;> omega

/-- Exact interval representation criterion in centered coordinates. -/
theorem intervalRep_iff (N L : Nat) (hL : 1 ≤ L) :
    (∃ s, 1 ≤ s ∧ N = sumSq s L) ↔
    ∃ m, CenterOK L m ∧ 12*N = L * (3*m^2 + L^2 - 1) := by
  constructor
  · rintro ⟨s, hs, hN⟩
    let m := 2*s + L - 1
    refine ⟨m, ?_, ?_⟩
    · unfold CenterOK
      refine ⟨?_, s + L - 1, ?_⟩ <;> omega
    · rw [hN]
      have hf := sumSq_center_formula s L hL
      simpa [m] using hf
  · rintro ⟨m, hm, hEq⟩
    rcases (center_eq L m hL).mp hm with ⟨s, hs, hcenter⟩
    refine ⟨s, hs, ?_⟩
    have hf := sumSq_center_formula s L hL
    have hf' : 12 * sumSq s L = L * (3*m^2 + L^2 - 1) := by
      simpa [hcenter] using hf
    omega

/-- Equality of sums with adjacent lengths is exactly this Pell-type equation. -/
theorem adjacent_center_pell (h m n : Nat) (hh : 1 ≤ h) :
    h * (3*m^2 + (h-1)*(h+1)) = (h+1) * (3*n^2 + h*(h+2)) ↔
    h*m^2 = (h+1)*n^2 + h*(h+1) := by
  cases h with
  | zero => omega
  | succ k =>
    simp at hh
    grind

/-- Multiplication by a norm-one unit preserves b*u^2-a*v^2=1. -/
theorem pell_step_preserves (a b x y u v : Nat)
    (hunit : x^2 = a*b*y^2 + 1)
    (hsol : b*u^2 = a*v^2 + 1) :
    b*(x*u + a*y*v)^2 = a*(b*y*u + x*v)^2 + 1 := by
  grind

/-- Divisor-and-square criterion used by the exact enumerator. -/
theorem divisor_square_criterion (N L m : Nat) (hL : 1 ≤ L) :
    (L ∣ 12*N ∧ 12*N / L + 1 = 3*m^2 + L^2) ↔
    12*N = L * (3*m^2 + L^2 - 1) := by
  constructor
  · rintro ⟨hdiv, hq⟩
    have hq' : 12*N / L = 3*m^2 + L^2 - 1 := by
      calc
        12*N / L = (12*N / L + 1) - 1 := by omega
        _ = 3*m^2 + L^2 - 1 := by rw [hq]
    calc
      12*N = (12*N / L) * L := (Nat.div_mul_cancel hdiv).symm
      _ = (3*m^2 + L^2 - 1) * L := by rw [hq']
      _ = L * (3*m^2 + L^2 - 1) := Nat.mul_comm _ _
  · intro hEq
    constructor
    · refine ⟨3*m^2 + L^2 - 1, ?_⟩
      calc
        12*N = L * (3*m^2 + L^2 - 1) := hEq
        _ = L * (3*m^2 + L^2 - 1) := rfl
    · calc
        12*N / L + 1 = (L * (3*m^2 + L^2 - 1)) / L + 1 := by rw [hEq]
        _ = 3*m^2 + L^2 := by
          rw [Nat.mul_div_cancel_left _ (by omega : 0 < L)]
          have hLpos : 0 < L := by omega
          have hLsq : 0 < L^2 := Nat.pow_pos hLpos
          have hpos : 1 ≤ 3*m^2 + L^2 := by omega
          exact Nat.sub_add_cancel hpos

/-- The interval representation problem is exactly the divisor-square test. -/
theorem intervalRep_iff_divisorSquare (N L : Nat) (hL : 1 ≤ L) :
    (∃ s, 1 ≤ s ∧ N = sumSq s L) ↔
    ∃ m, CenterOK L m ∧ L ∣ 12*N ∧ 12*N / L + 1 = 3*m^2 + L^2 := by
  rw [intervalRep_iff N L hL]
  constructor
  · rintro ⟨m, hm, hEq⟩
    exact ⟨m, hm, (divisor_square_criterion N L m hL).mpr hEq⟩
  · rintro ⟨m, hm, hdiv, hq⟩
    exact ⟨m, hm, (divisor_square_criterion N L m hL).mp ⟨hdiv, hq⟩⟩

/-- The adjacent-length base point h=a*A^2, h+1=b*B^2 gives a Pell solution. -/
theorem adjacent_base_pell (a b A B h : Nat)
    (hh : h = a*A^2) (hh1 : h+1 = b*B^2) :
    b*B^2 = a*A^2 + 1 := by
  omega
