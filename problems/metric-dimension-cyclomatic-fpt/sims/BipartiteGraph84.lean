import Std

namespace BipartiteGraph84

universe u

structure Graph (V : Type u) where
  adj : V → V → Prop
  symm : ∀ {x y}, adj x y → adj y x
  loopless : ∀ x, ¬ adj x x

inductive Walk {V : Type u} (G : Graph V) : V → V → Nat → Prop where
  | nil (x : V) : Walk G x x 0
  | cons {x y z : V} {n : Nat} : G.adj x y → Walk G y z n → Walk G x z (n+1)

def Connected {V : Type u} (G : Graph V) : Prop := ∀ x y, ∃ n, Walk G x y n

theorem existsLeast (P : Nat → Prop) (h : ∃ n, P n) :
    ∃ n, P n ∧ ∀ m, P m → n ≤ m := by
  classical
  obtain ⟨n,hn⟩ := h
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hlt : ∃ k, k<n ∧ P k
    · obtain ⟨k,hk,hP⟩ := hlt
      exact ih k hk hP
    · refine ⟨n,hn,?_⟩
      intro m hm
      by_cases hmn : m<n
      · exact False.elim (hlt ⟨m,hmn,hm⟩)
      · omega

noncomputable def dist {V : Type u} (G : Graph V) (con : Connected G) (x y : V) : Nat :=
  Classical.choose (existsLeast (Walk G x y) (con x y))

theorem distWalk {V : Type u} (G : Graph V) (con : Connected G) (x y : V) :
    Walk G x y (dist G con x y) :=
  (Classical.choose_spec (existsLeast (Walk G x y) (con x y))).1

theorem distLeast {V : Type u} (G : Graph V) (con : Connected G) {x y : V} {n : Nat}
    (w : Walk G x y n) : dist G con x y ≤ n :=
  (Classical.choose_spec (existsLeast (Walk G x y) (con x y))).2 n w

theorem distAdjacentUpper {V : Type u} (G : Graph V) (con : Connected G)
    {x y : V} (e : G.adj x y) (s : V) :
    dist G con x s ≤ dist G con y s + 1 :=
  distLeast G con (Walk.cons e (distWalk G con y s))

-- A bipartition is an actual two-colouring of every adjacent pair.
def IsBipartition {V : Type u} (G : Graph V) (C : V → Nat) : Prop :=
  (∀ x, C x < 2) ∧ (∀ x y, G.adj x y → C x ≠ C y)

theorem walkParity {V : Type u} (G : Graph V) (C : V → Nat) (hc : IsBipartition G C)
    {x y : V} {n : Nat} (w : Walk G x y n) : n % 2 = (C x + C y) % 2 := by
  induction w with
  | nil x => omega
  | @cons x y z n e w ih =>
    have hx := hc.1 x
    have hy := hc.1 y
    have he := hc.2 x y e
    omega

theorem distParity {V : Type u} (G : Graph V) (con : Connected G)
    (C : V → Nat) (hc : IsBipartition G C) (x y : V) :
    dist G con x y % 2 = (C x + C y) % 2 :=
  walkParity G C hc (distWalk G con x y)

theorem distAdjacent {V : Type u} (G : Graph V) (con : Connected G)
    (C : V → Nat) (hc : IsBipartition G C) {x y : V} (e : G.adj x y) (s : V) :
    dist G con y s = dist G con x s + 1 ∨ dist G con x s = dist G con y s + 1 := by
  have h1 := distAdjacentUpper G con e s
  have h2 := distAdjacentUpper G con (G.symm e) s
  have hp := distParity G con C hc x s
  have hq := distParity G con C hc y s
  have hx := hc.1 x
  have hy := hc.1 y
  have he := hc.2 x y e
  omega

def VertexResolves {V : Type u} (G : Graph V) (con : Connected G) (S : V → Prop) : Prop :=
  ∀ x y, (∀ s, S s → dist G con x s = dist G con y s) → x = y

def EdgeResolves {V : Type u} (G : Graph V) (con : Connected G) (S : V → Prop) : Prop :=
  ∀ a b c d, G.adj a b → G.adj c d →
    (∀ s, S s → min (dist G con a s) (dist G con b s) = min (dist G con c s) (dist G con d s)) →
    (a = c ∧ b = d) ∨ (a = d ∧ b = c)

theorem nearRecovery {V : Type u} (G : Graph V) (con : Connected G)
    (C : V → Nat) (hc : IsBipartition G C) (S : V → Prop)
    (hv : VertexResolves G con S) (r : V) (hr : S r)
    {a b c d : V} (e : G.adj a b) (f : G.adj c d)
    (ab : dist G con b r = dist G con a r + 1)
    (cd : dist G con d r = dist G con c r + 1)
    (same : ∀ s, S s → min (dist G con a s) (dist G con b s) = min (dist G con c s) (dist G con d s)) :
    a = c ∧ b = d := by
  have hmin := same r hr
  have hroot : dist G con a r = dist G con c r := by omega
  have hparA := distParity G con C hc a r
  have hparC := distParity G con C hc c r
  have ha := hc.1 a
  have hcc := hc.1 c
  have hac : C a = C c := by omega
  have hcodes : ∀ s, S s → dist G con a s = dist G con c s ∧ dist G con b s = dist G con d s := by
    intro s hs
    have hpar1 := distParity G con C hc a s
    have hpar2 := distParity G con C hc c s
    have hps : dist G con a s % 2 = dist G con c s % 2 := by omega
    have he := distAdjacent G con C hc e s
    have hf := distAdjacent G con C hc f s
    have hm := same s hs
    omega
  exact ⟨hv a c (fun s hs => (hcodes s hs).1), hv b d (fun s hs => (hcodes s hs).2)⟩

-- Entire graph theorem; the metric is the least actual walk length, not an
-- axiomatic distance table. Edges are undirected, represented by either order.
theorem vertexResolvesEdges {V : Type u} (G : Graph V) (con : Connected G)
    (C : V → Nat) (hc : IsBipartition G C) (S : V → Prop)
    (hv : VertexResolves G con S) : EdgeResolves G con S := by
  classical
  intro a b c d e f same
  by_cases h : ∃ r, S r
  · obtain ⟨r,hr⟩ := h
    rcases distAdjacent G con C hc e r with ab | ba
    · rcases distAdjacent G con C hc f r with cd | dc
      · exact Or.inl (nearRecovery G con C hc S hv r hr e f ab cd same)
      · exact Or.inr (nearRecovery G con C hc S hv r hr e (G.symm f) ab dc (fun s hs => by simpa [Nat.min_comm] using same s hs))
    · rcases distAdjacent G con C hc f r with cd | dc
      · have H := nearRecovery G con C hc S hv r hr (G.symm e) f ba cd (fun s hs => by simpa [Nat.min_comm] using same s hs)
        exact Or.inr ⟨H.2,H.1⟩
      · have H := nearRecovery G con C hc S hv r hr (G.symm e) (G.symm f) ba dc (fun s hs => by simpa [Nat.min_comm] using same s hs)
        exact Or.inl ⟨H.2,H.1⟩
  · have hab : a=b := hv a b (fun s hs => False.elim (h ⟨s,hs⟩))
    exact False.elim (G.loopless a (hab ▸ e))

#print axioms existsLeast
#print axioms distWalk
#print axioms distLeast
#print axioms walkParity
#print axioms distParity
#print axioms distAdjacent
#print axioms nearRecovery
#print axioms vertexResolvesEdges

end BipartiteGraph84
