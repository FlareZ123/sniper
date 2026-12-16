import Std

namespace OmegaPeriod76

/-- Integer-scaled intercept of an integer-valued function of slope `1/m`. -/
def intercept (m : Nat) (w : Nat → Nat) (n : Nat) : Int :=
  (m : Int) * (w n : Int) - (n : Int)

/-- A period of the intercept on a cofinite tail of the natural numbers. -/
def EventualPeriod (m : Nat) (w : Nat → Nat) (p : Nat) : Prop :=
  ∃ N : Nat, ∀ n : Nat, N ≤ n → intercept m w (n+p) = intercept m w n

/-- Every period must be divisible by the slope denominator. -/
theorem denominator_dvd {m p : Nat} {w : Nat → Nat}
    (h : EventualPeriod m w p) : m ∣ p := by
  obtain ⟨N, hN⟩ := h
  have he := hN N (Nat.le_refl N)
  unfold intercept at he
  have he' : (p : Int) = (m : Int) * ((w (N+p) : Int) - (w N : Int)) := by
    rw [Int.mul_sub]
    omega
  have hd : (m : Int) ∣ (p : Int) := ⟨_, he'⟩
  exact Int.natCast_dvd_natCast.mp hd

/-- Multiples of an eventual period are eventual periods. -/
theorem period_multiple {m p : Nat} {w : Nat → Nat}
    (h : EventualPeriod m w p) (k : Nat) : EventualPeriod m w (p*k) := by
  obtain ⟨N, hN⟩ := h
  refine ⟨N, ?_⟩
  intro n hn
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.mul_succ, ← Nat.add_assoc, hN (n+p*k) (by omega), ih]

/-- The full period set, not just its least positive element. -/
theorem exact_periods {m p : Nat} {w : Nat → Nat}
    (h : EventualPeriod m w m) : EventualPeriod m w p ↔ m ∣ p := by
  constructor
  · exact denominator_dvd
  · rintro ⟨k, rfl⟩
    exact period_multiple h k

/-- O'Neill–Pelayo Conjecture E follows from the known eventual shift law. -/
theorem least_positive_period {m : Nat} {w : Nat → Nat}
    (hm : 0 < m) (shift : ∃ N : Nat, ∀ n : Nat, N ≤ n → w (n+m) = w n + 1) :
    EventualPeriod m w m ∧ ∀ p : Nat, 0 < p → EventualPeriod m w p → m ≤ p := by
  have h : EventualPeriod m w m := by
    obtain ⟨N, hN⟩ := shift
    refine ⟨N, ?_⟩
    intro n hn
    unfold intercept
    rw [hN n hn, Int.natCast_add, Int.mul_add, Int.natCast_add]
    simp
    omega
  refine ⟨h, ?_⟩
  intro p hp hP
  exact Nat.le_of_dvd hp (denominator_dvd hP)

#print axioms denominator_dvd
#print axioms period_multiple
#print axioms exact_periods
#print axioms least_positive_period

end OmegaPeriod76
