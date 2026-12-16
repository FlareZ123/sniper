import Std

namespace NestedRings

/-- Even incidence at a degree-three vertex, expressed without a graph library. -/
def Even3 (a b m : Prop) : Prop :=
  (¬ a ∧ ¬ b ∧ ¬ m) ∨ (a ∧ b ∧ ¬ m) \/
  (a ∧ ¬ b ∧ m) ∨ (¬ a ∧ b ∧ m)

/-- Each ring edge has one residual occurrence. One occurrence of the matching
edge is already enough to rule out using the two ring edges together. -/
theorem forcedMatching {E I : Type} (C : I → List E) (a b m : E)
    (ua : ∀ i j, a ∈ C i → a ∈ C j → i = j)
    (ub : ∀ i j, b ∈ C i → b ∈ C j → i = j)
    (hm : ∃ i, m ∈ C i)
    (he : ∀ i, Even3 (a ∈ C i) (b ∈ C i) (m ∈ C i))
    (i : I) (h : a ∈ C i ∨ b ∈ C i) : m ∈ C i := by
  obtain ⟨j, hj⟩ := hm
  classical
  by_cases hn : m ∈ C i
  · exact hn
  exfalso
  have hab : a ∈ C i ∧ b ∈ C i := by
    rcases he i with h0 | h1 | h2 | h3
    · rcases h with ha | hb
      · exact False.elim (h0.1 ha)
      · exact False.elim (h0.2.1 hb)
    · exact ⟨h1.1, h1.2.1⟩
    · exact False.elim (hn h2.2.2)
    · exact False.elim (hn h3.2.2)
  rcases he j with h0 | h1 | h2 | h3
  · exact h0.2.2 hj
  · exact h1.2.2 hj
  · exact hn (ua j i h2.1 hab.1 ▸ hj)
  · exact hn (ub j i h3.2.1 hab.2 ▸ hj)

inductive Edge where
  | ring : Nat → Bool → Bool → Edge
  | spoke : Nat → Bool → Edge
  | lower : Nat → Edge
  deriving DecidableEq

def height : Edge → Nat
  | .ring n _ _ => n
  | .spoke n _ => n
  | .lower _ => 0

def bound : List Edge → Nat
  | [] => 0
  | e :: l => max (height e) (bound l)

theorem height_le_bound (e : Edge) (l : List Edge) (h : e ∈ l) : height e ≤ bound l := by
  induction l with
  | nil => simp at h
  | cons a l ih =>
    rcases List.mem_cons.mp h with h | h
    · subst a
      exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih h) (Nat.le_max_right _ _)

/-- The incidence assumptions hold on any infinite alternating tail, regardless
of the finite or infinite graph attached below its first ring. -/
theorem noAlternatingTail {I : Type} (C : I → List Edge)
    (once : ∀ n a b i j, Edge.ring n a b ∈ C i → Edge.ring n a b ∈ C j → i = j)
    (covered : ∀ n b, ∃ i, Edge.spoke n b ∈ C i)
    (outEven : ∀ n b i, Even3 (Edge.ring n false b ∈ C i)
      (Edge.ring n true b ∈ C i) (Edge.spoke n b ∈ C i))
    (inEven : ∀ n a i, Even3 (Edge.ring (n+1) a false ∈ C i)
      (Edge.ring (n+1) a true ∈ C i) (Edge.spoke n a ∈ C i)) :
    ∀ n a b i, Edge.ring n a b ∉ C i := by
  intro n a b i h
  have step : ∀ k, (∃ x y, Edge.ring k x y ∈ C i) →
      ∃ x y, Edge.ring (k+1) x y ∈ C i := by
    intro k hring
    obtain ⟨x, y, hr⟩ := hring
    have hor : Edge.ring k false y ∈ C i ∨ Edge.ring k true y ∈ C i := by
      cases x
      · exact Or.inl hr
      · exact Or.inr hr
    have hs := forcedMatching C (.ring k false y) (.ring k true y) (.spoke k y)
      (once k false y) (once k true y) (covered k y) (outEven k y) i hor
    rcases inEven k y i with h0 | h1 | h2 | h3
    · exact False.elim (h0.2.2 hs)
    · exact False.elim (h1.2.2 hs)
    · exact ⟨y, false, h2.1⟩
    · exact ⟨y, true, h3.2.1⟩
  have all : ∀ t, ∃ x y, Edge.ring (n+t) x y ∈ C i := by
    intro t
    induction t with
    | zero => exact ⟨a, b, h⟩
    | succ t ih => simpa [Nat.add_assoc] using step (n+t) ih
  obtain ⟨x, y, hy⟩ := all (bound (C i)+1)
  have hle := height_le_bound (.ring (n+(bound (C i)+1)) x y) (C i) hy
  simp [height] at hle
  omega

theorem noResidualCover {I : Type} (C : I → List Edge)
    (once : ∀ n a b i j, Edge.ring n a b ∈ C i → Edge.ring n a b ∈ C j → i = j)
    (ringCovered : ∃ i, Edge.ring 0 false false ∈ C i)
    (covered : ∀ n b, ∃ i, Edge.spoke n b ∈ C i)
    (outEven : ∀ n b i, Even3 (Edge.ring n false b ∈ C i)
      (Edge.ring n true b ∈ C i) (Edge.spoke n b ∈ C i))
    (inEven : ∀ n a i, Even3 (Edge.ring (n+1) a false ∈ C i)
      (Edge.ring (n+1) a true ∈ C i) (Edge.spoke n a ∈ C i)) : False := by
  obtain ⟨i, hi⟩ := ringCovered
  exact noAlternatingTail C once covered outEven inEven 0 false false i hi

#print axioms forcedMatching
#print axioms height_le_bound
#print axioms noAlternatingTail
#print axioms noResidualCover
end NestedRings
