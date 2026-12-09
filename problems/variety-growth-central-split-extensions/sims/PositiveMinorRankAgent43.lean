import Std

namespace PositiveMinorRankAgent43

/-- The selected positions are the first occurrences of their indices. -/
def OrderedDup {m n : Nat} (f : Fin m → Fin n) (p : Fin n → Fin m) : Prop :=
  (∀ i, f (p i) = i) ∧
  (∀ i j, i < j → p i < p j) ∧
  (∀ k, p (f k) ≤ k)

/-- The first differing index of two words becomes its first selected occurrence. -/
theorem orderedDup_firstDifference {m n : Nat} {α : Type}
    (f : Fin m → Fin n) (p : Fin n → Fin m) (h : OrderedDup f p)
    (u v : Fin n → α) (i : Fin n)
    (hbefore : ∀ j, j < i → u j = v j) (hneq : u i ≠ v i) :
    (∀ k, k < p i → u (f k) = v (f k)) ∧ u (f (p i)) ≠ v (f (p i)) := by
  rcases h with ⟨hp, hmono, hfirst⟩
  constructor
  · intro k hk
    apply hbefore
    by_cases hn : f k < i
    · exact hn
    · have hge : i ≤ f k := Fin.not_lt.mp hn
      have hge' : p i ≤ p (f k) := by
        rcases Fin.lt_or_eq_of_le hge with hlt | heq
        · exact Fin.le_of_lt (hmono _ _ hlt)
        · simp [heq]
      have hh : p i ≤ k := Fin.le_trans hge' (hfirst k)
      omega
  · rw [hp i]
    exact hneq

/-- Duplication is injective on words; no cancellation of pivot coordinates occurs. -/
theorem orderedDup_injective {m n : Nat} {α : Type}
    (f : Fin m → Fin n) (p : Fin n → Fin m) (h : OrderedDup f p)
    (u v : Fin n → α) (heq : ∀ k, u (f k) = v (f k)) : u = v := by
  funext i
  simpa [h.1 i] using heq (p i)

/-- Read a word in a deterministic automaton. -/
def run {σ α : Type} (δ : σ → α → σ) (s : σ) (w : List α) : σ :=
  w.foldl δ s

@[simp] theorem run_nil {σ α : Type} (δ : σ → α → σ) (s : σ) :
    run δ s [] = s := rfl

@[simp] theorem run_cons {σ α : Type} (δ : σ → α → σ) (s : σ) (a : α) (w : List α) :
    run δ s (a :: w) = run δ (δ s a) w := rfl

theorem run_append {σ α : Type} (δ : σ → α → σ) (s : σ) (u v : List α) :
    run δ s (u ++ v) = run δ (run δ s u) v := by
  induction u generalizing s with
  | nil => rfl
  | cons a u ih => simpa only [List.cons_append, run_cons] using ih (δ s a)

/-- Every loop word over the loop alphabet stays in the same state. -/
theorem run_loopWord {σ α : Type} (δ : σ → α → σ) (s : σ) (w : List α)
    (h : ∀ a ∈ w, δ s a = s) : run δ s w = s := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    rw [run_cons, h a (by simp)]
    exact ih (fun b hb => h b (by simp [hb]))

/-- Replacing a loop segment by an arbitrary loop word preserves the endpoint.
This proves the all-length cylinder implication independently of the size of
any automaton, the alphabet, or the inserted word. -/
theorem acceptingCylinder {σ α : Type} (δ : σ → α → σ) (s : σ)
    (u v w : List α) (h : ∀ a ∈ w, δ (run δ s u) a = run δ s u) :
    run δ s (u ++ w ++ v) = run δ s (u ++ v) := by
  rw [run_append, run_append δ s u w, run_loopWord δ (run δ s u) w h, run_append]

/-- A fixed context does not identify two distinct inserted words. -/
theorem cylinder_injective {α : Type} (u v w z : List α)
    (h : u ++ w ++ v = u ++ z ++ v) : w = z := by
  have h' : u ++ (w ++ v) = u ++ (z ++ v) := by simpa only [List.append_assoc] using h
  exact List.append_cancel_right (List.append_cancel_left h')

/-- In a strictly progressing finite-state scan, every change costs at least
one unit of the progress bound. -/
def changes {σ α : Type} [DecidableEq σ] (δ : σ → α → σ) (s : σ) : List α → Nat
  | [] => 0
  | a :: w => (if δ s a = s then 0 else 1) + changes δ (δ s a) w

theorem changes_bound {σ α : Type} [DecidableEq σ] (δ : σ → α → σ)
    (r : σ → Nat) (h : ∀ s a, δ s a ≠ s → r s < r (δ s a))
    (s : σ) (w : List α) : r s + changes δ s w ≤ r (run δ s w) := by
  induction w generalizing s with
  | nil => simp [changes]
  | cons a w ih =>
    simp only [changes, run_cons]
    specialize ih (δ s a)
    split
    · rename_i heq
      rw [heq] at ih ⊢
      omega
    · rename_i hne
      have hs := h s a hne
      omega

/-- Equal kernels of evaluation maps remain equal after restriction.
No compatibility of diagonal partitions across arities is assumed. -/
def SameKernel {X S : Type} (one : S) (e g : X → S) : Prop :=
  ∀ x, e x = one ↔ g x = one

theorem sameKernel_pullback {X Y S : Type} (one : S) (e g : X → S)
    (h : SameKernel one e g) (f : Y → X) :
    SameKernel one (fun y => e (f y)) (fun y => g (f y)) := by
  intro y
  exact h (f y)

theorem inactive_pullback {X Y S : Type} (one : S) (e : X → S)
    (h : ∀ x, e x = one) (f : Y → X) : ∀ y, e (f y) = one := by
  intro y
  exact h (f y)

/-- Distinct independent diagonal blocks shatter their selected coordinates,
even when each coordinate is twisted by a different automorphism. The proof
uses a right inverse only, hence applies to all types and arbitrary index sets. -/
theorem distinctBlocks_surjective {I B S : Type} (b : I → B)
    (hinj : ∀ i j, b i = b j → i = j) (twist untwist : I → S → S)
    (hr : ∀ i x, twist i (untwist i x) = x) (one : S) (v : I → S) :
    ∃ f : B → S, ∀ i, twist i (f (b i)) = v i := by
  classical
  let f (z : B) : S := if h : ∃ i, b i = z then
    untwist (Classical.choose h) (v (Classical.choose h)) else one
  refine ⟨f, ?_⟩
  intro i
  have h : ∃ j, b j = b i := ⟨i, rfl⟩
  have heq : Classical.choose h = i := hinj _ _ (Classical.choose_spec h)
  simp [f, h, heq, hr]

#print axioms orderedDup_firstDifference
#print axioms orderedDup_injective
#print axioms run_append
#print axioms run_loopWord
#print axioms acceptingCylinder
#print axioms cylinder_injective
#print axioms changes_bound
#print axioms sameKernel_pullback
#print axioms inactive_pullback
#print axioms distinctBlocks_surjective
end PositiveMinorRankAgent43
