import Std

/- Finite rational algebra for the sharp stationary NBRW comparison.
   No probability, real analysis, graph or matrix formalization is claimed. -/
namespace NBSharp34

private def s (xs : List α) (f : α → Rat) : Rat := (xs.map f).sum
@[simp] private theorem s_nil (f : α → Rat) : s [] f = 0 := rfl
@[simp] private theorem s_cons (x : α) (xs : List α) (f : α → Rat) :
    s (x::xs) f = f x + s xs f := rfl

private theorem s_nonneg (xs : List α) (f : α → Rat)
    (h : ∀ x ∈ xs, 0 ≤ f x) : 0 ≤ s xs f := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [s_cons]
    exact Rat.add_nonneg (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

private theorem s_add (xs : List α) (f g : α → Rat) :
    s xs (fun x => f x + g x) = s xs f + s xs g := by
  induction xs with
  | nil => simp; grind
  | cons x xs ih => simp only [s_cons, ih]; grind

private theorem s_scale (xs : List α) (k : Rat) (f : α → Rat) :
    s xs (fun x => k * f x) = k * s xs f := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [s_cons, ih]; grind

private theorem s_congr (xs : List α) (f g : α → Rat)
    (h : ∀ x ∈ xs, f x = g x) : s xs f = s xs g := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [s_cons, s_cons, h x (by simp), ih (fun y hy => h y (by simp [hy]))]

private theorem s_const (xs : List α) (k : Rat) : s xs (fun _ => k) = (xs.length : Rat) * k := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [s_cons, ih]; grind

/-- Weighted finite Cauchy--Schwarz, in a denominator-free form. If a port
has positive weight w and c=w*y^2, b=w*y, this is precisely the needed
weighted Cauchy inequality. The generalized hypotheses permit exact rational
weights without square roots. -/
theorem weighted_cauchy (xs : List α) (w y z : α → Rat)
    (hw : ∀ x ∈ xs, 0 ≤ w x)
    (hc : 0 < s xs (fun x => w x * (y x)^2)) :
    (s xs (fun x => w x * y x * z x))^2 ≤
      s xs (fun x => w x * (z x)^2) * s xs (fun x => w x * (y x)^2) := by
  let A := s xs (fun x => w x * (z x)^2)
  let B := s xs (fun x => w x * y x * z x)
  let C := s xs (fun x => w x * (y x)^2)
  change B^2 ≤ A*C
  change 0 < C at hc
  have hnon : 0 ≤ s xs (fun x => w x * (C*z x - B*y x)^2) :=
    s_nonneg xs _ (fun x hx => Rat.mul_nonneg (hw x hx) (by
      have h := (Rat.le_total (a := 0) (b := C*z x-B*y x))
      rcases h with hp | hn
      · exact Rat.pow_nonneg hp
      · have hp : 0 ≤ -(C*z x-B*y x) := by grind
        have hs := Rat.pow_nonneg (n := 2) hp
        grind))
  have heq : s xs (fun x => w x * (C*z x-B*y x)^2) = C^2*A-C*B^2 := by
    calc
      _ = s xs (fun x => C^2*(w x*(z x)^2) + ((-2*C*B)*(w x*y x*z x) + B^2*(w x*(y x)^2))) :=
        s_congr xs _ _ (by intro x hx; grind)
      _ = C^2*A-C*B^2 := by
        rw [s_add, s_add, s_scale, s_scale, s_scale]
        change C^2*A + ((-2*C*B)*B+B^2*C) = _
        grind
  rw [heq] at hnon
  have hfac : C^2*A-C*B^2 = C*(A*C-B^2) := by grind
  rw [hfac] at hnon
  have hh : 0 ≤ A*C-B^2 := by
    by_cases hpos : 0 ≤ A*C-B^2
    · exact hpos
    · have hlt : A*C-B^2 < 0 := by grind
      have hbad : C*(A*C-B^2) < 0 := by
        have hmul := Rat.mul_lt_mul_of_pos_left hlt hc
        grind
      grind
  grind

/-- Monotonicity of the cleared boundary coefficient (d-1+t)^2/d. -/
theorem degree_bound (d D t : Rat) (hd : 2 ≤ d) (hD : d ≤ D)
    (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    D*(d-1+t)^2 ≤ d*(D-1+t)^2 := by
  have hdD : 0 ≤ D-d := by grind
  have ht : 0 ≤ 1-t := by grind
  have hprod : 4 ≤ d*D := by
    have h₁ := Rat.mul_le_mul_of_nonneg_right hd (show 0 ≤ D by grind)
    have h₂ := Rat.mul_le_mul_of_nonneg_left (show 2 ≤ D by grind) (show (0:Rat) ≤ 2 by decide)
    grind
  have hsq : (1-t)^2 ≤ 1 := by
    have h := Rat.mul_le_mul_of_nonneg_right (show 1-t ≤ 1 by grind) ht
    grind
  have h := Rat.mul_nonneg hdD (show 0 ≤ d*D-(1-t)^2 by grind)
  have hf : d*(D-1+t)^2-D*(d-1+t)^2 = (D-d)*(d*D-(1-t)^2) := by grind
  grind

/-- The antiderivative increment after multiplication by the endpoint factors. -/
theorem reciprocal_difference (a t : Rat) (ha : a ≠ 0) (hat : a+t ≠ 0) :
    (1/a - 1/(a+t)) * (a*(a+t)) = t := by
  have h₁ := Rat.div_mul_cancel (a := 1) ha
  have h₂ := Rat.div_mul_cancel (a := 1) hat
  grind

/-- Algebra for the final Jensen step with the exact total-degree relation. -/
theorem degree_jensen (degrees : List Rat) (q : Rat)
    (hq : s degrees id = q) :
    (q * ((degrees.length : Rat)-2))^2 ≤
      (degrees.length : Rat) * s degrees (fun d => (q-2*d)^2) := by
  by_cases hn : degrees = []
  · subst degrees; simp at hq; subst q; simp; grind
  have hlen : 0 < (degrees.length : Rat) := by
    cases degrees with
    | nil => contradiction
    | cons x xs => simp; grind
  have hC : 0 < s degrees (fun _ => (1:Rat)*1^2) := by
    rw [s_congr degrees _ (fun _ => 1) (by intros; grind), s_const]
    simpa using hlen
  have h := weighted_cauchy degrees (fun _ => 1) (fun _ => 1) (fun d => q-2*d)
    (by intros; decide) hC
  have hb : s degrees (fun d => (1:Rat)*1*(q-2*d)) = q*((degrees.length : Rat)-2) := by
    rw [s_congr degrees _ (fun d => q+(-2)*d) (by intros; grind), s_add, s_const,
        s_scale]
    change (degrees.length : Rat)*q + (-2)*s degrees id = _
    rw [hq]; grind
  have hA : s degrees (fun d => (1:Rat)*(q-2*d)^2) = s degrees (fun d => (q-2*d)^2) :=
    s_congr degrees _ _ (by intros; grind)
  have hCeq : s degrees (fun _ => (1:Rat)*1^2) = (degrees.length : Rat) := by
    rw [s_congr degrees (fun _ => (1:Rat)*1^2) (fun _ => 1) (by intros; grind), s_const]
    grind
  rw [hb, hA, hCeq] at h
  grind

#print axioms weighted_cauchy
#print axioms degree_bound
#print axioms reciprocal_difference
#print axioms degree_jensen
end NBSharp34
