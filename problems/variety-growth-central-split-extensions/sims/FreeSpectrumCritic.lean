import Std

namespace FreeSpectrumCritic

-- A surjection recorded together with its ordered first-occurrence section.
structure OrderedDup (m n : Nat) where
  f : Fin m → Fin n
  first : Fin n → Fin m
  rightInv : ∀ i, f (first i) = i
  earliest : ∀ j, first (f j) ≤ j
  strict : ∀ i k, i < k → first i < first k

def FirstDiff {A : Type} {n : Nat} (x y : Fin n → A) (i : Fin n) : Prop :=
  (∀ k, k < i → x k = y k) ∧ x i ≠ y i

theorem orderedEarlier {m n : Nat} (d : OrderedDup m n) (i : Fin n)
    (j : Fin m) (hj : j < d.first i) : d.f j < i := by
  by_cases h : d.f j < i
  · exact h
  have hle : i ≤ d.f j := by omega
  have hm : d.first i ≤ d.first (d.f j) := by
    rcases Fin.lt_or_eq_of_le hle with hlt | heq
    · exact Fin.le_of_lt (d.strict i (d.f j) hlt)
    · rw [heq]; omega
  have hbad : d.first i ≤ j := Fin.le_trans hm (d.earliest j)
  omega

theorem firstDiff_dup {A : Type} {m n : Nat} (d : OrderedDup m n)
    (x y : Fin n → A) (i : Fin n) (h : FirstDiff x y i) :
    FirstDiff (x ∘ d.f) (y ∘ d.f) (d.first i) := by
  constructor
  · intro j hj
    exact h.1 (d.f j) (orderedEarlier d i j hj)
  · simpa [Function.comp_def, d.rightInv i] using h.2

theorem dup_injective {A : Type} {m n : Nat} (d : OrderedDup m n)
    (x y : Fin n → A) (h : x ∘ d.f = y ∘ d.f) : x = y := by
  funext i
  have hi := congrFun h (d.first i)
  simpa [Function.comp_def, d.rightInv i] using hi

def Absorbing {A : Type} {n : Nat} (one : A) (w : (Fin n → A) → A) : Prop :=
  ∀ x, (∃ i, x i = one) → w x = one

theorem absorbing_minor {A : Type} {m n : Nat} (one : A)
    (f : Fin m → Fin n) (surj : ∀ i, ∃ j, f j = i)
    (w : (Fin m → A) → A) (hw : Absorbing one w) :
    Absorbing one (fun x => w (x ∘ f)) := by
  intro x hx
  obtain ⟨i, hi⟩ := hx
  obtain ⟨j, hj⟩ := surj i
  exact hw (x ∘ f) ⟨j, by simpa [Function.comp_def, hj] using hi⟩

-- Restriction to tuples avoiding the identity determines an absorbing function.
theorem absorbing_restrict_injective {A : Type} {n : Nat} (one : A)
    (u v : (Fin n → A) → A) (hu : Absorbing one u) (hv : Absorbing one v)
    (h : ∀ x, (∀ i, x i ≠ one) → u x = v x) : u = v := by
  classical
  funext x
  by_cases hx : ∃ i, x i = one
  · rw [hu x hx, hv x hx]
  · exact h x (fun i hi => hx ⟨i, hi⟩)

-- The binomial-transform argument is in the manuscript. These are the
-- kernel checks for the minor map itself.
#print axioms orderedEarlier
#print axioms firstDiff_dup
#print axioms dup_injective
#print axioms absorbing_minor
#print axioms absorbing_restrict_injective
end FreeSpectrumCritic
