import Lean

/-! Supporting arithmetic and algebraic glue checks for the unequal-primary
    carrier argument. These are not a formalization of finite-field incidence. -/

theorem commonRestriction_unique {T R : Type} (restrict : T → R)
    (inj : Function.Injective restrict) (a b : T)
    (agree : restrict a = restrict b) : a = b := inj agree

theorem commonRestriction_add {T R : Type} (addT : T → T → T)
    (addR : R → R → R) (restrict : T → R)
    (inj : Function.Injective restrict)
    (linear : ∀ a b, restrict (addT a b) = addR (restrict a) (restrict b))
    (actT : T → T) (actR : R → R)
    (compat : ∀ a, restrict (actT a) = actR (restrict a))
    (actAdd : ∀ a b, actR (addR a b) = addR (actR a) (actR b))
    (a b : T) : actT (addT a b) = addT (actT a) (actT b) := by
  apply inj
  rw [compat, linear, actAdd, linear, compat, compat]

theorem commonRestriction_comp {T R : Type} (restrict : T → R)
    (inj : Function.Injective restrict)
    (f g h : T → T) (F G H : R → R)
    (hf : ∀ x, restrict (f x) = F (restrict x))
    (hg : ∀ x, restrict (g x) = G (restrict x))
    (hh : ∀ x, restrict (h x) = H (restrict x))
    (comp : ∀ x, F (G x) = H x) (t : T) : f (g t) = h t := by
  apply inj
  rw [hf, hg, hh, comp]

theorem unitSets_span_bound (q p : Nat) (hq : 4 ≤ q) (hp : 0 < p) :
    q*p < (q-1)*(q-1)*p := by
  apply Nat.mul_lt_mul_of_pos_right _ hp
  have h0 : q < 2*(q-1) := by omega
  have h1 : 2*(q-1) ≤ (q-1)*(q-1) :=
    Nat.mul_le_mul_right (q-1) (by omega)
  exact Nat.lt_of_lt_of_le h0 h1

/-- The counting gap after bounding a nontrivial proper coefficient image.
    Here q=2m. Multiply the normalized count inequality by s, and use
    s+2 ≤ 2s and s-1 ≤ m-1. -/
theorem halfImage_count_gap (m s : Nat) (hm : 2 ≤ m)
    (hs : 2 ≤ s) (hsm : s ≤ m) :
    m*m*(s+2) + s*(2*m-1)*(s-1) < s*(2*m)*(2*m-1) := by
  have h1 : m*m*(s+2) ≤ m*m*(2*s) :=
    Nat.mul_le_mul_left (m*m) (by omega)
  have h2 : s*(2*m-1)*(s-1) ≤ s*(2*m-1)*(m-1) :=
    Nat.mul_le_mul_left (s*(2*m-1)) (by omega)
  have hm1 : 1 ≤ m := by omega
  have he : m-1+1 = m := Nat.sub_add_cancel hm1
  have he2 : 2*m-1+1 = 2*m := Nat.sub_add_cancel (by omega)
  have eq1 : m*m*(2*s) = s*(2*m)*m := by ac_rfl
  have eq2 : s*(2*m)*m + s*(2*m-1)*(m-1) + s*(m-1) = s*(2*m)*(2*m-1) := by
    calc
      _ = s*(2*m)*m + (s*(2*m-1)*(m-1) + s*(m-1)) := by omega
      _ = s*(2*m)*m + (s*(m-1)*(2*m-1) + s*(m-1)*1) := by
        simp only [Nat.mul_one]
        ac_rfl
      _ = s*(2*m)*m + s*(m-1)*(2*m-1+1) := by rw [Nat.mul_add]
      _ = s*(2*m)*m + s*(2*m)*(m-1) := by rw [he2]; ac_rfl
      _ = s*(2*m)*(m+(m-1)) := by rw [Nat.mul_add]
      _ = s*(2*m)*(2*m-1) := by congr 1; omega
  have hpos : 0 < s*(m-1) := Nat.mul_pos (by omega) (by omega)
  omega

#print axioms commonRestriction_unique
#print axioms commonRestriction_add
#print axioms commonRestriction_comp
#print axioms unitSets_span_bound
#print axioms halfImage_count_gap
