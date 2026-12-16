import Std
import Std.Tactic

/-! Discrete support for the all-depth M3 extension. The rank-word and Fourier
    hypotheses are established analytically in the manuscript. No bound on
    prime exponents is encoded here. -/
namespace M3DepthLift2

-- unordered residue equality, preserving multiplicity
 def same {α : Type} (r : Nat → α) (a b c d : Nat) : Prop :=
  (r a = r c ∧ r b = r d) ∨ (r a = r d ∧ r b = r c)

theorem low_pair_uniform {α : Type} {r : Nat → α} {a b c d : Nat}
    (hc : 1 ≤ c ∧ c ≤ 5) (hd : 1 ≤ d ∧ d ≤ 5)
    (h : ∀ j, 1 ≤ j → j ≤ 5 → r j = r 1)
    (hr : same r a b c d) : r a = r 1 ∧ r b = r 1 := by
  have h₁ := h c hc.1 hc.2
  have h₂ := h d hd.1 hd.2
  rcases hr with ⟨x,y⟩ | ⟨x,y⟩
  · exact ⟨x.trans h₁, y.trans h₂⟩
  · exact ⟨x.trans h₂, y.trans h₁⟩

-- If every pair in a slab transports to low labels, nonuniformity forces
-- grade 5 out of a common class of grades 1--4, regardless of high labels.
theorem low_isolation {α β : Type} {r : Nat → α} (a b : β → Nat)
    (low : ∀ x, ∃ c d, (1 ≤ c ∧ c ≤ 5) ∧ (1 ≤ d ∧ d ≤ 5) ∧ same r (a x) (b x) c d)
    (nonuniform : ∃ x, r (a x) ≠ r 1 ∨ r (b x) ≠ r 1)
    (h : ∀ j, 1 ≤ j → j ≤ 4 → r j = r 1) : r 5 ≠ r 1 := by
  intro h5
  obtain ⟨x, hx⟩ := nonuniform
  obtain ⟨c,d,hc,hd,hr⟩ := low x
  have hall : ∀ j, 1 ≤ j → j ≤ 5 → r j = r 1 := by
    intro j h1 h2
    by_cases hj : j = 5
    · simpa [hj] using h5
    · exact h j h1 (by omega)
  obtain ⟨ha,hb⟩ := low_pair_uniform hc hd hall hr
  exact hx.elim (fun h => h ha) (fun h => h hb)

-- Shapes at a unit-containing nonzero frequency: scalar, ordered pure
-- diagonal, or consecutive genuinely mixed. The scalar is included in pure.
inductive Shape where
  | pure (x y : Nat)
  | mixed (x : Nat)
  deriving DecidableEq, Repr

def labels : Shape → Nat × Nat
  | .pure x y => (min x y, max x y)
  | .mixed x => (x,x+1)
def proj : Shape → Nat × Nat
  | .pure x y => (x,y)
  | .mixed x => (x,x)
def purity : Shape → Nat × Nat
  | .pure x y => (x,y)
  | .mixed x => (x+1,x+1)

theorem six_label_shape (s : Shape)
    (h₁ : (proj s).1 ≤ 5) (h₂ : (proj s).2 ≤ 5)
    (h : (labels s).2 = 6) : s = .mixed 5 := by
  cases s with
  | pure x y =>
    simp [proj, labels] at *
    omega
  | mixed x =>
    simp [proj, labels] at *
    congr

theorem low_neighbor_shape (s : Shape)
    (hx : 3 ≤ (proj s).1 ∧ (proj s).1 ≤ 4)
    (hy : 3 ≤ (proj s).2 ∧ (proj s).2 ≤ 4)
    (hp : 4 ≤ (purity s).1 ∧ (purity s).1 ≤ 5)
    (hq : 4 ≤ (purity s).2 ∧ (purity s).2 ≤ 5) :
    s = .mixed 3 ∨ s = .pure 4 4 ∨ s = .mixed 4 := by
  cases s with
  | pure x y =>
    simp [proj, purity] at *
    have ex : x = 4 := by omega
    have ey : y = 4 := by omega
    simp [ex,ey]
  | mixed x =>
    simp [proj, purity] at *
    have e : x = 3 ∨ x = 4 := by omega
    rcases e with e | e <;> simp [e]

