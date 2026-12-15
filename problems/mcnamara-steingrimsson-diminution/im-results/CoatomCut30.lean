import Std

namespace CoatomCut30

variable {O P : Type}

-- Length-indexed paths distinguish the final edge from the occurrence switches.
inductive Path (adj : P → P → Prop) : Nat → P → P → Prop where
  | refl (p : P) : Path adj 0 p p
  | cons {k : Nat} {p q r : P} : adj p q → Path adj k q r → Path adj (k+1) p r

def Adj (avoid : O → P → Prop) (forbidden : P → Prop) (p q : P) : Prop :=
  p ≠ q ∧ ¬ forbidden p ∧ ¬ forbidden q ∧ ∃ a, avoid a p ∧ avoid a q

/-- The extra +1 is necessary in the abstract lemma: the last occurrence may
mask both the current position and the requested terminal position. -/
theorem lift_path {step : O → O → Prop} {avoid : O → P → Prop}
    {forbidden : P → Prop}
    (common : ∀ {a b}, step a b → ∃ z, ¬ forbidden z ∧ avoid a z ∧ avoid b z)
    {k : Nat} {a b : O} (h : Path step k a b)
    {p q : P} (ha : avoid a p) (hb : avoid b q)
    (hp : ¬ forbidden p) (hq : ¬ forbidden q) :
    ∃ l, l ≤ k+1 ∧ Path (Adj avoid forbidden) l p q := by
  induction h generalizing p with
  | refl a =>
    by_cases e : p = q
    · subst q
      exact ⟨0, by omega, .refl p⟩
    · exact ⟨1, by omega, .cons ⟨e, hp, hq, a, ha, hb⟩ (.refl q)⟩
  | @cons k a b c hab hbc ih =>
    by_cases he : avoid b p
    · obtain ⟨l, hl, hpath⟩ := ih he hb hp
      exact ⟨l, by omega, hpath⟩
    · obtain ⟨z, hz, haz, hbz⟩ := common hab
      have hpz : p ≠ z := by
        intro e
        subst z
        exact he hbz
      obtain ⟨l, hl, hpath⟩ := ih hbz hb hz
      exact ⟨l+1, by omega, .cons ⟨hpz, hp, hz, a, ha, haz⟩ hpath⟩

-- Finite cardinalities of masks over [0,n).
def count (p : Nat → Bool) : Nat → Nat
  | 0 => 0
  | n+1 => count p n + if p n then 1 else 0

/-- A basic union bound, requiring no Mathlib finite-set API. -/
theorem count_cover (a b c : Nat → Bool) (n : Nat)
    (h : ∀ i, i < n → a i = true → b i = true ∨ c i = true) :
    count a n ≤ count b n + count c n := by
  induction n with
  | zero => simp [count]
  | succ n ih =>
    have h' := ih (fun i hi => h i (by omega))
    have hn := h n (by omega)
    cases ha : a n <;> cases hb : b n <;> cases hc : c n <;>
      simp [count, ha, hb, hc] at * <;> omega

/-- A common omitted position outside the forbidden mask follows from the
cardinal gap. Here `a` and `b` are omission masks, not selected masks. -/
theorem common_outside (a b f : Nat → Bool) (n r d c : Nat)
    (ha : count a n = r)
    (hd : count (fun i => a i && !b i) n ≤ d)
    (hc : count f n ≤ c) (gap : d+c < r) :
    ∃ i, i < n ∧ a i = true ∧ b i = true ∧ f i = false := by
  classical
  by_cases h : ∃ i, i < n ∧ a i = true ∧ b i = true ∧ f i = false
  · exact h
  · exfalso
    have hcov : ∀ i, i < n → a i = true → (a i && !b i) = true ∨ f i = true := by
      intro i hi hai
      cases hbi : b i
      · exact Or.inl (by simpa using hai)
      · right
        cases hf : f i
        · exact False.elim (h ⟨i,hi,hai,hbi,hf⟩)
        · rfl
    have hu := count_cover a (fun i => a i && !b i) f n hcov
    omega

/-- Graph connectivity after removing any forbidden mask of size below r-d.
All occurrence transitions remove at most d previously omitted positions. -/
theorem robust_connectivity {step : O → O → Prop} (mask : O → Nat → Bool)
    (f : Nat → Bool) (n r d c : Nat)
    (hsize : ∀ a, count (mask a) n = r)
    (hchange : ∀ {a b}, step a b → count (fun i => mask a i && !(mask b i)) n ≤ d)
    (hf : count f n ≤ c) (gap : d+c < r)
    {a b : O} {k : Nat} (hpath : Path step k a b)
    {p q : Fin n} (hp : mask a p.val = true) (hq : mask b q.val = true)
    (hfp : f p.val = false) (hfq : f q.val = false) :
    ∃ l, l ≤ k+1 ∧ Path (Adj (fun a (i : Fin n) => mask a i.val = true)
      (fun i => f i.val = true)) l p q := by
  refine lift_path (step := step) (avoid := fun a (i : Fin n) => mask a i.val = true)
    (forbidden := fun i => f i.val = true) ?_ hpath hp hq (by simp [hfp]) (by simp [hfq])
  intro a b hab
  obtain ⟨i,hi,hai,hbi,hfi⟩ := common_outside (mask a) (mask b) f n r d c
    (hsize a) (hchange hab) hf gap
  exact ⟨⟨i,hi⟩, by simp [hfi], hai, hbi⟩

#print axioms lift_path
#print axioms count_cover
#print axioms common_outside
#print axioms robust_connectivity
end CoatomCut30
