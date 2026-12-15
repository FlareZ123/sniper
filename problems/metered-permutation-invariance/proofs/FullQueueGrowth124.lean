import Std

namespace MeteredFullQueue124

/-- The signed affine row minimum is attained at a common hidden-run endpoint. -/
theorem affine_endpoint (z s : Int) (h r : Nat) (hr : r ≤ h) :
    z + (h : Int) * min 0 s ≤ z + (r : Int) * s := by
  have hri : (r : Int) ≤ (h : Int) := by omega
  have hr0 : 0 ≤ (r : Int) := by omega
  by_cases hs : 0 ≤ s
  · rw [Int.min_eq_left hs, Int.mul_zero, Int.add_zero]
    have hp := Int.mul_nonneg hr0 hs
    omega
  · have hs' : s ≤ 0 := by omega
    rw [Int.min_eq_right hs']
    have hp := Int.mul_le_mul_of_nonpos_right hri hs'
    omega

theorem affine_endpoint_attained (z s : Int) (h : Nat) :
    ∃ r : Nat, r ≤ h ∧ z + (h : Int) * min 0 s = z + (r : Int) * s := by
  by_cases hs : 0 ≤ s
  · refine ⟨0, Nat.zero_le _, ?_⟩
    simp [Int.min_eq_left hs]
  · have hs' : s ≤ 0 := by omega
    exact ⟨h, Nat.le_refl _, by rw [Int.min_eq_right hs']⟩

/-- Integer signed order avoids rational or floating-point rate arithmetic. -/
def smul {S : Type} (a : Int) (f : S → Int) : S → Int := fun x => a * f x

def iter {S : Type} (T : (S → Int) → S → Int) (f : S → Int) : Nat → S → Int
  | 0 => f
  | k+1 => T (iter T f k)

/-- An inequality on full queues alone propagates forever. The state type S is
    the closed full-queue layer; no inequality on transient queues is assumed. -/
theorem rate_power {S : Type} (T : (S → Int) → S → Int)
    (mono : ∀ f g : S → Int, (∀ x, f x ≤ g x) → ∀ x, T f x ≤ T g x)
    (hom : ∀ (c : Int) (f : S → Int), 0 ≤ c → ∀ x, T (smul c f) x = c * T f x)
    (f : S → Int) (a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (rate : ∀ x, a * f x ≤ b * T f x) :
    ∀ k x, a^k * f x ≤ b^k * iter T f k x := by
  intro k
  induction k with
  | zero => intro x; simp [iter]
  | succ k ih =>
    intro x
    have hpa : 0 ≤ a^k := Int.pow_nonneg ha
    have hpb : 0 ≤ b^k := Int.pow_nonneg hb
    have h := mono (smul (a^k) f) (smul (b^k) (iter T f k)) ih x
    rw [hom _ _ hpa, hom _ _ hpb] at h
    have h1 := Int.mul_le_mul_of_nonneg_left (rate x) hpa
    have h2 := Int.mul_le_mul_of_nonneg_left h hb
    calc
      a^(k+1) * f x = a^k * (a * f x) := by rw [Int.pow_succ, Int.mul_assoc]
      _ ≤ a^k * (b * T f x) := h1
      _ = b * (a^k * T f x) := by rw [← Int.mul_assoc, Int.mul_comm (a^k) b, Int.mul_assoc]
      _ ≤ b * (b^k * T (iter T f k) x) := h2
      _ = b^(k+1) * iter T f (k+1) x := by rw [iter, Int.pow_succ, Int.mul_comm (b^k) b, Int.mul_assoc]

/-- A monotone homogeneous prefix functional (the first t successful arrivals)
    carries the full-queue growth certificate to the empty initial queue. -/
theorem prefix_rate {S : Type} (T : (S → Int) → S → Int)
    (mono : ∀ f g : S → Int, (∀ x, f x ≤ g x) → ∀ x, T f x ≤ T g x)
    (hom : ∀ (c : Int) (f : S → Int), 0 ≤ c → ∀ x, T (smul c f) x = c * T f x)
    (P : (S → Int) → Int)
    (Pmono : ∀ f g : S → Int, (∀ x, f x ≤ g x) → P f ≤ P g)
    (Phom : ∀ (c : Int) (f : S → Int), 0 ≤ c → P (smul c f) = c * P f)
    (f : S → Int) (a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (rate : ∀ x, a * f x ≤ b * T f x) (k : Nat) :
    a^k * P f ≤ b^k * P (iter T f k) := by
  have h := Pmono (smul (a^k) f) (smul (b^k) (iter T f k))
    (rate_power T mono hom f a b ha hb rate k)
  rw [Phom _ _ (Int.pow_nonneg ha), Phom _ _ (Int.pow_nonneg hb)] at h
  exact h

/-- Downward quantization and multiplication by a positive normalization
    preserve the lower inequality for both positive and negative scores. -/
theorem signed_step (d v row scale trueNext : Int) (hd : 0 ≤ scale)
    (roundDown : d*v ≤ row) (transfer : scale*row ≤ trueNext) :
    scale*d*v ≤ trueNext := by
  calc
    scale*d*v = scale*(d*v) := Int.mul_assoc _ _ _
    _ ≤ scale*row := Int.mul_le_mul_of_nonneg_left roundDown hd
    _ ≤ trueNext := transfer

/-- Exact selected n26 rate and initial tail-anchor comparisons. -/
theorem n26_rate_gap : (231331 : Int)*9112 - 230697*9135 = 470977 := by decide

theorem n26_finite_ratio : (25455 : Int) > 24577 := by decide

theorem n26_tail_ratio : (1270469852 : Int) > 1205946875 := by decide

#print axioms affine_endpoint
#print axioms affine_endpoint_attained
#print axioms rate_power
#print axioms prefix_rate
#print axioms signed_step
#print axioms n26_rate_gap
#print axioms n26_finite_ratio
#print axioms n26_tail_ratio
end MeteredFullQueue124
