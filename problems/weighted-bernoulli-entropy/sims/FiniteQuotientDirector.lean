import Lean
import Std

/-! Exact rational algebra and abstract reachability core of the finite-quotient
    entropy-curvature proof. No formalization of real logarithms, probability,
    semigroup analysis, or the real analytic theorem is asserted. -/
namespace FiniteQuotientDirector

theorem incoming_identity (q qin r rin f df : Rat) :
    df * (qin * rin - q * r) + (f - r * df) * (qin - q) =
      qin * (f + df * (rin - r)) - q * f := by
  grind

theorem bregman_identity (qin u v fu fv dfv : Rat) :
    qin * (fv + dfv * (u - v)) - qin * fu =
      -(qin * (fu - fv - dfv * (u - v))) := by
  grind

theorem list_sum_nonnegative (xs : List Rat)
    (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.sum_cons]
    have ha := h a (by simp)
    have ht : 0 ≤ xs.sum := ih (fun x hx => h x (by simp [hx]))
    grind

theorem zero_sum_each (xs : List Rat)
    (h : ∀ x ∈ xs, 0 ≤ x) (hz : xs.sum = 0) :
    ∀ x ∈ xs, x = 0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ xs, 0 ≤ x := fun x hx => h x (by simp [hx])
    have hs := list_sum_nonnegative xs ht
    rw [List.sum_cons] at hz
    have hza : a = 0 := by grind
    have hzs : xs.sum = 0 := by grind
    intro x hx
    rcases List.mem_cons.mp hx with he | he
    · exact he.trans hza
    · exact ih ht hzs x he

theorem weighted_deficit_zero (w b : Rat) (hw : 0 < w)
    (h : w * b = 0) : b = 0 := by
  rcases Rat.mul_eq_zero.mp h with h | h
  · grind
  · exact h

inductive Reach {S : Type} (step : S → S → Prop) (x : S) : S → Prop where
  | refl : Reach step x x
  | tail {y z : S} : Reach step x y → step y z → Reach step x z

theorem invariant_on_paths {S V : Type} {step : S → S → Prop}
    {f : S → V} (h : ∀ x y, step x y → f x = f y)
    {x y : S} (p : Reach step x y) : f x = f y := by
  induction p with
  | refl => rfl
  | tail _ hyz ih => exact ih.trans (h _ _ hyz)

theorem invariant_constant_on_connected {S V : Type} {step : S → S → Prop}
    {f : S → V} (h : ∀ x y, step x y → f x = f y)
    (hc : ∀ x y, Reach step x y) : ∀ x y, f x = f y :=
  fun x y => invariant_on_paths h (hc x y)

theorem nonuniform_from_injectivity {S : Type} {E : S → S} (he : Function.Injective E)
    {u d : S} (hu : E u = u) (hne : d ≠ u) : E d ≠ u := by
  intro h
  exact hne (he (h.trans hu.symm))

#print axioms incoming_identity
#print axioms bregman_identity
#print axioms list_sum_nonnegative
#print axioms zero_sum_each
#print axioms weighted_deficit_zero
#print axioms invariant_on_paths
#print axioms invariant_constant_on_connected
#print axioms nonuniform_from_injectivity
end FiniteQuotientDirector
