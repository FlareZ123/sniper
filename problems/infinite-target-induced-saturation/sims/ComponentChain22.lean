import Std

namespace ComponentChain22

-- Actual component-index path, with size measured by finite cardinality.
theorem size_mono {I : Type} (x : Nat -> I) (sz : I -> Nat)
    (step : ∀ n, sz (x n) <= sz (x (n+1))) :
    ∀ m n, m <= n -> sz (x m) <= sz (x n) := by
  intro m n h
  induction n with
  | zero =>
    have hm : m = 0 := by omega
    rw [hm]
    exact Nat.le_refl _
  | succ n ih =>
    by_cases he : m = n+1
    · subst m; exact Nat.le_refl _
    · have hmn : m <= n := by omega
      exact Nat.le_trans (ih hmn) (step n)

-- If a source has the entire size of its image component, injectivity of
-- the vertex embedding excludes a second distinct source into that target.
-- The component map need not itself be injective.
theorem repeat_forces_return {I : Type} (x : Nat -> I) (sz : I -> Nat)
    (step : ∀ n, sz (x n) <= sz (x (n+1)))
    (full : ∀ m n, x (m+1) = x (n+1) ->
       sz (x n) = sz (x (n+1)) -> x m = x n) :
    ∀ m n, m < n -> x m = x n -> ∃ k, 0 < k ∧ x 0 = x k := by
  intro m
  induction m with
  | zero => intro n h he; exact ⟨n,h,he⟩
  | succ m ih =>
    intro n h he
    cases n with
    | zero => omega
    | succ n =>
      have hmn : m < n := by omega
      have ha := size_mono x sz step (m+1) n (by omega)
      have hb := step n
      have hc : sz (x (m+1)) = sz (x (n+1)) := congrArg sz he
      have hfull : sz (x n) = sz (x (n+1)) := by omega
      exact ih n hmn (full m n he hfull)

theorem no_return_injective {I : Type} (x : Nat -> I) (sz : I -> Nat)
    (step : ∀ n, sz (x n) <= sz (x (n+1)))
    (full : ∀ m n, x (m+1) = x (n+1) ->
       sz (x n) = sz (x (n+1)) -> x m = x n)
    (noret : ∀ k, 0 < k -> x 0 ≠ x k) :
    ∀ m n, x m = x n -> m = n := by
  intro m n he
  apply Classical.byContradiction
  intro hn
  have hlt : m < n ∨ n < m := by omega
  rcases hlt with hl | hl
  · obtain ⟨k,hk,hr⟩ := repeat_forces_return x sz step full m n hl he
    exact noret k hk hr
  · obtain ⟨k,hk,hr⟩ := repeat_forces_return x sz step full n m hl he.symm
    exact noret k hk hr

-- An omitted vertex prevents a full predecessor into the start component.
theorem omitted_no_return {I : Type} (x : Nat -> I) (sz : I -> Nat)
    (step : ∀ n, sz (x n) <= sz (x (n+1)))
    (omitted : ∀ n, x (n+1) = x 0 -> sz (x n) < sz (x 0)) :
    ∀ k, 0 < k -> x 0 ≠ x k := by
  intro k hk he
  cases k with
  | zero => omega
  | succ n =>
    have hmono := size_mono x sz step 0 n (Nat.zero_le n)
    have hsmall := omitted n he.symm
    omega

theorem omitted_forces_escape {I : Type} (x : Nat -> I) (sz : I -> Nat)
    (step : ∀ n, sz (x n) <= sz (x (n+1)))
    (full : ∀ m n, x (m+1) = x (n+1) ->
       sz (x n) = sz (x (n+1)) -> x m = x n)
    (omitted : ∀ n, x (n+1) = x 0 -> sz (x n) < sz (x 0)) :
    ∀ m n, x m = x n -> m = n :=
  no_return_injective x sz step full (omitted_no_return x sz step omitted)

-- A displacement path out of the finitely edited component region S
-- either returns or is an escape chain. The capacity and monotonicity
-- properties are only required for targets outside S.
theorem nonescaping_displacement_returns {I : Type} (x : Nat -> I) (sz : I -> Nat)
    (S : I -> Prop) (hs : S (x 0))
    (step : ∀ n, ¬ S (x (n+1)) -> sz (x n) <= sz (x (n+1)))
    (full : ∀ m n, ¬ S (x (n+1)) -> x (m+1) = x (n+1) ->
       sz (x n) = sz (x (n+1)) -> x m = x n)
    (noescape : ¬ (∀ m n, x m = x n -> m = n)) :
    ∃ k, 0 < k ∧ S (x k) := by
  classical
  apply Classical.byContradiction
  intro h
  have hout : ∀ n, ¬ S (x (n+1)) := by
    intro n hn
    exact h ⟨n+1,by omega,hn⟩
  have mono : ∀ n, sz (x n) <= sz (x (n+1)) := fun n => step n (hout n)
  have cap : ∀ m n, x (m+1) = x (n+1) ->
       sz (x n) = sz (x (n+1)) -> x m = x n :=
    fun m n he hz => full m n (hout n) he hz
  have nr : ∀ k, 0 < k -> x 0 ≠ x k := by
    intro k hk he
    cases k with
    | zero => omega
    | succ n => exact hout n (he ▸ hs)
  exact noescape (no_return_injective x sz mono cap nr)

#print axioms size_mono
#print axioms repeat_forces_return
#print axioms no_return_injective
#print axioms omitted_no_return
#print axioms omitted_forces_escape
#print axioms nonescaping_displacement_returns

end ComponentChain22
