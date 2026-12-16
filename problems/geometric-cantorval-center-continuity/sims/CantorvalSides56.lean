import Std

/-! Finite-code orientation and one-sided endpoint persistence.
Rational affine geometry only. Infinite-code topology and real-parameter
crossing existence are proved in the accompanying manuscript. -/
namespace CantorvalSides56

inductive Symbol where
  | zero | minus | plus
  deriving DecidableEq, Repr

open Symbol

def negative : List Symbol → Bool
  | [] => false
  | minus :: v => !(negative v)
  | _ :: v => negative v

def branch (q : Rat) (s : Symbol) (x : Rat) : Rat :=
  match s with
  | zero => q*q*x
  | minus => 2*q-q*q*x
  | plus => 1-q+q*q*x

def code (q : Rat) : List Symbol → Rat → Rat
  | [], x => x
  | s::v, x => branch q s (code q v x)

theorem negative_append (u v : List Symbol) :
    negative (u++v) = (negative u != negative v) := by
  induction u with
  | nil => simp [negative]
  | cons s u ih =>
    cases s <;> simp [negative, ih] <;> cases negative u <;> cases negative v <;> decide

theorem negative_zeros (n : Nat) : negative (List.replicate n zero) = false := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, negative, ih]

theorem code_append (q : Rat) (u v : List Symbol) (x : Rat) :
    code q (u++v) x = code q u (code q v x) := by
  induction u with
  | nil => rfl
  | cons s u ih => simp [code, ih]

/-- Every finite code has exactly the orientation indicated by minus parity. -/
theorem orientation (q : Rat) (hq : 0 < q) (v : List Symbol)
    (x y : Rat) (hxy : x < y) :
    if negative v then code q v y < code q v x
    else code q v x < code q v y := by
  have hq2 := Rat.mul_pos hq hq
  induction v with
  | nil => exact hxy
  | cons s v ih =>
    cases hv : negative v <;> simp [hv] at ih
    all_goals
      cases s <;> simp [negative, code, branch, hv]
      all_goals
        first
        | have h := Rat.mul_lt_mul_of_pos_left ih hq2; grind
        | grind

/-- If a seed endpoint is coded by v-minus, an even total parity puts it
at the right endpoint, whereas an odd total parity puts it on the left. -/
theorem minus_endpoint (q : Rat) (hq : 0 < q) (hu : q < 1/3)
    (v : List Symbol) :
    if negative (v++[minus]) then code q (v++[minus]) 0 < code q v (1-q)
    else code q v (1-q) < code q (v++[minus]) 0 := by
  have h : 2*q < 1-q := by grind
  have he : code q (v++[minus]) 0 = code q v (2*q) := by
    rw [code_append]
    simp [code, branch]
    congr 1 <;> grind
  rw [he, negative_append]
  have H := orientation q hq v (2*q) (1-q) h
  cases hv : negative v <;> simp [negative, hv] at H ⊢ <;> exact H

/-- The same total-parity rule holds for a seed endpoint coded by v-plus. -/
theorem plus_endpoint (q : Rat) (hq : 0 < q) (hu : q < 1/3)
    (v : List Symbol) :
    if negative (v++[plus]) then code q (v++[plus]) 0 < code q v (2*q)
    else code q v (2*q) < code q (v++[plus]) 0 := by
  have h : 2*q < 1-q := by grind
  have he : code q (v++[plus]) 0 = code q v (1-q) := by
    rw [code_append]
    simp [code, branch]
    congr 1 <;> grind
  rw [he, negative_append]
  have H := orientation q hq v (2*q) (1-q) h
  cases hv : negative v <;> simp [negative, hv] at H ⊢ <;> exact H

/-- The two overlap encodings differ by two minus signs, hence agree in
parity, even if the common suffix is the all-zero infinite tail. -/
theorem overlap_parity_left (v s : List Symbol) (k : Nat) :
    negative (v++[zero]++List.replicate (k+1) zero++s) =
    negative (v++[minus]++List.replicate k zero++[minus]++s) := by
  simp [negative_append, negative_zeros, negative]

