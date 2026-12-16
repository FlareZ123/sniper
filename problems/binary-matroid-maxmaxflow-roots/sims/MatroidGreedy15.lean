import Std

namespace MatroidGreedy15

/-- The full finite subset sum, one indexed inclusion/exclusion branch per ID.
    State is the span, step inserts a vector, terminal is any function of span. -/
def fullSum [Add R] [Mul R] (w : E → R) (step : S → E → S)
    (terminal : S → R) : List E → S → R
  | [], s => terminal s
  | e :: es, s => fullSum w step terminal es s + w e * fullSum w step terminal es (step s e)

/-- A span-preserving insertion can be collapsed, multiplying by 1+w.
    No commutativity or distinct vector values is required. -/
def greedySum [One R] [Add R] [Mul R] (w : E → R) (step : S → E → S)
    (dependent : S → E → Bool) (terminal : S → R) : List E → S → R
  | [], s => terminal s
  | e :: es, s =>
    if dependent s e then (1 + w e) * greedySum w step dependent terminal es s
    else greedySum w step dependent terminal es s + w e * greedySum w step dependent terminal es (step s e)

theorem greedy_cancellation [One R] [Add R] [Mul R]
    (oneMul : ∀ x : R, 1 * x = x) (addMul : ∀ x y z : R, (x+y)*z = x*z+y*z)
    (w : E → R) (step : S → E → S) (dependent : S → E → Bool)
    (hd : ∀ s e, dependent s e = true → step s e = s)
    (terminal : S → R) (es : List E) (s : S) :
    fullSum w step terminal es s = greedySum w step dependent terminal es s := by
  induction es generalizing s with
  | nil => rfl
  | cons e es ih =>
    simp only [fullSum, greedySum]
    cases h : dependent s e with
    | false => simp [ih]
    | true => simp [hd s e h, ih, addMul, oneMul]

/-- Exact rational alternative to the refined exponential envelope.
    h(t)=(2+3t)/(2-5t), domain 0<=t<=2/9, cap 3. -/
def h (t : Rat) : Rat := (2+3*t)/(2-5*t)

theorem envelope_identity (t x : Rat) :
    (2+3*(t+x))*((2-5*t)-x*(2+3*t))-(2+3*t)*(1+3*x)*(2-5*(t+x))
      = 12*x*(3*t*t+3*t*x+2*x) := by grind

theorem envelope_domain (t x : Rat) (ht : 0 ≤ t) (hx : 0 ≤ x)
    (hs : 9*(t+x) ≤ 2) :
    0 < 2-5*t ∧ 0 < 2-5*(t+x) ∧ 0 < (2-5*t)-x*(2+3*t) := by
  have h1 : t ≤ 2/9 := by grind
  have h2 : x ≤ 2/9 := by grind
  have h3 : 2+3*t ≤ 8/3 := by grind
  have h4 : 0 ≤ 2+3*t := by grind
  have h5 : x*(2+3*t) ≤ (2/9)*(8/3) :=
    Rat.le_trans (Rat.mul_le_mul_of_nonneg_right h2 h4)
      (Rat.mul_le_mul_of_nonneg_left h3 (by grind))
  grind

theorem envelope_cross (t x : Rat) (ht : 0 ≤ t) (hx : 0 ≤ x) :
    (2+3*t)*(1+3*x)*(2-5*(t+x)) ≤ (2+3*(t+x))*((2-5*t)-x*(2+3*t)) := by
  have h1 : 0 ≤ 3*t*t := Rat.mul_nonneg (Rat.mul_nonneg (by decide) ht) ht
  have h2 : 0 ≤ 3*t*x := Rat.mul_nonneg (Rat.mul_nonneg (by decide) ht) hx
  have h3 : 0 ≤ 2*x := Rat.mul_nonneg (by decide) hx
  have h4 : 0 ≤ 3*t*t+3*t*x+2*x := by grind
  have h5 : 0 ≤ 12*x*(3*t*t+3*t*x+2*x) := Rat.mul_nonneg (Rat.mul_nonneg (by decide) hx) h4
  have he := envelope_identity t x
  grind

theorem envelope_zero : h 0 = 1 := by grind [h]

theorem envelope_cap (t : Rat) (ht : 0 ≤ t) (hs : 9*t ≤ 2) : 1 ≤ h t ∧ h t ≤ 3 := by
  have hd : 0 < 2-5*t := by grind
  constructor
  · apply Rat.le_of_mul_le_mul_right _ hd
    rw [h, Rat.div_mul_cancel (Rat.ne_of_gt hd)]
    grind
  · apply Rat.le_of_mul_le_mul_right _ hd
    rw [h, Rat.div_mul_cancel (Rat.ne_of_gt hd)]
    grind

theorem envelope_factor_positive (t x : Rat) (ht : 0 ≤ t) (hx : 0 ≤ x)
    (hs : 9*(t+x) ≤ 2) : 0 < 1-x*h t := by
  obtain ⟨hd, _, hf⟩ := envelope_domain t x ht hx hs
  have he : (1-x*h t)*(2-5*t) = (2-5*t)-x*(2+3*t) := by
    have hc : h t*(2-5*t) = 2+3*t := Rat.div_mul_cancel (Rat.ne_of_gt hd)
    grind
  apply Rat.lt_of_mul_lt_mul_right _ (Rat.le_of_lt hd)
  rw [he]
  simpa using hf

theorem envelope_step (t x : Rat) (ht : 0 ≤ t) (hx : 0 ≤ x)
    (hs : 9*(t+x) ≤ 2) : h t*(1+3*x)/(1-x*h t) ≤ h (t+x) := by
  obtain ⟨hd,hd',_⟩ := envelope_domain t x ht hx hs
  have hf := envelope_factor_positive t x ht hx hs
  have hc : h t*(2-5*t) = 2+3*t := Rat.div_mul_cancel (Rat.ne_of_gt hd)
  have hc' : h (t+x)*(2-5*(t+x)) = 2+3*(t+x) := Rat.div_mul_cancel (Rat.ne_of_gt hd')
  have he := envelope_cross t x ht hx
  apply Rat.le_of_mul_le_mul_right _ hf
  rw [Rat.div_mul_cancel (Rat.ne_of_gt hf)]
  apply Rat.le_of_mul_le_mul_right _ hd
  apply Rat.le_of_mul_le_mul_right _ hd'
  have hl : h t*(1+3*x)*(2-5*t)*(2-5*(t+x)) = (2+3*t)*(1+3*x)*(2-5*(t+x)) := by grind
  have hr : h (t+x)*(1-x*h t)*(2-5*t)*(2-5*(t+x)) = (2+3*(t+x))*((2-5*t)-x*(2+3*t)) := by grind
  simpa [hl,hr] using he

#print axioms greedy_cancellation
#print axioms envelope_identity
#print axioms envelope_domain
#print axioms envelope_cross
#print axioms envelope_zero
#print axioms envelope_cap
#print axioms envelope_factor_positive
#print axioms envelope_step

end MatroidGreedy15
