import Std

namespace ShallowUnitComponent100

variable {R : Type}

/-- Equality of an unordered pair, including multiplicities. -/
def PEq (a b c d : R) : Prop := (a = c ∧ b = d) ∨ (a = d ∧ b = c)

theorem pair_shift {a b c : R} (h : PEq a b b c) : a = c := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · exact h1.trans h2
  · exact h1

theorem pair_scalar {a b c : R} (h : PEq a b c c) : a = c ∧ b = c := by
  rcases h with h | h <;> exact h

theorem two_step_extend (f : Nat → R) (k : Nat)
    (h0 : f 1 = f 3)
    (h : ∀ i, 1 ≤ i → i ≤ k → f (i+1) = f (i+3)) :
    ∀ j, 1 ≤ j → j ≤ k+1 → f j = f (j+2) := by
  intro j hj hjk
  by_cases e : j = 1
  · subst j; exact h0
  · have hh := h (j-1) (by omega) (by omega)
    have e1 : j-1+1 = j := by omega
    have e2 : j-1+3 = j+2 := by omega
    simpa only [e1,e2] using hh

theorem chain_constant (f : Nat → R) (n : Nat)
    (h : ∀ i, 1 ≤ i → i < n → f i = f (i+1)) :
    ∀ i, 1 ≤ i → i ≤ n → f i = f 1 := by
  intro i
  induction i with
  | zero => omega
  | succ i ih =>
    intro hi hn
    by_cases e : i = 0
    · subst i; rfl
    · exact (h i (by omega) (by omega)).symm.trans (ih (by omega) (by omega))

theorem parity_chain (f : Nat → R) (n : Nat)
    (h : ∀ i, 1 ≤ i → i+2 ≤ n → f i = f (i+2)) :
    ∀ i, 1 ≤ i → i ≤ n → f i = if i % 2 = 1 then f 1 else f 2 := by
  intro i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    intro hi hn
    by_cases h1 : i = 1
    · subst i; simp
    by_cases h2 : i = 2
    · subst i; simp
    have hs : f (i-2) = f i := by
      have hh := h (i-2) (by omega) (by omega)
      have e : i-2+2 = i := by omega
      simpa only [e] using hh
    have hp := ih (i-2) (by omega) (by omega) (by omega)
    have he : (i-2)%2 = i%2 := by omega
    rw [he] at hp
    exact hs.symm.trans hp

theorem scalar_bridge (f : Nat → R) (k : Nat) (hk : 1 ≤ k)
    (h0 : f 2 = f 3)
    (h : ∀ i, 1 ≤ i → i ≤ k → f (i+2) = f (i+3))
    (j a b : Nat)
    (ha : 2 ≤ a ∧ a ≤ 4) (hb : 2 ≤ b ∧ b ≤ 4)
    (hpair : PEq (f 1) (f j) (f a) (f b)) :
    ∀ t, 1 ≤ t → t ≤ k+3 → f t = f 1 := by
  have hc : ∀ t, 2 ≤ t → t ≤ k+3 → f t = f 2 := by
    let g : Nat → R := fun i => f (i+1)
    have hstep : ∀ i, 1 ≤ i → i < k+2 → g i = g (i+1) := by
      intro i hi hn
      by_cases e : i=1
      · subst i; exact h0
      · have hh := h (i-1) (by omega) (by omega)
        dsimp [g]
        have e1 : i-1+2=i+1 := by omega
        have e2 : i-1+3=i+1+1 := by omega
        simpa only [e1,e2] using hh
    intro t ht hn
    have hh := chain_constant g (k+2) hstep (t-1) (by omega) (by omega)
    dsimp [g] at hh
    have e : t-1+1=t := by omega
    simpa only [e] using hh
  have h12 : f 1 = f 2 := by
    rcases hpair with hpair | hpair
    · exact hpair.1.trans (hc a ha.1 (by omega))
    · exact hpair.1.trans (hc b hb.1 (by omega))
  intro t ht hn
  by_cases e : t=1
  · subst t; rfl
  · exact (hc t (by omega) hn).trans h12.symm

inductive LocalShape where
  | zero | mixedOne | delayedOne | mixedTwo | scalarOne | scalarTwo | pureOneTwo
  deriving DecidableEq

/-- Ordered grade labels, up to swapping, after multiplying by an outside M1. -/
def withMixedOne : LocalShape → Nat × Nat
  | .zero => (1,2)
  | .mixedOne => (2,3)
  | .delayedOne => (2,3)
  | .mixedTwo => (3,4)
  | .scalarOne => (2,2)
  | .scalarTwo => (3,3)
  | .pureOneTwo => (2,3)

theorem missing_corner (f : Nat → R) (h13 : f 1 = f 3)
    (h24 : f 2 = f 4) (hne : f 1 ≠ f 2) (s : LocalShape)
    (h : PEq (f (withMixedOne s).1) (f (withMixedOne s).2) (f 3) (f 3)) :
    s = .scalarTwo := by
  have hc := pair_scalar h
  cases s with
  | zero =>
    exact False.elim (hne (h13.trans hc.2.symm))
  | mixedOne =>
    exact False.elim (hne (h13.trans hc.1.symm))
  | delayedOne =>
    exact False.elim (hne (h13.trans hc.1.symm))
  | mixedTwo =>
    exact False.elim (hne (h13.trans (h24.trans hc.2).symm))
  | scalarOne =>
    exact False.elim (hne (h13.trans hc.1.symm))
  | scalarTwo => rfl
  | pureOneTwo =>
    exact False.elim (hne (h13.trans hc.1.symm))

theorem final_corner {a b : R} (hne : a ≠ b) : ¬ PEq a b a a := by
  intro h; exact hne (pair_scalar h).2.symm

/-- A factorization on the unit-bearing domain forces opposite nonunit witnesses
    and fixes three corners of the missing rectangle. -/
theorem rectangle {A B : Type} (ua : A → Prop) (ub : B → Prop)
    (U : B → Prop) (V : A → Prop) (a0 a1 : A) (b0 b1 : B)
    (hu : U b0) (hv : V a0) (ha : ua a1) (hb : ub b1)
    (hdisj : ∀ a b, ua a ∨ ub b → ¬ (U b ∧ V a)) :
    ¬ ua a0 ∧ ¬ ub b0 ∧ (U b0 ∧ ¬ V a1) ∧
      (V a0 ∧ ¬ U b1) ∧ (¬ U b1 ∧ ¬ V a1) := by
  have hna0 : ¬ ua a0 := fun h => hdisj a0 b0 (Or.inl h) ⟨hu,hv⟩
  have hnb0 : ¬ ub b0 := fun h => hdisj a0 b0 (Or.inr h) ⟨hu,hv⟩
  have hnva1 : ¬ V a1 := fun h => hdisj a1 b0 (Or.inl ha) ⟨hu,h⟩
  have hnub1 : ¬ U b1 := fun h => hdisj a0 b1 (Or.inr hb) ⟨h,hv⟩
  exact ⟨hna0,hnb0,⟨hu,hnva1⟩,⟨hv,hnub1⟩,⟨hnub1,hnva1⟩⟩

#print axioms pair_shift
#print axioms pair_scalar
#print axioms two_step_extend
#print axioms chain_constant
#print axioms parity_chain
#print axioms scalar_bridge
#print axioms missing_corner
#print axioms final_corner
#print axioms rectangle

end ShallowUnitComponent100
