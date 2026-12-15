import Std
import CyclePotential91

namespace FerrersRateGate83

open CyclePotential91

/-- Dual of CyclePotential91.iterate_certificate: a negative signed
    potential gives a permanent upper bound after changing its sign. -/
theorem iterate_upper_certificate {S : Type} (T : (S → Int) → (S → Int))
    (mono : ∀ {f g}, LeV f g → LeV (T f) (T g))
    (hom : ∀ a f, T (scale a f) = scale a (T f))
    (p q : Nat) (f : S → Int)
    (h : LeV (scale p (T f)) (scale q f))
    (k : Nat) : LeV (scale (p^k) (iter T k f)) (scale (q^k) f) := by
  induction k with
  | zero => simp [iter]; intro x; exact Int.le_refl _
  | succ k ih =>
    have ht := mono ih
    rw [hom, hom] at ht
    have h2 := scale_mono p ht
    rw [scale_mul, scale_mul, Nat.mul_comm p (p^k), ← Nat.pow_succ] at h2
    have hh := scale_mono (q^k) h
    rw [scale_comm (q^k) p] at hh
    rw [scale_mul, scale_mul, ← Nat.pow_succ] at hh
    intro x
    exact Int.le_trans (h2 x) (hh x)

theorem rat_pow_add (x : Rat) (m n : Nat) : x ^ (m + n) = x ^ m * x ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
      rw [Nat.add_succ, Rat.pow_succ, ih, Rat.pow_succ, ← Rat.mul_assoc]

/-- Once both signed potentials have reached their invariant anchors,
    a common positive separator propagates their strict gap forever. -/
theorem common_separator_tail
    (lambda lowerAnchor upperAnchor : Rat) (a b M : Nat)
    (ha : a <= M) (hb : b <= M)
    (hlambda : 0 < lambda)
    (hgap : lowerAnchor * lambda ^ (M - a) > upperAnchor * lambda ^ (M - b)) :
    forall m : Nat, M <= m ->
      lowerAnchor * lambda ^ (m - a) > upperAnchor * lambda ^ (m - b) := by
  intro m hm
  have eL : (M - a) + (m - M) = m - a := by omega
  have eU : (M - b) + (m - M) = m - b := by omega
  rw [← eL, ← eU, rat_pow_add, rat_pow_add]
  calc
    lowerAnchor * (lambda ^ (M - a) * lambda ^ (m - M)) =
        (lowerAnchor * lambda ^ (M - a)) * lambda ^ (m - M) := by
          rw [← Rat.mul_assoc]
    _ > (upperAnchor * lambda ^ (M - b)) * lambda ^ (m - M) :=
        Rat.mul_lt_mul_of_pos_right hgap (Rat.pow_pos (a := lambda) (n := m - M) hlambda)
    _ = upperAnchor * (lambda ^ (M - b) * lambda ^ (m - M)) := by
          rw [← Rat.mul_assoc]

/-- A finite exact gate plus the permanent anchor inequality gives the
    all-length strict comparison. -/
theorem finite_window_and_tail
    (lower upper : Nat -> Rat) (lambda lowerAnchor upperAnchor : Rat)
    (a b M : Nat) (ha : a <= M) (hb : b <= M)
    (hlambda : 0 < lambda)
    (hgap : lowerAnchor * lambda ^ (M - a) > upperAnchor * lambda ^ (M - b))
    (hprefix : forall m, 12 <= m -> m <= M -> lower m > upper m)
    (hlower : forall m, M <= m -> lowerAnchor * lambda ^ (m - a) <= lower m)
    (hupper : forall m, M <= m -> upper m <= upperAnchor * lambda ^ (m - b)) :
    forall m, 12 <= m -> lower m > upper m := by
  intro m hm
  by_cases h : m <= M
  · exact hprefix m hm h
  · have hmM : M <= m := by omega
    have ht := common_separator_tail lambda lowerAnchor upperAnchor a b M ha hb hlambda hgap m hmM
    have hUL : upperAnchor * lambda ^ (m - b) <= lowerAnchor * lambda ^ (m - a) :=
      Rat.le_of_lt ht
    have hle : upper m <= lower m :=
      Rat.le_trans (hupper m hmM) (Rat.le_trans hUL (hlower m hmM))
    have hne : upper m ≠ lower m := by
      intro heq
      have hLU : lower m <= upper m := by rw [heq]; exact Rat.le_refl
      have hLU2 : lowerAnchor * lambda ^ (m - a) <= upperAnchor * lambda ^ (m - b) :=
        Rat.le_trans (hlower m hmM) (Rat.le_trans hLU (hupper m hmM))
      exact (Rat.ne_of_lt ht) (Rat.le_antisymm hUL hLU2)
    exact (Rat.lt_iff_le_and_ne).2 ⟨hle, hne⟩

#print axioms iterate_upper_certificate
#print axioms common_separator_tail
#print axioms finite_window_and_tail

end FerrersRateGate83