theorem overlap_parity_right (v s : List Symbol) (k : Nat) :
    negative (v++[zero]++List.replicate k zero++[minus]++s) =
    negative (v++[minus]++List.replicate (k+1) zero++s) := by
  simp [negative_append, negative_zeros, negative]

/-- Abstract strictly increasing difference between parameter crossing curve
and endpoint. Both endpoints move; monotonicity is not merely at fixed q. -/
def Cross (w f : Rat → Rat) : Prop :=
  ∀ x y, x < y → w x-f x < w y-f y

theorem right_endpoint_left_persistence (w l r : Rat → Rat) (a t : Rat)
    (H : Cross w r) (ha : w a = r a) (ht : t < a)
    (hl : l t ≤ w t) : l t ≤ w t ∧ w t < r t := by
  have h := H t a ht
  exact ⟨hl, by grind⟩

theorem left_endpoint_right_persistence (w l r : Rat → Rat) (a t : Rat)
    (H : Cross w l) (ha : w a = l a) (ht : a < t)
    (hr : w t ≤ r t) : l t < w t ∧ w t ≤ r t := by
  have h := H a t ht
  exact ⟨by grind, hr⟩

theorem crossing_side (w f : Rat → Rat) (a t : Rat)
    (H : Cross w f) (ht : w t = f t) :
    (t < a ↔ f a < w a) ∧ (a < t ↔ w a < f a) := by
  constructor
  · constructor
    · intro h
      have H' := H t a h
      grind
    · intro h
      by_cases hh : a < t
      · have H' := H a t hh
        grind
      · grind
  · constructor
    · intro h
      have H' := H a t h
      grind
    · intro h
      by_cases hh : t < a
      · have H' := H t a hh
        grind
      · grind

/-- The signed slope of a finite affine code. -/
theorem code_difference (q : Rat) (v : List Symbol) (x y : Rat) :
    code q v y - code q v x =
      (if negative v then -1 else 1) * (q*q)^v.length * (y-x) := by
  induction v with
  | nil => simp [negative, code]
  | cons s v ih =>
    cases hv : negative v <;> simp [hv] at ih
    all_goals
      cases s <;> simp [negative, code, branch, hv, Rat.pow_succ]
      all_goals grind

/-- A string of zero symbols is pure scaling. -/
theorem zero_power (q : Rat) (k : Nat) (x : Rat) :
    code q (List.replicate k zero) x = (q*q)^k*x := by
  induction k with
  | zero => simp [code]
  | succ k ih => simp [List.replicate_succ, code, branch, ih, Rat.pow_succ]; grind

/-- Translation equality between paired cylinders, for EVERY real suffix
coordinate (here rational), not just points of the Cantor attractor. -/
theorem paired_translation_left (q : Rat) (v : List Symbol) (k : Nat) (x : Rat) :
    code q (v++[minus]++List.replicate k zero++[minus]) x -
      code q (v++[zero]++List.replicate (k+1) zero) x =
      (if negative v then -1 else 1) * (q*q)^v.length *
        (2*q*(1-(q*q)^(k+1))) := by
  simp only [code_append]
  simp [code, branch, zero_power]
  rw [code_difference]
  simp [Rat.pow_succ]
  grind

theorem paired_translation_right (q : Rat) (v : List Symbol) (k : Nat) (x : Rat) :
    code q (v++[minus]++List.replicate (k+1) zero) x -
      code q (v++[zero]++List.replicate k zero++[minus]) x =
      (if negative v then -1 else 1) * (q*q)^v.length *
        (2*q*(1-(q*q)^(k+1))) := by
  simp only [code_append]
  simp [code, branch, zero_power]
  rw [code_difference]
  simp [Rat.pow_succ]
  grind

#print axioms negative_append
#print axioms negative_zeros
#print axioms code_append
#print axioms orientation
#print axioms minus_endpoint
#print axioms plus_endpoint
#print axioms overlap_parity_left
#print axioms overlap_parity_right
#print axioms right_endpoint_left_persistence
#print axioms left_endpoint_right_persistence
#print axioms crossing_side

#print axioms code_difference
#print axioms zero_power
#print axioms paired_translation_left
#print axioms paired_translation_right

end CantorvalSides56
