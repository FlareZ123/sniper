import Std

namespace PoissonTransfer9

def fac : Nat → Nat
  | 0 => 1
  | k+1 => (k+1) * fac k

def weight (a : Nat → Nat) (j : Nat) : Nat := a j * fac j

theorem weighted_step_up (a : Nat → Nat) (m j : Nat)
    (h : (j+1) * a (j+1) ≤ m * a j) :
    weight a (j+1) ≤ weight a j * m := by
  have hh := Nat.mul_le_mul_right (fac j) h
  unfold weight
  rw [fac]
  calc
    a (j+1) * ((j+1) * fac j) = ((j+1) * a (j+1)) * fac j := by ac_rfl
    _ ≤ (m * a j) * fac j := hh
    _ = a j * fac j * m := by ac_rfl

theorem weighted_step_down (a : Nat → Nat) (m j : Nat)
    (h : m * a j ≤ (j+1) * a (j+1)) :
    weight a j * m ≤ weight a (j+1) := by
  have hh := Nat.mul_le_mul_right (fac j) h
  unfold weight
  rw [fac]
  calc
    a j * fac j * m = (m * a j) * fac j := by ac_rfl
    _ ≤ ((j+1) * a (j+1)) * fac j := hh
    _ = a (j+1) * ((j+1) * fac j) := by ac_rfl

theorem up_power (f : Nat → Nat) (m j k : Nat)
    (h : ∀ i, j ≤ i → f (i+1) ≤ f i * m) :
    f (j+k) ≤ f j * m^k := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hs := h (j+k) (by omega)
    rw [Nat.pow_succ, ← Nat.mul_assoc]
    exact Nat.le_trans hs (Nat.mul_le_mul_right m ih)

theorem down_power (f : Nat → Nat) (m j k : Nat)
    (h : ∀ i, j ≤ i → i < j+k → f i * m ≤ f (i+1)) :
    f j * m^k ≤ f (j+k) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hi := ih (fun i hj hk => h i hj (by omega))
    have hs := h (j+k) (by omega) (by omega)
    rw [Nat.pow_succ, ← Nat.mul_assoc]
    exact Nat.le_trans (Nat.mul_le_mul_right m hi) hs

/-- Cross-multiplied termwise Poisson domination of a tied coefficient array.
    Integer coefficients can be obtained from any finite rational array by a
    common positive denominator; the real analytic argument is separate. -/
theorem poisson_dominance (a : Nat → Nat) (m j : Nat)
    (up : ∀ i, m ≤ i → (i+1) * a (i+1) ≤ m * a i)
    (down : ∀ i, i < m → m * a i ≤ (i+1) * a (i+1)) :
    a j * fac j * m^m ≤ a m * fac m * m^j := by
  by_cases hj : m ≤ j
  · obtain ⟨k, hk⟩ : ∃ k, j = m+k := ⟨j-m, by omega⟩
    subst j
    have hh := up_power (weight a) m m k (fun i hi => weighted_step_up a m i (up i hi))
    have hh2 := Nat.mul_le_mul_right (m^m) hh
    rw [Nat.pow_add]
    unfold weight at hh2
    calc
      _ ≤ a m * fac m * m^k * m^m := hh2
      _ = _ := by ac_rfl
  · have hjm : j ≤ m := by omega
    obtain ⟨k, hk⟩ : ∃ k, m = j+k := ⟨m-j, by omega⟩
    have hh := down_power (weight a) m j k (fun i _ hi => weighted_step_down a m i (down i (by omega)))
    have hh2 := Nat.mul_le_mul_right (m^j) hh
    unfold weight at hh2
    have hp : m^m = m^j * m^k := (congrArg (fun z => m^z) hk).trans (Nat.pow_add m j k)
    rw [hp]
    calc
      _ = a j * fac j * m^k * m^j := by ac_rfl
      _ ≤ a (j+k) * fac (j+k) * m^j := hh2
      _ = a m * fac m * m^j := by rw [← hk]

#print axioms weighted_step_up
#print axioms weighted_step_down
#print axioms up_power
#print axioms down_power
#print axioms poisson_dominance
end PoissonTransfer9
