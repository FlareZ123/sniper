import Std

namespace HybridPrecedence83

variable {I V : Type}

/-- A pairwise occurrence predicate, e.g. both position and value order. -/
def Valid (good : I → I → V → V → Prop) (a : I → V) : Prop :=
  ∀ i j, i ≠ j → good i j (a i) (a j)

def hybrid (a b : I → V) (s : I → Bool) : I → V :=
  fun i => if s i then b i else a i

/-- Directed edge j -> i: switching i while retaining j is forbidden. -/
def Edge (good : I → I → V → V → Prop) (a b : I → V) (j i : I) : Prop :=
  j ≠ i ∧ (¬ good i j (b i) (a j) ∨ ¬ good j i (a j) (b i))

def Closed (e : I → I → Prop) (s : I → Bool) : Prop :=
  ∀ j i, e j i → s i = true → s j = true

theorem valid_iff_closed (good : I → I → V → V → Prop) (a b : I → V)
    (ha : Valid good a) (hb : Valid good b) (s : I → Bool) :
    Valid good (hybrid a b s) ↔ Closed (Edge good a b) s := by
  classical
  constructor
  · intro h j i he hi
    cases hj : s j
    · exfalso
      rcases he with ⟨hne, hn | hn⟩
      · exact hn (by simpa [hybrid, hi, hj] using h i j (Ne.symm hne))
      · exact hn (by simpa [hybrid, hi, hj] using h j i hne)
    · rfl
  · intro h i j hne
    cases hi : s i <;> cases hj : s j
    · simpa [hybrid, hi, hj] using ha i j hne
    · have hp : good i j (a i) (b j) := by
        apply Classical.byContradiction
        intro hn
        have hh := h i j ⟨hne, Or.inr hn⟩ hj
        simp [hi] at hh
      simpa [hybrid, hi, hj] using hp
    · have hp : good i j (b i) (a j) := by
        apply Classical.byContradiction
        intro hn
        have hh := h j i ⟨Ne.symm hne, Or.inl hn⟩ hi
        simp [hj] at hh
      simpa [hybrid, hi, hj] using hp
    · simpa [hybrid, hi, hj] using hb i j hne

inductive Reach (e : I → I → Prop) : I → I → Prop where
  | refl (i : I) : Reach e i i
  | tail {i j k : I} : Reach e i j → e j k → Reach e i k

theorem closed_reach {e : I → I → Prop} {s : I → Bool} (h : Closed e s)
    {j i : I} (r : Reach e j i) (hi : s i = true) : s j = true := by
  induction r with
  | refl => exact hi
  | tail r edge ih => exact ih (h _ _ edge hi)

/-- No valid hybrid can partially switch a strongly connected component. -/
theorem scc_atomic {e : I → I → Prop} {s : I → Bool} (h : Closed e s)
    {i j : I} (ij : Reach e i j) (ji : Reach e j i) : s i = s j := by
  cases hi : s i <;> cases hj : s j
  · rfl
  · have hh := closed_reach h ij hj
    simp [hi] at hh
  · have hh := closed_reach h ji hi
    simp [hj] at hh
  · rfl

/-- If one coordinate switches between two valid hybrids, every coordinate
    mutually reachable with it switches at the same transition. -/
theorem scc_transition (good : I → I → V → V → Prop) (a b : I → V)
    (ha : Valid good a) (hb : Valid good b) {s t : I → Bool}
    (hs : Valid good (hybrid a b s)) (ht : Valid good (hybrid a b t))
    {i j : I} (ij : Reach (Edge good a b) i j) (ji : Reach (Edge good a b) j i)
    (h : s i ≠ t i) : s j ≠ t j := by
  have h1 := scc_atomic ((valid_iff_closed good a b ha hb s).mp hs) ij ji
  have h2 := scc_atomic ((valid_iff_closed good a b ha hb t).mp ht) ij ji
  intro h3
  exact h (h1.trans (h3.trans h2.symm))

#print axioms valid_iff_closed
#print axioms closed_reach
#print axioms scc_atomic
#print axioms scc_transition
end HybridPrecedence83
