import Std
open Lean.Grind

/-! Core identities for the central-commutator Jordan classification.
This certificate is independent of Mathlib. The determinant/Jordan module
arguments and p-adic valuations are in the analytic manuscript. -/
namespace CentralJordan99

def cum (w : Nat → Nat) : Nat → Nat
  | 0 => 0
  | k+1 => cum w k + w (k+1)

def profile (w : Nat → Nat) (L k : Nat) : Nat := L - cum w k

def total (a : Nat → Nat) : Nat → Nat
  | 0 => 0
  | k+1 => total a k + a k

theorem profile_zero (w : Nat → Nat) (L : Nat) : profile w L 0 = L := by
  simp [profile, cum]

theorem profile_step (w : Nat → Nat) (L k : Nat) :
    profile w L (k+1) = profile w L k - w (k+1) := by
  simp [profile, cum]
  omega

theorem profile_monotone (w : Nat → Nat) (L k : Nat) :
    profile w L (k+1) ≤ profile w L k := by
  rw [profile_step]
  omega

theorem profile_gap (w : Nat → Nat) (L k : Nat) :
    profile w L k ≤ profile w L (k+1) + w (k+1) := by
  rw [profile_step]
  omega

theorem profile_minimal (w a : Nat → Nat) (L : Nat) (h0 : a 0 = L)
    (hg : ∀ k, a k ≤ a (k+1) + w (k+1)) (k : Nat) :
    profile w L k ≤ a k := by
  induction k with
  | zero => rw [profile_zero, h0]; exact Nat.le_refl _
  | succ k ih =>
    rw [profile_step]
    have hk := hg k
    omega

theorem total_le (a b : Nat → Nat) (h : ∀ k, a k ≤ b k) (k : Nat) :
    total a k ≤ total b k := by
  induction k with
  | zero => simp [total, cum]
  | succ k ih =>
    simp only [total]
    have hk := h k
    omega

theorem sharp_dimension_bound (w a : Nat → Nat) (L : Nat) (h0 : a 0 = L)
    (hg : ∀ k, a k ≤ a (k+1) + w (k+1)) (N : Nat) :
    total (profile w L) N ≤ total a N :=
  total_le _ _ (profile_minimal w a L h0 hg) N

theorem cum_ge (w : Nat → Nat) (hp : ∀ k, 0 < w (k+1)) (k : Nat) :
    k ≤ cum w k := by
  induction k with
  | zero => simp [total, cum]
  | succ k ih =>
    simp only [cum]
    have h := hp k
    omega

theorem profile_finite (w : Nat → Nat) (hp : ∀ k, 0 < w (k+1))
    (L k : Nat) (hk : L ≤ k) : profile w L k = 0 := by
  unfold profile
  have h := cum_ge w hp k
  omega

section Ring
variable {R : Type} [CommRing R]

def newton (q x : R) : Nat → R
  | 0 => 1
  | b+1 => (x-q^b)*newton q x b

theorem newton_mul (q x : R) (b : Nat) :
    x*newton q x b = newton q x (b+1) + q^b*newton q x b := by
  simp only [newton]
  grind

theorem newton_scale (q x : R) (b : Nat) :
    newton q (q*x) (b+1) = q^(b+1)*newton q x (b+1) +
      q^b*(q^(b+1)-1)*newton q x b := by
  induction b with
  | zero => simp only [newton, Semiring.pow_zero, Semiring.pow_succ]; grind
  | succ b ih =>
    rw [newton, ih]
    simp only [newton, Semiring.pow_succ]
    grind

theorem power_add (t : R) (a b : Nat) : t^(a+b) = t^a*t^b := by
  induction b with
  | zero => simp [Semiring.pow_zero, Semiring.mul_one]
  | succ b ih =>
    rw [Nat.add_succ, Semiring.pow_succ, Semiring.pow_succ, ih]
    grind

theorem higher_power_multiple (t : R) (a b : Nat) (h : a ≤ b) :
    t^b = t^a*t^(b-a) := by
  have h' : a+(b-a)=b := by omega
  rw [← power_add, h']

theorem lower_corner_vanish (t u : R) (gap a b : Nat)
    (h : gap ≤ b-a) (hz : t^gap=0) : t^(b-a)*u = 0 := by
  rw [higher_power_multiple t gap (b-a) h, hz]
  grind

theorem scale_lower_stable (t q r : R) (b ellPrev ell w : Nat)
    (hgap : ellPrev ≤ ell+w) (hw : q^(b+1)-1=t^w*r) :
    ∃ z : R, t^ell * (q^b*(q^(b+1)-1)) = t^ellPrev*z := by
  refine ⟨t^(ell+w-ellPrev)*q^b*r, ?_⟩
  have he := higher_power_multiple t ellPrev (ell+w) hgap
  rw [power_add] at he
  rw [hw]
  grind

/-- The extra corner factors disappear in the quotient ring, yielding
    the multiplicative identity on retained block entries. -/
theorem corner_factor (a b x y : R) (h : x*y=0) : a*b+x*y=a*b := by
  rw [h]; grind

end Ring
end CentralJordan99
#print axioms CentralJordan99.profile_step
#print axioms CentralJordan99.profile_gap
#print axioms CentralJordan99.sharp_dimension_bound
#print axioms CentralJordan99.profile_finite
#print axioms CentralJordan99.newton_mul
#print axioms CentralJordan99.newton_scale
#print axioms CentralJordan99.higher_power_multiple
#print axioms CentralJordan99.lower_corner_vanish
#print axioms CentralJordan99.scale_lower_stable
#print axioms CentralJordan99.corner_factor
