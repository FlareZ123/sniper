import Std

namespace RelayDescent133

def r4 (x : Nat) : Fin 4 := ⟨x % 4, by omega⟩

-- Physical half-residues, common bit z on the two core edges.
def lRoot (z n a b : Fin 2) : Fin 4 := r4 (2+2*z.val+2*n.val+a.val+b.val)
def lLeaf (n a b : Fin 2) : Fin 4 := r4 (1+2*(1-n.val)+a.val+b.val)

theorem even_leaf_full : ∀ (z n : Fin 2) (s t : Fin 4), ∃ a b : Fin 2,
    lRoot z n a b ≠ s ∧ lRoot z n a b ≠ t ∧ lRoot z n a b ≠ lLeaf n a b := by decide

-- The C decoration has edges r-a, a-b (sign 1 passive), b-c, c-r.
-- At a the passive bit is chosen equal to the c-r bit v.
def cRoot (z n u v : Fin 2) : Fin 4 := r4 (2+2*z.val+2*n.val+u.val+v.val)
def cA (n u v : Fin 2) : Fin 4 := r4 (1+2*(1-n.val)+u.val+v.val)
def cB (v q : Fin 2) : Fin 4 := r4 (2-v.val+q.val)
def cC (q v : Fin 2) : Fin 4 := r4 (1+q.val+v.val)

theorem even_cycle_full : ∀ (z n : Fin 2) (s t : Fin 4), ∃ u v q : Fin 2,
    cRoot z n u v ≠ s ∧ cRoot z n u v ≠ t ∧
    cRoot z n u v ≠ cA n u v ∧ cRoot z n u v ≠ cC q v ∧
    cB v q ≠ cC q v := by decide

-- Odd leaf decoration: center has physical degree 3, leaf 1.
def oRoot (z n a : Fin 2) : Fin 4 := r4 (1+2*z.val+2*n.val+a.val)
def oLeaf (n a : Fin 2) : Fin 4 := r4 (2*(1-n.val)+a.val)

theorem odd_one_genuine_full : ∀ (z n : Fin 2) (s : Fin 4), ∃ a : Fin 2,
    oRoot z n a ≠ s ∧ oRoot z n a ≠ oLeaf n a := by decide

theorem odd_pair_distinct : ∀ (z n m : Fin 2) (s t : Fin 4), s ≠ t → ∃ a b : Fin 2,
    oRoot z n a ≠ s ∧ oRoot z m b ≠ t ∧ oRoot z n a ≠ oRoot z m b ∧
    oRoot z n a ≠ oLeaf n a ∧ oRoot z m b ≠ oLeaf m b := by decide

theorem odd_pair_nonconstant : ∀ (z n m : Fin 2) (s t : Fin 4), n ≠ m → ∃ a b : Fin 2,
    oRoot z n a ≠ s ∧ oRoot z m b ≠ t ∧ oRoot z n a ≠ oRoot z m b ∧
    oRoot z n a ≠ oLeaf n a ∧ oRoot z m b ≠ oLeaf m b := by decide

-- When both core incidences are genuine, even relays occur in type L.
theorem even_pair_full : ∀ (z n m : Fin 2) (s t : Fin 4), ∃ a b c d : Fin 2,
    lRoot z n a b ≠ s ∧ lRoot z m c d ≠ t ∧ lRoot z n a b ≠ lRoot z m c d ∧
    lRoot z n a b ≠ lLeaf n a b ∧ lRoot z m c d ≠ lLeaf m c d := by decide

-- Aggregate changes in (physical edges, genuine colour sum, passive sign sum,
-- negative loops, positive loops, order/2) preserve both equations.
def compatDelta (pi e c s n f h : Nat) : Prop :=
    (c+s+n)%2=0 ∧ (e+c+s+f+pi*h)%2=0

theorem even_leaf_parity : compatDelta 0 3 1 0 1 0 1 := by unfold compatDelta; decide
theorem even_cycle_parity : compatDelta 0 5 2 1 1 0 2 := by unfold compatDelta; decide
theorem odd_leaf_parity : compatDelta 1 2 1 0 1 0 1 := by unfold compatDelta; decide
theorem odd_pair_parity : compatDelta 1 4 2 0 2 0 2 := by unfold compatDelta; decide
theorem even_pair_parity : compatDelta 0 6 2 0 2 0 2 := by unfold compatDelta; decide

-- A two-edge passive trail through v replaces the original bits at v by
-- opposite bits; the negative private loop has the same half-contribution.
theorem trail2 (x s : Nat) :
    ∃ b c y : Nat, b < 2 ∧ c < 2 ∧ y < 2 ∧
      b = (x+s)%2 ∧ c=1-b ∧ y=c ∧ b+c=1 ∧ y=(x+s+1)%2 := by
  let b := (x+s)%2
  have hb : b < 2 := by dsimp [b]; omega
  refine ⟨b,1-b,1-b,hb,?_,?_,rfl,rfl,rfl,?_,?_⟩ <;> dsimp [b] at * <;> omega

#print axioms even_leaf_full
#print axioms even_cycle_full
#print axioms odd_one_genuine_full
#print axioms odd_pair_distinct
#print axioms odd_pair_nonconstant
#print axioms even_pair_full
#print axioms even_leaf_parity
#print axioms even_cycle_parity
#print axioms odd_leaf_parity
#print axioms odd_pair_parity
#print axioms even_pair_parity
#print axioms trail2
end RelayDescent133
