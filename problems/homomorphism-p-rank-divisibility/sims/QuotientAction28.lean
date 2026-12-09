import Std

/-! Logical and arithmetic interfaces of the quotient-action uniform-spectrum proof.
The finite-group Sylow, subgroup, cocycle and type-algebra identifications are
proved analytically in the manuscript, not asserted as Lean axioms. -/
namespace QuotientAction28

-- A subdirect embedding detects each occupied regular position; two coordinates
-- suffice to detect a violation of one-position support.
theorem pair_projection_detect {I P X Y : Type} (e : X) (proj : I → X → Y)
    (sep : ∀ x : X, (∀ i, proj i x = proj i e) → x = e)
    (v : P → X) (a b : P) (ha : v a ≠ e) (hb : v b ≠ e) :
    ∃ i j, proj i (v a) ≠ proj i e ∧ proj j (v b) ≠ proj j e := by
  classical
  have detect (x : X) (hx : x ≠ e) : ∃ i, proj i x ≠ proj i e := by
    apply Classical.byContradiction
    intro hn
    apply hx
    apply sep
    intro i
    apply Classical.byContradiction
    intro hi
    exact hn ⟨i, hi⟩
  obtain ⟨i, hi⟩ := detect (v a) ha
  obtain ⟨j, hj⟩ := detect (v b) hb
  exact ⟨i, j, hi, hj⟩

-- If every vector of a multiplication-closed family has at most one occupied
-- position, then one position works for the entire family.
theorem common_position {P X : Type} (e : X) (mul : X → X → X)
    (left_id : ∀ x, mul e x = x) (right_id : ∀ x, mul x e = x)
    (H : (P → X) → Prop)
    (closed : ∀ f g, H f → H g → H (fun x => mul (f x) (g x)))
    (single : ∀ f, H f → ∀ a b, f a ≠ e → f b ≠ e → a = b)
    (f g : P → X) (hf : H f) (hg : H g) (a b : P)
    (ha : f a ≠ e) (hb : g b ≠ e) : a = b := by
  classical
  apply Classical.byContradiction
  intro hab
  have hfa : f b = e := by
    apply Classical.byContradiction
    intro h
    exact hab (single f hf a b ha h)
  have hgb : g a = e := by
    apply Classical.byContradiction
    intro h
    exact hab (single g hg a b h hb)
  have h1 : mul (f a) (g a) ≠ e := by simpa [hgb, right_id] using ha
  have h2 : mul (f b) (g b) ≠ e := by simpa [hfa, left_id] using hb
  exact hab (single _ (closed f g hf hg) a b h1 h2)

-- An invariant occupied position cannot survive a fixed-point-free regular
-- translation, whether the action comes from the full group or a quotient.
theorem transported_support_vanish {P X : Type} (e : X)
    (H : (P → X) → Prop) (sigma : P → P)
    (common : ∀ f g, H f → H g → ∀ a b, f a ≠ e → g b ≠ e → a = b)
    (transport : ∀ f, H f → ∀ a, f a ≠ e → ∃ g, H g ∧ g (sigma a) ≠ e)
    (free : ∀ a, sigma a ≠ a) (f : P → X) (hf : H f) : ∀ a, f a = e := by
  intro a
  apply Classical.byContradiction
  intro ha
  obtain ⟨g, hg, hga⟩ := transport f hf a ha
  exact free a (common g f hg hf (sigma a) a hga ha)

-- The synchronization via a common augmentation is injective on each
-- single-position support slice; zero augmentation forces the zero vector.
theorem augmentation_zero {P X : Type} (e : X) (sum : (P → X) → X)
    (single_sum : ∀ f a, (∀ b, b ≠ a → f b = e) → sum f = f a)
    (f : P → X) (a : P) (h : ∀ b, b ≠ a → f b = e) (hs : sum f = e) :
    ∀ b, f b = e := by
  intro b
  by_cases hb : b = a
  · subst b
    rw [← single_sum f a h, hs]
  · exact h b hb

-- A descending normal-kernel chain in a simple quotient goes from full image
-- to trivial image at an adjacent step.  This elementary finite chain
-- statement is the combinatorial part of the bounded simple-section argument.
theorem transition (f : Nat → Bool) (n : Nat)
    (h0 : f 0 = true) (hn : f n = false) :
    ∃ j, j < n ∧ f j = true ∧ f (j+1) = false := by
  induction n with
  | zero => simp [h0] at hn
  | succ n ih =>
    cases h : f n with
    | false =>
      obtain ⟨j, hj, hj0, hj1⟩ := ih h
      exact ⟨j, by omega, hj0, hj1⟩
    | true => exact ⟨n, by omega, h, hn⟩

-- The full-factor coefficient is the product of the signed individual
-- placements.  This also permits heterogeneous placement weights.
def signedProduct : List Int → Int
  | [] => 1
  | a :: as => -a * signedProduct as

theorem signedProduct_replicate (m : Int) (n : Nat) :
    signedProduct (List.replicate n m) = (-m)^n := by
  induction n with
  | zero => simp [signedProduct]
  | succ n ih =>
    rw [List.replicate_succ, signedProduct, ih, Int.pow_succ]
    grind

theorem leading_coefficient (m c : Int) (n : Nat) :
    c * signedProduct (List.replicate n m) = c * (-m)^n := by
  rw [signedProduct_replicate]

-- Scalar modular-unit cancellation used in the necessity of a uniform
-- generator: a coefficient n times an automorphism count cannot simulate one
-- copy at one higher prime-power precision unless n is 1 mod p.
def UnitMod (m a : Int) : Prop := ∃ u k : Int, a*u - 1 = m*k

theorem cancel_modular_unit (m a n : Int) (ha : UnitMod m a)
    (hn : m ∣ (n-1)*a) : m ∣ n-1 := by
  obtain ⟨u, k, hk⟩ := ha
  obtain ⟨t, ht⟩ := hn
  refine ⟨t*u-(n-1)*k, ?_⟩
  calc
    n-1 = ((n-1)*a)*u-(n-1)*(a*u-1) := by grind
    _ = m*(t*u-(n-1)*k) := by rw [ht, hk]; grind

-- A common nontrivial kernel in all projections is incompatible with a
-- separating family; this is the monolithic-group obstruction in logical form.
theorem monolith_coordinate {X I : Type} (e z : X) (hz : z ≠ e)
    (ker : I → X → Prop) (separate : ∀ x, (∀ i, ker i x) → x = e)
    (mono : ∀ i, (∃ x, x ≠ e ∧ ker i x) → ker i z) :
    ∃ i, ∀ x, ker i x → x = e := by
  classical
  apply Classical.byContradiction
  intro hn
  apply hz
  apply separate
  intro i
  apply mono
  apply Classical.byContradiction
  intro h
  apply hn
  refine ⟨i, ?_⟩
  intro x hx
  apply Classical.byContradiction
  intro hxe
  exact h ⟨x, hxe, hx⟩

#print axioms pair_projection_detect
#print axioms common_position
#print axioms transported_support_vanish
#print axioms augmentation_zero
#print axioms transition
#print axioms signedProduct_replicate
#print axioms leading_coefficient
#print axioms cancel_modular_unit
#print axioms monolith_coordinate
end QuotientAction28
