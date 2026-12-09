import Std

/-!
Discrete specialization and orbit core for the scalar-filtration theorem.
The polynomial Newton/monic-division argument and formal Laurent-series
splitting-field construction are proved in the accompanying manuscript, not
assumed to have been formalized here.
-/
namespace ScalarFiltration96

/-- The factor on the generic fibre which vanishes is determined by the
specialized complementary nonzero factor. No completeness or topology
assumption is needed for this discrete argument. -/
theorem factor_zero_specializes
    {F K : Type} (zeroF : F) (zeroK : K)
    (mul : F → F → F) (spec : F → K)
    (spec_zero : spec zeroF = zeroK)
    (no_zero_div : ∀ a b, mul a b = zeroF → a = zeroF ∨ b = zeroF)
    (p q : F) (prod_zero : mul p q = zeroF)
    (exactly_one_specialized :
      (spec p = zeroK ∧ spec q ≠ zeroK) ∨
      (spec p ≠ zeroK ∧ spec q = zeroK)) :
    p = zeroF ↔ spec p = zeroK := by
  constructor
  · intro hp
    rw [hp, spec_zero]
  · intro hp
    rcases no_zero_div p q prod_zero with hp' | hq
    · exact hp'
    · rcases exactly_one_specialized with h | h
      · exact False.elim (h.2 (by rw [hq, spec_zero]))
      · exact False.elim (h.1 hp)

/-- Transfer a generic-fibre symmetry to the original graph. -/
theorem specialize_automorphism {V F K : Type}
    (zeroF : F) (zeroK : K) (mul : F → F → F) (spec : F → K)
    (spec_zero : spec zeroF = zeroK)
    (no_zero_div : ∀ a b, mul a b = zeroF → a = zeroF ∨ b = zeroF)
    (p q : V → V → F) (edge : V → V → Prop)
    (loopless : ∀ v, ¬edge v v)
    (factor : ∀ v w, v ≠ w → mul (p v w) (q v w) = zeroF)
    (spec_edge : ∀ v w, v ≠ w → (edge v w ↔ spec (p v w) = zeroK))
    (exactly_one : ∀ v w, v ≠ w →
      (spec (p v w) = zeroK ∧ spec (q v w) ≠ zeroK) ∨
      (spec (p v w) ≠ zeroK ∧ spec (q v w) = zeroK))
    (perm : V → V) (inj : Function.Injective perm)
    (generic_pres : ∀ v w, p (perm v) (perm w) = zeroF ↔ p v w = zeroF) :
    ∀ v w, edge (perm v) (perm w) ↔ edge v w := by
  intro v w
  by_cases h : v = w
  · subst w
    exact ⟨fun h => False.elim (loopless (perm v) h),
      fun h => False.elim (loopless v h)⟩
  · have h' : perm v ≠ perm w := fun hh => h (inj hh)
    have left := factor_zero_specializes zeroF zeroK mul spec spec_zero no_zero_div
      (p (perm v) (perm w)) (q (perm v) (perm w))
      (factor (perm v) (perm w) h') (exactly_one (perm v) (perm w) h')
    have right := factor_zero_specializes zeroF zeroK mul spec spec_zero no_zero_div
      (p v w) (q v w) (factor v w h) (exactly_one v w h)
    exact (spec_edge (perm v) (perm w) h').trans
      (left.symm.trans ((generic_pres v w).trans (right.trans (spec_edge v w h).symm)))

/-- Any sign-orbit-valued map with three distinct inputs fails injectivity. -/
theorem two_value_obstruction {V T : Type} (f : V → T)
    (inj : Function.Injective f) (a b : T)
    (hv : ∀ v, f v = a ∨ f v = b)
    (v₀ v₁ v₂ : V) (h01 : v₀ ≠ v₁) (h02 : v₀ ≠ v₂)
    (h12 : v₁ ≠ v₂) : False := by
  rcases hv v₀ with h0 | h0 <;>
    rcases hv v₁ with h1 | h1 <;>
    rcases hv v₂ with h2 | h2
  all_goals first
    | exact h01 (inj (h0.trans h1.symm))
    | exact h02 (inj (h0.trans h2.symm))
    | exact h12 (inj (h1.trans h2.symm))

/-- The scalar-coordinate obstruction in the actual finite-cardinality
conclusion. Transitivity supplies the sign orbit, as occurs for a real
one-dimensional eigenspace under graph automorphisms. -/
theorem transitive_sign_orbit_le_two {T : Type} (n : Nat)
    (f : Fin n → T) (inj : Function.Injective f)
    (neg : T → T)
    (orbit : ∀ v w, f w = f v ∨ f w = neg (f v)) : n ≤ 2 := by
  by_cases h : n ≤ 2
  · exact h
  exfalso
  have hn : 3 ≤ n := by omega
  let v₀ : Fin n := ⟨0, by omega⟩
  let v₁ : Fin n := ⟨1, by omega⟩
  let v₂ : Fin n := ⟨2, by omega⟩
  have h01 : v₀ ≠ v₁ := by intro h; have := congrArg Fin.val h; simp [v₀, v₁] at this
  have h02 : v₀ ≠ v₂ := by intro h; have := congrArg Fin.val h; simp [v₀, v₂] at this
  have h12 : v₁ ≠ v₂ := by intro h; have := congrArg Fin.val h; simp [v₁, v₂] at this
  exact two_value_obstruction f inj (f v₀) (neg (f v₀)) (orbit v₀)
    v₀ v₁ v₂ h01 h02 h12

#print axioms factor_zero_specializes
#print axioms specialize_automorphism
#print axioms two_value_obstruction
#print axioms transitive_sign_orbit_le_two
end ScalarFiltration96
