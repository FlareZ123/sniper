import Lean
open Lean.Grind Std
namespace MengLagSharp85

-- The rational mass inequality in the small-delay exponential supersolution.
theorem small_delay_mass (t u : Rat) (ht : 0 ≤ t) (hu : u ≤ 1-t/2) :
    2*u ≤ (1-t/3)*(2-t/3) := by
  have hsq : 0 ≤ t*t := Rat.mul_nonneg ht ht
  grind

theorem small_delay_denominator (t : Rat) (ht1 : t ≤ 1) :
    0 < 2-t/3 ∧ 0 < 1-t/3 := by grind

-- The exact critical mass, clearing the history denominator.
theorem mass_identity (l w : Rat) :
    w*(l*(w-1)-1)+w-l*(l*(w-1)-1) =
      (w-l)*(l*(w-1)-1)+w := by grind

-- For the fixed-delay table the inverse orbit has an exact clipped form.
def orbit (k M : Nat) : Nat → Nat
  | 0 => 0
  | t+1 => min M (orbit k M t+k)

theorem orbit_eq (k M t : Nat) : orbit k M t = min M (t*k) := by
  induction t with
  | zero => simp [orbit]
  | succ t ih =>
    rw [orbit,ih,Nat.succ_mul]
    by_cases h : M ≤ t*k
    · rw [Nat.min_eq_left h]
      have h1 : M ≤ M+k := by omega
      have h2 : M ≤ t*k+k := by omega
      rw [Nat.min_eq_left h1,Nat.min_eq_left h2]
    · rw [Nat.min_eq_right (by omega : t*k≤M)]

theorem orbit_stop (k M t : Nat) : orbit k M t = M ↔ M ≤ t*k := by
  rw [orbit_eq]
  omega

theorem orbit_before_stop (k M t : Nat) (h : t*k<M) : orbit k M t < M := by
  rw [orbit_eq,Nat.min_eq_right (by omega : t*k≤M)]
  exact h

-- Integer padding keeps all truncated trial coordinates inside its positive sine arc.
theorem left_padding (b H k i t : Int) (hk : 0 ≤ k) (hi : 0 ≤ i)
    (ht : t ≤ H) (hb : H*k+2 ≤ b) : 0 < i-t*k-1+b := by
  have hm := Int.mul_le_mul_of_nonneg_right ht hk
  omega

theorem right_padding (b m k i : Int) (hi : i < m) (hk : k < b) :
    i+k+b < m+2*b := by omega

-- A strictly negative uniform coefficient margin dominates a smaller tail.
theorem row_margin (q err gap : Rat) (hg : 0<gap) (hq : q≤ -gap)
    (he : err≤gap/2) : q+err < 0 := by grind

#print axioms small_delay_mass
#print axioms small_delay_denominator
#print axioms mass_identity
#print axioms orbit_eq
#print axioms orbit_stop
#print axioms orbit_before_stop
#print axioms left_padding
#print axioms right_padding
#print axioms row_margin
end MengLagSharp85
