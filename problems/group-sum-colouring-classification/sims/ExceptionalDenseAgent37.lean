import Lean

namespace ExceptionalDenseAgent37

-- The powers have opposite signs for complementary multiplicities in an odd palette.
theorem opposite_sign (q t : Nat) (hq : q % 2 = 1) (ht : t ≤ q) :
    (-1 : Int)^t + (-1 : Int)^(q-t) = 0 := by
  have hp : ∀ n : Nat, (-1 : Int)^n = if n % 2 = 0 then 1 else -1 := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Int.pow_succ, ih]
      split <;> rename_i h <;> simp [show (n+1)%2 = (if n%2=0 then 1 else 0) by split <;> omega, h]
  rw [hp t, hp (q-t)]
  split <;> split <;> simp_all <;> omega

-- Signed terms cancel even when the matched power is an arbitrary integer.
theorem paired_cancel (q t : Nat) (hq : q % 2 = 1) (ht : t ≤ q) (w : Int) :
    (-1 : Int)^t * w + (-1 : Int)^(q-t) * w = 0 := by
  rw [← Int.add_mul, opposite_sign q t hq ht, Int.zero_mul]

-- t(q-t) - (q-1) = (t-1)(q-t-1), exact endpoint loss.
theorem boundary_loss_factor (q t : Int) :
    t * (q-t) - (q-1) = (t-1)*(q-t-1) := by
  grind

theorem boundary_loss_min (q t : Int) (ht : 1 ≤ t) (hqt : t ≤ q-1) :
    q-1 ≤ t * (q-t) := by
  have h : 0 ≤ (t-1)*(q-t-1) := Int.mul_nonneg (by omega) (by omega)
  rw [← boundary_loss_factor] at h
  omega

theorem boundary_loss_eq (q t : Int) (ht : 1 ≤ t) (hqt : t ≤ q-1) :
    t * (q-t) = q-1 ↔ t = 1 ∨ t = q-1 := by
  have h := boundary_loss_factor q t
  constructor
  · intro he
    have hz : (t-1)*(q-t-1) = 0 := by omega
    rcases Int.mul_eq_zero.mp hz with h1 | h2 <;> omega
  · intro he
    rcases he with he | he <;> subst t <;> grind

-- At least two larger palettes cannot be disjoint; mixed palettes are complements.
theorem palette_sizes (a q : Nat) (hq : 3 ≤ q) :
    2 * (q*(a+1)-1) > q*(2*a+1) ∧
    (q*(a+1)-1)+(q*a+1) = q*(2*a+1) ∧
    (q*a+1)+(q*a+1)+(q-2) = q*(2*a+1) := by
  grind

#print axioms opposite_sign
#print axioms paired_cancel
#print axioms boundary_loss_factor
#print axioms boundary_loss_min
#print axioms boundary_loss_eq
#print axioms palette_sizes
end ExceptionalDenseAgent37
