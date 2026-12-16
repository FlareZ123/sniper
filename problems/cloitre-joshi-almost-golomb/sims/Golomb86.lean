import Std

namespace Golomb86

/-- The window in the source, with zero padding encoded by `a 0 = 0`
    and truncated subtraction. -/
def window (a : Nat → Nat) (n : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => window a n k + a (n-k)

def Mono (a : Nat → Nat) : Prop := ∀ n m, n ≤ m → a n ≤ a m

theorem window_bound (a : Nat → Nat) (r M : Nat) (mono : Mono a)
    (step : ∀ n, a (n+r) ≤ a n+M) (n k : Nat) (hk : k ≤ r) :
    window a n k ≤ k*a n ∧ k*a n ≤ window a n k + k*M := by
  induction k with
  | zero => simp [window]
  | succ k ih =>
    obtain ⟨hl,hu⟩ := ih (by omega)
    have hp : a (n-k) ≤ a n := mono _ _ (by omega)
    have hq : a n ≤ a (n-k) + M :=
      Nat.le_trans (mono _ _ (by omega)) (step (n-k))
    simp only [window, Nat.succ_mul]
    omega

theorem step_iter (a : Nat → Nat) (r M : Nat) (step : ∀ n, a (n+r) ≤ a n+M)
    (n k : Nat) : a (n+r*k) ≤ a n+k*M := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.mul_succ, ← Nat.add_assoc]
    have h := step (n+r*k)
    rw [Nat.succ_mul]
    omega

/-- Finite-scale bounds proved directly for every order and sequence obeying
    the source window law, monotonicity and a uniform r-step increment bound. -/
theorem scale (a : Nat → Nat) (r M : Nat) (mono : Mono a)
    (step : ∀ n, a (n+r) ≤ a n+M)
    (inverse : ∀ n, a (window a n r) = n) (n : Nat) :
    let S := window a n r
    S ≤ a (r*n) ∧ a (r*n) ≤ S+M*M ∧
    S ≤ r*a n ∧ r*a n ≤ S+r*M := by
  dsimp
  have h := window_bound a r M mono step n r (Nat.le_refl r)
  have h2 := window_bound a r M mono step (window a n r) r (Nat.le_refl r)
  rw [inverse] at h2
  have lo := mono _ _ h2.1
  rw [inverse] at lo
  have hi := mono _ _ h2.2
  have h3 := step_iter a r M step (window a (window a n r) r) M
  rw [inverse] at h3
  exact ⟨lo, Nat.le_trans hi h3, h⟩

/-- The stronger one-sided defect bound: the forward excess is only M^2,
    whereas the reverse is rM. -/
theorem asymmetric_defect (a : Nat → Nat) (r M : Nat) (mono : Mono a)
    (step : ∀ n, a (n+r) ≤ a n+M)
    (inverse : ∀ n, a (window a n r) = n) (n : Nat) :
    a (r*n) ≤ r*a n+M*M ∧ r*a n ≤ a (r*n)+r*M := by
  obtain ⟨h1,h2,h3,h4⟩ := scale a r M mono step inverse n
  omega

/-- Integer-scale accumulated errors, without subtraction, division, or
    assumptions on reals. The geometric recurrence is exact. -/
def geom (r : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => r*geom r k+1

theorem geom_identity (r k : Nat) (hr : 1 ≤ r) :
    (r-1)*geom r k+1 = r^k := by
  induction k with
  | zero => simp [geom]
  | succ k ih =>
    simp only [geom, Nat.pow_succ, Nat.mul_add, Nat.mul_one]
    rw [← Nat.mul_assoc, Nat.mul_comm (r-1) r, Nat.mul_assoc]
    have h : r-1+1=r := by omega
    calc
      _ = r*((r-1)*geom r k+1) := by rw [Nat.mul_add, Nat.mul_one]; omega
      _ = _ := by rw [ih, Nat.mul_comm]

theorem multiscale (a : Nat → Nat) (r U D : Nat)
    (up : ∀ n, a (r*n) ≤ r*a n+U)
    (down : ∀ n, r*a n ≤ a (r*n)+D) (n k : Nat) :
    a (r^k*n) ≤ r^k*a n+U*geom r k ∧
    r^k*a n ≤ a (r^k*n)+D*geom r k := by
  induction k with
  | zero => simp [geom]
  | succ k ih =>
    have he : r^(k+1)*n = r*(r^k*n) := by
      rw [Nat.pow_succ, Nat.mul_comm (r^k) r, Nat.mul_assoc]
    rw [he]
    have hu := up (r^k*n)
    have hd := down (r^k*n)
    have hu' := Nat.mul_le_mul_left r ih.1
    have hd' := Nat.mul_le_mul_left r ih.2
    rw [Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm r (r^k), ← Nat.pow_succ, ← Nat.mul_assoc, Nat.mul_comm r U, Nat.mul_assoc] at hu'
    rw [Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm r (r^k), ← Nat.pow_succ, ← Nat.mul_assoc, Nat.mul_comm r D, Nat.mul_assoc] at hd'
    simp only [geom, Nat.mul_add, Nat.mul_one]
    simp only [Nat.succ_eq_add_one] at hu' hd'
    omega

/-- One-sided bounds specialized to the literal source recurrence. -/
theorem golomb_multiscale (a : Nat → Nat) (r M : Nat) (mono : Mono a)
    (step : ∀ n, a (n+r) ≤ a n+M)
    (inverse : ∀ n, a (window a n r) = n) (n k : Nat) :
    a (r^k*n) ≤ r^k*a n+(M*M)*geom r k ∧
    r^k*a n ≤ a (r^k*n)+(r*M)*geom r k :=
  multiscale a r (M*M) (r*M)
    (fun n => (asymmetric_defect a r M mono step inverse n).1)
    (fun n => (asymmetric_defect a r M mono step inverse n).2) n k

#print axioms window_bound
#print axioms scale
#print axioms asymmetric_defect
#print axioms geom_identity
#print axioms multiscale
#print axioms golomb_multiscale
end Golomb86
