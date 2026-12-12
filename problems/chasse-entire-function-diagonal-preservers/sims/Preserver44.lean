import Std

set_option autoImplicit false
namespace Preserver44

-- A second difference on a two-step subsequence flattens every
-- adjacent slope on that block when the full sequence is concave.
theorem stepTwoFlat (a b c d e : Rat)
    (h1 : c-b <= b-a) (h2 : d-c <= c-b)
    (h3 : e-d <= d-c) (h4 : e-2*c+a = 0) :
    c-2*b+a = 0 ∧ d-2*c+b = 0 ∧ e-2*d+c = 0 := by
  grind

-- Universal forward-sequence form, corresponding to log magnitudes
-- of the nonvanishing tail of a real multiplier sequence.
theorem concaveTwoStepAffine (u : Nat → Rat)
    (hc : ∀ n, u (n+2)-u (n+1) <= u (n+1)-u n)
    (h2 : ∀ n, u (n+4)-2*u (n+2)+u n = 0) :
    ∀ n, u (n+2)-2*u (n+1)+u n = 0 := by
  intro n
  have h0 := hc n
  have h1 := hc (n+1)
  have h2' := hc (n+2)
  have he := h2 n
  simp only [Nat.add_assoc, Nat.reduceAdd] at h1 h2'
  exact (stepTwoFlat _ _ _ _ _ h0 h1 h2' he).1

-- The three-step test can also flatten all six consecutive slopes.
theorem stepThreeFlat (a b c d e f g : Rat)
    (h1 : c-b <= b-a) (h2 : d-c <= c-b)
    (h3 : e-d <= d-c) (h4 : f-e <= e-d)
    (h5 : g-f <= f-e) (h6 : g-2*d+a = 0) :
    c-2*b+a = 0 ∧ d-2*c+b = 0 ∧ e-2*d+c = 0 ∧
      f-2*e+d = 0 ∧ g-2*f+e = 0 := by
  grind

-- A nonzero real multiplier sequence can be normalized to a fixed
-- sign or alternating signs; either case is constant along parity.
theorem parityConstant {α : Type} (s : Nat → α)
    (h : ∀ n, s (n+2) = s n) :
    ∀ r j, s (r+2*j) = s r := by
  intro r j
  induction j with
  | zero => simp
  | succ j ih =>
    have he : r+2*(j+1) = (r+2*j)+2 := by omega
    rw [he, h, ih]

end Preserver44

#print axioms Preserver44.stepTwoFlat
#print axioms Preserver44.concaveTwoStepAffine
#print axioms Preserver44.stepThreeFlat
#print axioms Preserver44.parityConstant