-- At a prime with AC|BD on grades 2--5, a DF block can transport
-- to a neighbor BC, CC, or CD only if F joins C.
theorem high_neighbor_residue {α : Type} {r : Nat → α} (s : Shape)
    (hBD : r 3 = r 5) (hBC : r 3 ≠ r 4)
    (hs : s = .mixed 3 ∨ s = .pure 4 4 ∨ s = .mixed 4)
    (hr : same r 5 6 (labels s).1 (labels s).2) : r 6 = r 4 := by
  rcases hs with h | h | h
  · subst s
    change (r 5 = r 3 ∧ r 6 = r 4) ∨ (r 5 = r 4 ∧ r 6 = r 3) at hr
    rcases hr with h | h
    · exact h.2
    · exact False.elim (hBC (hBD.trans h.1))
  · subst s
    change (r 5 = r 4 ∧ r 6 = r 4) ∨ (r 5 = r 4 ∧ r 6 = r 4) at hr
    exact hr.elim And.right And.right
  · subst s
    change (r 5 = r 4 ∧ r 6 = r 5) ∨ (r 5 = r 5 ∧ r 6 = r 4) at hr
    rcases hr with h | h
    · exact False.elim (hBC (hBD.trans h.1))
    · exact h.2

-- Shared residue channels on labels 2--5 extend to 6 if F joins C.
def key (i : Nat) : Bool := i = 3 || i = 5

theorem key_2to6 {α : Type} {r : Nat → α}
    (hAC : r 2 = r 4) (hBD : r 3 = r 5) (hFC : r 6 = r 4)
    (hBC : r 3 ≠ r 4) {i j : Nat}
    (hi : 2 ≤ i ∧ i ≤ 6) (hj : 2 ≤ j ∧ j ≤ 6) :
    r i = r j ↔ key i = key j := by
  have eqi : r i = if key i then r 3 else r 4 := by
    have h : i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 := by omega
    rcases h with h | h | h | h | h <;> subst i <;> simp [key, hAC, ← hBD, hFC]
  have eqj : r j = if key j then r 3 else r 4 := by
    have h : j = 2 ∨ j = 3 ∨ j = 4 ∨ j = 5 ∨ j = 6 := by omega
    rcases h with h | h | h | h | h <;> subst j <;> simp [key, hAC, ← hBD, hFC]
  rw [eqi,eqj]
  cases key i <;> cases key j <;> simp [hBC,Ne.symm hBC]

-- Root-pair transport follows once the equality partitions agree on
-- the labels that actually occur in the full anchor slab.
theorem transfer_pair {α β : Type} {r : Nat → α} {s : Nat → β}
    {a b c d : Nat}
    (h : ∀ i j, r i = r j → s i = s j)
    (hr : same r a b c d) : same s a b c d := by
  rcases hr with ⟨x,y⟩ | ⟨x,y⟩
  · exact Or.inl ⟨h _ _ x,h _ _ y⟩
  · exact Or.inr ⟨h _ _ x,h _ _ y⟩

-- Two distinct odd primary anchors at least 3 and 5 dominate the
-- eight-digit bound even at arbitrary high global Q-degree.
theorem two_anchor_product (p q : Nat) (hp : 3 ≤ p) (hq : 5 ≤ q) : 8 < p*q := by
  have h := Nat.mul_le_mul hp hq
  omega

#print axioms low_pair_uniform
#print axioms low_isolation
#print axioms six_label_shape
#print axioms low_neighbor_shape
#print axioms high_neighbor_residue
#print axioms key_2to6
#print axioms transfer_pair
#print axioms two_anchor_product
end M3DepthLift2
