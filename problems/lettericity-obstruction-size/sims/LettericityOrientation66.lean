import Std

namespace LettericityOrientation66

/-- Two nonconstant functions have a common distinguished unordered pair.
    Here the functions can be neighborhood rows, with arbitrary codomains. -/
theorem commonDistinguished {A B C : Type} (f : A → B) (g : A → C)
    (hf : ∃ a b, f a ≠ f b) (hg : ∃ a b, g a ≠ g b) :
    ∃ a b, f a ≠ f b ∧ g a ≠ g b := by
  classical
  obtain ⟨a, b, hab⟩ := hf
  by_cases h : g a = g b
  · obtain ⟨u, v, huv⟩ := hg
    have hc : ∃ c, g c ≠ g a := by
      by_cases hu : g u = g a
      · exact ⟨v, fun hv => huv (hu.trans hv.symm)⟩
      · exact ⟨u, hu⟩
    obtain ⟨c, hca⟩ := hc
    by_cases hfa : f c = f a
    · exact ⟨c, b, fun hfb => hab (hfa.symm.trans hfb),
        fun hgb => hca (hgb.trans h.symm)⟩
    · exact ⟨c, a, hfa, hca⟩
  · exact ⟨a, b, hab, h⟩

/-- At the left endpoint of a mixed decoder pair, `direction=true`
    means adjacency is equivalent to being earlier in the word. -/
def precedes (direction edge : Bool) : Bool := direction == edge

/-- A difference between two rows forces their internal order.
    All hypotheses here are literal precedence requirements on the
    two edges to the distinguishing vertex. -/
theorem distinguishedOrder (x y z : Nat) (direction ex ey : Bool)
    (hxy : ex ≠ ey)
    (hx : decide (x < z) = precedes direction ex)
    (hy : decide (y < z) = precedes direction ey)
    (_hxne : x ≠ z) (_hyne : y ≠ z) :
    decide (x < y) = precedes direction ex := by
  cases direction <;> cases ex <;> cases ey <;>
    simp [precedes] at hxy hx hy ⊢ <;> omega

/-- Equality of the order forced by two differing neighborhood rows
    gives the parity relation between their decoder directions. -/
theorem localParity (d e s t : Bool)
    (h : precedes d s = precedes e t) :
    Bool.xor d e = Bool.xor s t := by
  cases d <;> cases e <;> cases s <;> cases t <;> simp_all [precedes, Bool.xor]

/-- A reference bit and offset determine each incident orientation. -/
theorem offsetDetermines (d r o : Bool) (h : Bool.xor d r = o) :
    d = Bool.xor r o := by
  cases d <;> cases r <;> cases o <;> simp_all [Bool.xor]

/-- Compare two solutions of the same parity constraint. Their flip
    relative to each other is identical at the two endpoints. -/
theorem parityFlip (a b a' b' : Bool)
    (h : Bool.xor a b = Bool.xor a' b') :
    Bool.xor a a' = Bool.xor b b' := by
  cases a <;> cases b <;> cases a' <;> cases b' <;> simp_all [Bool.xor]

/-- Undirected walk; enough to formalize signed-component rigidity. -/
inductive Walk {V : Type} (E : V → V → Prop) : V → V → Prop
  | nil (u) : Walk E u u
  | step {u v w} : E u v → Walk E v w → Walk E u w

theorem parityComponent {V : Type} {E : V → V → Prop}
    (a b : V → Bool)
    (h : ∀ u v, E u v → Bool.xor (a u) (a v) = Bool.xor (b u) (b v))
    {u v : V} (w : Walk E u v) : Bool.xor (a u) (b u) = Bool.xor (a v) (b v) := by
  induction w with
  | nil => rfl
  | @step u v w huv _ ih =>
    exact (parityFlip _ _ _ _ (h u v huv)).trans ih

/-- Fixing one reference sign at a root fixes all orientation signs
    in its connected component. -/
theorem componentUnique {V : Type} {E : V → V → Prop}
    (a b : V → Bool)
    (h : ∀ u v, E u v → Bool.xor (a u) (a v) = Bool.xor (b u) (b v))
    {r v : V} (w : Walk E r v) (hr : a r = b r) : a v = b v := by
  have hw := parityComponent a b h w
  rw [hr] at hw
  cases hbr : b r <;> cases hav : a v <;> cases hbv : b v <;>
    simp_all [Bool.xor]

/-- Adjacency in the undirected cycle on indices 0,...,n-1. -/
def CycleAdj (n i j : Nat) : Prop :=
  i + 1 = j ∨ j + 1 = i ∨ (i = 0 ∧ j + 1 = n) ∨ (j = 0 ∧ i + 1 = n)

def predIdx (n i : Nat) : Nat := if i = 0 then n - 1 else i - 1
def succIdx (n i : Nat) : Nat := if i + 1 = n then 0 else i + 1

/-- Two distinct cycle indices can have the same pair of neighbors only
    in a quadrilateral. This is the repeated-label obstruction in a
    chordless cycle of a blowup graph. -/
theorem commonCycleNeighbors (n i j : Nat)
    (hn : 3 ≤ n) (hi : i < n) (hj : j < n) (hij : i ≠ j)
    (hp : CycleAdj n j (predIdx n i)) (hs : CycleAdj n j (succIdx n i)) : n = 4 := by
  unfold CycleAdj at hp hs
  unfold predIdx at hp
  unfold succIdx at hs
  split at hp <;> split at hs <;> omega

/-- Repeated labels are impossible in a chordless cycle of length other
    than four when adjacency depends only on the labels. -/
theorem chordlessRepeatedLabel {L : Type} (n : Nat) (label : Nat → L)
    (adj : L → L → Prop) (hn : 3 ≤ n)
    (hc : ∀ i j, i < n → j < n → i ≠ j → (adj (label i) (label j) ↔ CycleAdj n i j))
    (hloop : ∀ a, ¬ adj a a)
    {i j : Nat} (hi : i < n) (hj : j < n) (hij : i ≠ j)
    (heq : label i = label j) : n = 4 := by
  have hp0 : predIdx n i < n := by unfold predIdx; split <;> omega
  have hs0 : succIdx n i < n := by unfold succIdx; split <;> omega
  have hp1 : i ≠ predIdx n i := by unfold predIdx; split <;> omega
  have hs1 : i ≠ succIdx n i := by unfold succIdx; split <;> omega
  have hp2 : CycleAdj n i (predIdx n i) := by unfold CycleAdj predIdx; split <;> omega
  have hs2 : CycleAdj n i (succIdx n i) := by unfold CycleAdj succIdx; split <;> omega
  have hp3 : adj (label i) (label (predIdx n i)) := (hc _ _ hi hp0 hp1).mpr hp2
  have hs3 : adj (label i) (label (succIdx n i)) := (hc _ _ hi hs0 hs1).mpr hs2
  have hjp : j ≠ predIdx n i := by
    intro h; rw [← h, heq] at hp3; exact hloop _ hp3
  have hjs : j ≠ succIdx n i := by
    intro h; rw [← h, heq] at hs3; exact hloop _ hs3
  apply commonCycleNeighbors n i j hn hi hj hij
  · apply (hc _ _ hj hp0 hjp).mp
    rwa [heq] at hp3
  · apply (hc _ _ hj hs0 hjs).mp
    rwa [heq] at hs3

#print axioms commonDistinguished
#print axioms distinguishedOrder
#print axioms localParity
#print axioms offsetDetermines
#print axioms parityFlip
#print axioms parityComponent
#print axioms componentUnique
#print axioms commonCycleNeighbors
#print axioms chordlessRepeatedLabel

end LettericityOrientation66
